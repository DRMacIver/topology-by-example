---
name: 'An uncountable space with the common closure condition over a Polish space is not a $\Delta$-space'
kind: general
concerns:
  properties: [delta-set-space, polish]
status: lean
lean: TopologyByExample.BoundaryGerms.Coordinates.not_delta
---
## Statement

Let $e:X\to Y$ be a continuous injection from an uncountable
space $X$ into a [Polish](../properties/polish.md) space.
If $e$ satisfies the [common closure condition](common-closure-countable-intersections.md),
then $X$ fails the [$\Delta$ property](../properties/delta-set-space.md).

## Proof

We have $|X|\le\mathfrak c$ by second countability and Hausdorff
separation in $Y$. For any uncountable closed $F\subseteq X$,
choose a countable $A\subseteq F$ with $e[A]$ dense in $e[F]$.
Applying the [common closure cardinality bound](common-closure-continuum.md)
to the constant sequence $A$ shows that $\overline A$ has size
$\mathfrak c$. Since $\overline A\subseteq F$, the
[colouring obstruction](large-separable-closed-sets-prevent-delta.md)
applies. $\blacksquare$
