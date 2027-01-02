---
name: 'The open sets form an $F_\sigma$ family'
order: 3
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.openCodes_eq_iUnion_closed
---
## Statement

For every sequence $f:\mathbb N\to T$ the family
$$
\{f^{-1}(U):U\text{ is open in the coarser topology}\}
$$
is [$F_\sigma$](../../../glossary/g-delta-and-f-sigma-sets.md)
in $2^{\mathbb N}$, with subsets identified with their characteristic
functions and the two-point factors discrete.

## Proof

First consider open sets as points of $2^T$. The family of tests is
closed since a violation is witnessed by the root or by two words.
Thus this family is compact by
[Tychonoff's theorem](../../../theorems/tychonoff.md).

Fix $m\in\mathbb N$. The condition that $T\setminus U$ lie in the
union of $m$ specified tests is closed in the tuple consisting of
$U$ and those tests. Indeed, a violation at a given word involves
only the coordinates of that word. Projection onto the $U$ coordinate
gives a compact family. Its union over all $m$, together with the
clopen family of subsets missing the root, is exactly the family
of open sets.

The map $U\mapsto f^{-1}(U)$ from $2^T$ to $2^{\mathbb N}$ is
continuous since each output coordinate reads a single input
coordinate. It sends each compact family to a compact and hence
closed family. This gives the required countable union of closed
sets. $\blacksquare$
