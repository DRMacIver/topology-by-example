---
name: Semilocal contractions give local homotopy of parallel paths
kind: implication
hypotheses: [semilocally-contractible]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.LiftedGroups.contract
---
## Statement

Every [semilocally contractible](../properties/semilocally-contractible.md)
space has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Choose a neighbourhood whose inclusion into $X$ contracts to a point $c$,
and let $U$ be its interior. For $a,b\in U$ let $u_a,u_b$ trace their
motions to $c$ during the contraction. Applying the contraction to a
path from $a$ to $b$ in $U$ gives a square in $X$. Its boundary shows
that the path is homotopic relative to its endpoints to $u_a$ followed
by the reverse of $u_b$. This description works for every such path.
$\blacksquare$
