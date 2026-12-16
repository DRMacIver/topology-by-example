---
name: Testing torsion-freeness of integral homology on subspaces containing compact sets
kind: general
concerns:
  properties: [torsion-free-homology]
status: lean
lean: TopologyByExample.LocalOrderHomology.compact_test
---
## Statement

Suppose every compact subset of $X$ lies in a subspace with
[torsion-free integral homology](../properties/torsion-free-homology.md).
Then $X$ has torsion-free integral homology.

## Proof

If the homology class of a cycle $z$ is killed by a positive integer
$k$, there is a chain $b$ with $\partial b=kz$. The simplices of $b$
and $z$ together have compact image, since there are only finitely
many of them. Choose a subspace $U$ containing that image and having
torsion-free homology.

Regard $b$ and $z$ as chains in $U$. All the boundary relations still
hold, since the inclusion of $U$ into $X$ is injective on singular
chains. Thus $[z]$ is killed by $k$ in $U$ and so vanishes there.
It follows that $z$ also bounds in $X$. $\blacksquare$
