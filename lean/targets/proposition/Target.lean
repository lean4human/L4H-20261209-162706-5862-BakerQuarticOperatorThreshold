import Mathlib

open MeasureTheory

noncomputable abbrev BakerQuarticL2 := Lp ℂ 2 (volume : Measure ℝ)

/-- The normalized kernel in Baker's equation (1) with exponent 2. -/
noncomputable def bakerQuarticKernel (a x y : ℝ) : ℝ :=
  (1 + (x - y) ^ 2 + a * (x ^ 2 + y ^ 2) ^ 2)⁻¹ / Real.pi

/-- A bounded complex-linear map realizes the integral on Lebesgue L². -/
def bakerQuarticRealizes (a : ℝ) (T : BakerQuarticL2 →L[ℂ] BakerQuarticL2) : Prop :=
  ∀ f : BakerQuarticL2, (fun x : ℝ => T f x) =ᵐ[volume]
    fun x => ∫ y : ℝ, (bakerQuarticKernel a x y : ℂ) * f y

/-- Negative eigenvalues in the interval asked about in Baker's §4.4. -/
def wishpool_target_prop : Prop :=
  ∀ a : ℝ, 0 < a → a ≤ 12 →
    (∀ (f : BakerQuarticL2) (x : ℝ), Integrable
      (fun y : ℝ => (bakerQuarticKernel a x y : ℂ) * f y) volume) ∧
    ∃ T : BakerQuarticL2 →L[ℂ] BakerQuarticL2,
      bakerQuarticRealizes a T ∧
      IsCompactOperator T ∧ IsSelfAdjoint T ∧
      (∀ U : BakerQuarticL2 →L[ℂ] BakerQuarticL2, bakerQuarticRealizes a U → U = T) ∧
      ((∃ l : ℝ, l < 0 ∧ ∃ f : BakerQuarticL2, f ≠ 0 ∧ T f = (l : ℂ) • f) ↔ 1 < a)
