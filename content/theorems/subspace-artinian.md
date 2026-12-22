---
name: Induced topologies from Artinian spaces are Artinian
kind: general
concerns:
  properties: [artinian]
status: lean
lean: TopologyByExample.ArtinianSpace.of_isInducing
---
## Statement

If $X$ is [Artinian](../properties/artinian.md) and the open sets of
$Y$ are precisely the preimages of open sets under a map $f:Y\to X$,
then $Y$ is Artinian.

## Proof

For each open set $V$ of $Y$, put
$$
U_V=X\setminus\overline{f(Y\setminus V)}.
$$
This is the largest open set in $X$ whose preimage is contained in $V$.
Indeed, such an open set must miss $f(Y\setminus V)$ and therefore its
closure. Since $V$ itself is the preimage of an open set, $f^{-1}(U_V)=V$.

The assignment $V\mapsto U_V$ thus preserves strict inclusion. In any
nonempty family of open sets $V$ choose one with $U_V$ minimal.
Then $V$ is minimal in the family. $\blacksquare$
