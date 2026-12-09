# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The negative-eigenvalue threshold for Baker’s quartic integral operator

## Original statement

    Let $K_{2,a}$ be the integral operator on $H=L^2(\mathbb{R},dx;\mathbb{C})$ with the normalized kernel from Baker's equation (1).
    $$
    k_a(x,y)=\frac{1}{\pi\bigl(1+(x-y)^2+a(x^2+y^2)^2\bigr)},\qquad
    (K_{2,a}f)(x)=\int_{\mathbb{R}} k_a(x,y) f(y)\,dy.
    $$
    
    Baker asks for which parameters $0<a\le 12$ this operator has a negative eigenvalue. Determine the exact threshold by proving that, for every such $a$,
    $$
    \bigl(\exists\,\lambda\in\mathbb{R},\ \exists\, f\in H,
      \lambda<0\ \land\ f\ne 0\ \land\ K_{2,a}f=\lambda f\bigr)
    \quad\Longleftrightarrow\quad 1<a.
    $$
    
    The target also asserts that, for every $f\in H$ and $x\in\mathbb{R}$, the integrand is absolutely integrable in $y$ and that a compact self-adjoint realization exists. This realization satisfies the integral formula almost everywhere for each $f\in H$ and is unique among bounded complex-linear maps with that property.

## Source or original work

    Charles E. Baker, On the Positive-Definiteness of an Anisotropic Operator, arXiv:1311.7094v2 (30 June 2014). arXiv:1311.7094v2, §4.4, Open Problem, printed and PDF p. 13. Equation (1) on p. 1 defines the operator and its kernel.

## Definitions and assumptions

    Fix the exponent $t=2$ and take a real parameter $0<a\le 12$. The variables $x,y\in\mathbb{R}$ carry Lebesgue measure, and the functions in $H=L^2(\mathbb{R},dx;\mathbb{C})$ are complex-valued.
