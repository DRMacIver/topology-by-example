---
name: A Ramsey real pointwise space failing α₁.₅ under 𝔭 = 𝔟
kind: general
concerns:
  properties: [gamma-space, strictly-frechet-urysohn, alpha-2, alpha-1-5]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.Alpha.SparseScale.pointwise
---
## Statement

Assume that the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ equals the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
There is a subspace $B$ of
[Cantor space](../spaces/cantor-set/index.md) which is a
[γ-set](../properties/gamma-space.md) and such that
[$C_p(B,\mathbb R)$](../operators/pointwise-function-space.md) is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) and
[Ramsey](bisequential-ramsey.md), but
fails [$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

Take the [sparse tower](alpha-unbounded-sparse-tower.md) with the
finite supports. Its [γ property](alpha-sparse-tower-gamma.md)
gives [strict Fréchet selection](pointwise-developable-selection.md)
and [Ramsey selection](pointwise-ramsey-gamma.md).

Assign distinct positive integers to the pairs $(n,m)$ with $n<m$.
Let $f_{nm}(x)$ be the assigned integer when $m$ is the first member
of $x$ strictly above $n$, and zero otherwise. These functions are
continuous since only finitely many coordinates matter. They are
distinct since the singleton support $\{m\}$ witnesses a nonzero
value, and the rows converge to zero since each point sees at most
one nonzero value per row.

Suppose a set $A$ converging to zero almost contains infinitely many
rows. Choose an increasing sequence of such row indices $a_i$, taking
$a_{i+1}$ large enough that $f_{a_i m}\in A$ for all $m\ge a_{i+1}$.
An infinite tower member $x$ misses infinitely many $(a_i,a_{i+1})$.
For each missed interval, the first member $m$ of $x$ above $a_i$
is at least $a_{i+1}$. Infinitely many distinct members of $A$ thus
take values at least one at $x$, contradicting convergence.
$\blacksquare$

By strict Fréchet selection the space has
[$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
