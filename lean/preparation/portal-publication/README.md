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

## Source attribution

Authors: Charles E. Baker

Location: arXiv:1311.7094v2, §4.4, Open Problem, printed and PDF p. 13.

Baker poses the quartic question on the interval up to and including 12 and credits Mityagin and Sobolev for the earlier question near zero. His Proposition 2 establishes failure of positivity above 12 in the quartic case. The cited TrureTuring theorem determines the threshold for all positive quartic parameters.

Previous manuscript commit: `dbb792fff9e15b95aa76c9074e7181de1e0b8fd3`

## 中文题面

设 $K_{2,a}$ 为 $H=L^2(\mathbb{R},dx;\mathbb{C})$ 上的积分算子，取 Baker 原文式 (1) 中的归一化核。
$$
k_a(x,y)=\frac{1}{\pi\bigl(1+(x-y)^2+a(x^2+y^2)^2\bigr)},\qquad
(K_{2,a}f)(x)=\int_{\mathbb{R}} k_a(x,y) f(y)\,dy.
$$

Baker 问参数 $0<a\le 12$ 中哪些使该算子具有负特征值。请确定精确阈值，证明对每个这样的 $a$ 都有
$$
\bigl(\exists\,\lambda\in\mathbb{R},\ \exists\, f\in H,
  \lambda<0\ \land\ f\ne 0\ \land\ K_{2,a}f=\lambda f\bigr)
\quad\Longleftrightarrow\quad 1<a.
$$

形式化目标还断言，对每个 $f\in H$ 和 $x\in\mathbb{R}$，被积函数关于 $y$ 绝对可积，并且存在紧自伴实现。该实现对每个 $f\in H$ 几乎处处满足积分公式，并在具有此性质的有界复线性映射中唯一。
