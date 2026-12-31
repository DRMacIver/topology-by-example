---
name: A countable strictly Fréchet Boolean group failing α₁.₅ under 𝔭 = 𝔟
kind: general
concerns:
  properties: [countable, admits-topological-group-structure, strictly-frechet-urysohn, alpha-2, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.SparseScale.boolean_group
---
## Statement

Assume $\mathfrak p=\mathfrak b$. There is a countably infinite dense
subgroup $H$ of a power of the two-element discrete group such that
$H$ and all its nonempty countable powers are
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md)
and [Ramsey](bisequential-ramsey.md), but fail
[$\alpha_{1.5}$](../properties/alpha-1-5.md).
In particular they have [$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).

## Proof

Take the [sparse tower](alpha-unbounded-sparse-tower.md) together with
all finite supports, a [γ-set](alpha-sparse-tower-gamma.md) $B$ in
Cantor space. Let $H$ consist of restrictions to $B$ of binary functions
depending on finitely many bits. This is the construction of the
[sparse tower Boolean group](../spaces/sparse-tower-boolean-group/index.md).
There are only finitely many choices at each fixed initial length.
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
hereditary, giving the same failure in each such power. $\blacksquare$
