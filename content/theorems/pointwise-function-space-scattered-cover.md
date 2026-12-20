---
name: Pointwise convergence on a countable union of scattered compact spaces
kind: general
concerns: {properties: [sigma-compact, scattered, metrizable, frechet-urysohn]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_scattered_cover
---
## Statement

Suppose $X$ has a countable cover by [compact](../properties/compact.md)
[scattered](../properties/scattered.md) subspaces and $Y$ is
[metrizable](../properties/metrizable.md). Then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

All finite powers of $X$ are σ-compact, hence Lindelöf. Thus $X$ is
[$\omega$-Lindelöf](omega-lindelof-finite-powers.md), so $C_p(X,Y)$ has
[countable tightness](pointwise-function-space-countable-tightness.md).
For $f\in\overline A$, take a countable $B\subseteq A$ with
$f\in\overline B$.

Consider the continuous map $q(x)=(g(x))_{g\in B}$ into $Y^B$. Its
image on each member of the cover is compact, metrizable and
[scattered](compact-scattered-hausdorff-image.md), hence
[countable](compact-t2-scattered-first-countable-implies-countable.md).
Thus $q(X)$ is countable. Choose a set $D$ of representatives of
the fibres of $q$.

Every $g\in B$ is constant on each fibre. Equality of two evaluations
is closed, so the same holds throughout $\overline B$. Restriction to
$D$ therefore embeds $\overline B$ into $Y^D$, since every evaluation
can be recovered by evaluation at a representative. This makes
$\overline B$ metrizable, so a sequence from $B$ converges to $f$.
$\blacksquare$
