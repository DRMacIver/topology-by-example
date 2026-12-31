---
name: A countable strictly Fréchet Boolean group failing α₁.₅ under 𝔭 = 𝔟
kind: general
concerns:
  properties: [countable, admits-topological-group-structure, strictly-frechet-urysohn, alpha-2, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.SparseScale.boolean_group
---
## Statement

Assume that the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ equals the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$. There is a
[$\gamma$-set](../properties/gamma-space.md) $B$ in
[Cantor space](../spaces/cantor-set/index.md) with the following
properties. Identifying subsets of $\mathbb N$ with their characteristic
functions, $B$ contains all finite sets. For every strictly increasing
sequence $(m_i)$ of natural numbers some infinite $b\in B$ misses
infinitely many intervals $(m_i,m_{i+1})$.

Let $H$ consist of the restrictions to $B$ of functions
$2^{\mathbb N}\to\mathbb Z/2\mathbb Z$ depending on finitely many bits.
Then $H$ is a countably infinite dense subgroup of the product
$(\mathbb Z/2\mathbb Z)^B$ of discrete groups.
For every nonempty countable index set $I$, both $H$ and $H^I$ are
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
and [Ramsey](bisequential-ramsey.md), but fail
[$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

Take the [sparse tower](alpha-unbounded-sparse-tower.md) together with
all finite supports. This [γ-set](alpha-sparse-tower-gamma.md) $B$ has
the required gaps by the choice of tower. There are only finitely many
functions at each fixed initial length, and the coordinate projections
on $B$ are distinct since $B$ contains every singleton.
Any prescribed values at finitely many distinct supports can be
interpolated once their initial segments are distinct, giving density.

For countable $I$, the power $H^I$ embeds into
[$C_p(B,(\mathbb Z/2\mathbb Z)^I)$](pointwise-target-products.md).
The target is metrizable so the ambient space is
[strictly Fréchet–Urysohn](pointwise-developable-selection.md) and
[Ramsey](pointwise-ramsey-gamma.md). Both properties pass to subspaces
by [induced selection](strict-frechet-induced.md) and
[induced Ramsey selection](ramsey-inducing.md).

For $n<m$ use the indicator that $m$ is the first bit equal to one
strictly after $n$. As in the
[first-hit argument](../spaces/sparse-tower-boolean-group/alpha-1-5.md),
these form disjoint infinite rows converging to zero. Almost containing
infinitely many rows in a convergent set contradicts the skipped
intervals of the tower. The argument only needs the finite supports
and the skipped intervals. Thus $H$ fails $\alpha_{1.5}$. Constant
tuples embed $H$ in every nonempty power and $\alpha_{1.5}$ is
[hereditary](alpha-properties-hereditary.md), giving the same failure
in each such power. $\blacksquare$

Strict Fréchet–Urysohn selection gives
[$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
Under the continuum hypothesis this yields the
[sparse tower Boolean group](../spaces/sparse-tower-boolean-group/index.md).
