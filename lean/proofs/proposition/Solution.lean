-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.HilbertOperators.BakerQuarticThreshold

open D5.S3.HilbertOperators

theorem wishpool_solution : wishpool_target_prop := by
  intro a ha _
  obtain ⟨hIntegrable, T, hIntegral, hCompact, hSelfAdjoint, hUnique, _, hNegative⟩ :=
    BakerQuarticThreshold.result a ha
  have hKernel (x y : ℝ) :
      BakerQuarticGramNegativity.normalizedKernel a x y = bakerQuarticKernel a x y := by
    simp only [BakerQuarticGramNegativity.normalizedKernel, BakerQuarticGramNegativity.kernel,
      BakerQuarticGramNegativity.denominator, bakerQuarticKernel, div_eq_mul_inv, one_mul,
      mul_inv, mul_comm, add_comm, add_left_comm, add_assoc]
  have hRealizes (U : BakerQuarticL2 →L[ℂ] BakerQuarticL2) :
      bakerQuarticRealizes a U ↔ BakerQuarticThreshold.RealizesIntegral a U := by
    simp only [bakerQuarticRealizes, BakerQuarticThreshold.RealizesIntegral, hKernel]
  refine ⟨?_, T, (hRealizes T).2 hIntegral, hCompact, hSelfAdjoint, ?_, hNegative⟩
  · simpa only [hKernel] using hIntegrable
  · intro U hU
    exact hUnique U ((hRealizes U).1 hU)
