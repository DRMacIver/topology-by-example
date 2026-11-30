---
name: The one-point compactification of a connected space that is not compact is connected
kind: transfer
operator: one-point-compactification
clauses:
  - [arg1.compact, ~arg1.connected, result.connected]
status: lean
lean: TopologyByExample.compactSpace_or_preconnectedSpace_onePoint
lean_proof: "fun _ ↦ TopologyByExample.compactSpace_or_preconnectedSpace_onePoint"
---
## Statement

If $X$ is [connected](../properties/connected.md) and not [compact](../properties/compact.md),
then $X^*$ is connected.

## Proof

The open sets of $X^*$ are the open sets of $X$ and the sets $\{\infty\} \cup (X \setminus K)$
with $K$ a closed compact subset of $X$. In particular $X$ is an open subspace of $X^*$, so $X$
is connected as a subset of $X^*$.

We show that $X$ is dense in $X^*$. Every point of $X$ lies in $X$, so it remains to see that every
open neighbourhood of $\infty$ meets $X$. Such a neighbourhood is $\{\infty\} \cup (X \setminus K)$
with $K$ closed and compact in $X$. Since $X$ is not compact, $K \ne X$, so $X \setminus K$ is
nonempty.

The closure of a connected set is connected, so $X^* = \overline{X}$ is connected. $\blacksquare$

The hypothesis that $X$ is not compact is needed: if $X$ is compact, $\infty$ is an isolated point
of $X^*$, and for nonempty $X$ the space $X^*$ is the union of the disjoint nonempty open sets $X$
and $\{\infty\}$. The [general criterion](one-point-compactification-connected-criterion.md)
says exactly when $X^*$ is connected.
