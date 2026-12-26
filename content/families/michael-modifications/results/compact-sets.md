---
name: Countability of compact subsets
order: 6
when: [second-countable, hausdorff]
status: lean
lean: TopologyByExample.MichaelModification.small_criterion
---
## Statement

Let $X$ be second countable and Hausdorff. Every compact subset
of $M(D,L)$ is countable if and only if every compact subset of $D$
in its original topology is countable.

## Proof

*Countable compact subsets of $D$ suffice.* Let $K$ be compact in
$M(D,L)$. The continuous injection of $K$ into the Hausdorff space
$X$ is a homeomorphism onto its image. Hence $K$ is second countable.
Each singleton of a point of $K\setminus D$ must belong to any
base of $K$, so there are at most countably many such points.
The intersection $K\cap D$ is compact since $D$ is
[closed](retained.md). It is countable by hypothesis, so $K$ is
countable.

*Countability of compact sets in the modification gives the condition
on $D$.* The [inclusion of $D$](retained.md) is continuous and
injective. It takes each compact set onto a compact set of the same
cardinality. $\blacksquare$
