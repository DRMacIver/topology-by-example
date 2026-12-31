---
name: Products across clopen cuts in trees reflecting pairs
kind: general
concerns: {properties: [hereditarily-lindelof, connected]}
status: lean
lean: TopologyByExample.ProjectiveFree.clopen_cut
---
## Statement

Let $X$ satisfy the hypotheses of the
[selection theorem](souslin-marker-control-of-pairs.md),
and suppose also that the colour space is
[connected](../properties/connected.md).
For every clopen $C$ of $X$, every subset of
$C\times(X\setminus C)$ is [Lindelöf](../properties/lindelof.md).

## Proof

Apply [factorization on cones](souslin-colours-factor.md) to the
indicator of $C$ with values in a two-point discrete space. Since
the colour space is connected, the indicator is constant on every
cone at a node of height at least some $\alpha<\omega_1$. Two nodes on opposite
sides of the cut at or above $\alpha$ must differ at a
coordinate below $\alpha$, since otherwise they share a
predecessor on level $\alpha$. This part of the product
therefore satisfies the [off-diagonal criterion](souslin-marker-lindelof-off-diagonal.md).
The remaining pairs lie on countably many rows and columns,
each a copy of the hereditarily Lindelöf space $X$. $\blacksquare$
