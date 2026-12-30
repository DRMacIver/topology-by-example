---
name: 'The only nonempty compact deletion preserving paracompactness'
order: 3
status: lean
lean: TopologyByExample.CofiniteTorus.compact_deletions

---
## Statement

The vertical section $L_0$ is compact. For a compact subset $K$ the
following are equivalent.

1. The complement of $K$ is [paracompact](../../../properties/paracompact.md).
2. The complement of $K$ is
   [countably paracompact](../../../properties/countably-paracompact.md).
3. $K=\varnothing$ or $K=L_0$.

## Proof

By the [compactness test](../../../theorems/cofinite-mapping-torus-compact-sets.md),
the set $A$ of labels of vertical sections meeting $K$ is compact
in $\mathbb Q$. It has empty interior. Thus the complement of $K$
contains a dense family of full sections.

The rationals are hereditarily paracompact and have countable
closed pseudocharacter. By the
[subspace criterion](../../../theorems/cofinite-mapping-torus-paracompact-subspaces.md)
either covering property of the complement is equivalent to the
requirement that each vertical section meeting $K$ lie entirely
in $K$. In this case $A$ is closed under doubling, since $L_x$
and $L_{2x}$ share $v_x$. Compactness makes $A$ bounded, so it
contains no nonzero label.

Conversely, $L_0$ is compact as the continuous image of a cofinite
space and meets no other vertical section. Its complement therefore
satisfies the criterion, as does the whole torus. $\blacksquare$
