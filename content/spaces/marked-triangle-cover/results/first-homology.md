---
name: Infinite first homology
order: 5
status: lean
lean: TopologyByExample.TriangleGroups.Marked.infinite_first_homology
---
## Statement

The integral first homology group of $X$ is infinite.

## Proof

Use the [array construction](characters.md) with coefficients in
$\mathbb Z$, putting $z_{56}=1$, $z_{62}=-1$ and all other entries
zero. Sheets $56$ and $62$ are paired and in the same row, so the
equations hold. Directly from the [table](../index.md),
$(st)^{16}(56)=62$. Therefore $(ab)^{-16}a$ carries $56$ back
to itself with label $1$. Conjugate by a word carrying $1$ to
$56$, traversing that word first and its inverse last. Their
labels cancel. This gives a character on $H$ taking the value $1$.

Pull the character back along the surjection $\Pi\to H$.
The [universal cover](covering.md) identifies $\Pi$ with
$\pi_1(X)$, so [degree-one Hurewicz](../../../theorems/degree-one-hurewicz.md)
gives a surjection $H_1(X;\mathbb Z)\to\mathbb Z$. $\blacksquare$
