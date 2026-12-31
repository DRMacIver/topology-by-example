---
name: 'Fréchet selection in completely normal $\sigma$-discrete $R_0$ spaces of pointwise countable type'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, pointwise-countable-type]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_discrete_type_r0
lean_proof: "@TopologyByExample.Alpha.frechet_of_discrete_type_r0 X t h1 h2 h3 h4"
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The space is [completely regular](normal-r0-implies-completely-regular.md),
so [the $k_1$ condition holds](r1-pointwise-countable-type-imply-k1-space.md).
Thus it has [countable tightness](r1-k1-sigma-discrete-countable-tightness.md).
Pass to the Kolmogorov quotient as in the
[proof for $\alpha_3$](completely-normal-r0-sigma-discrete-pointwise-countable-type-alpha-3.md).
[Countable tightness](kolmogorov-quotient-countable-tightness.md) passes
to the quotient and [Fréchet–Urysohn](kolmogorov-quotient-frechet-urysohn.md)
lifts back.

In the quotient let $x\in\overline A$. Choose a countable
$C\subseteq A$ with $x\in\overline C$ and an ultrafilter $p$ containing
$C$ and converging to $x$. The argument for $\alpha_3$ gives decreasing
sets $B_n\in p$ refining the neighbourhoods of $x$. Choose a point of
$C\cap B_n$ for each $n$. This sequence lies in $A$ and converges to
$x$. $\blacksquare$
