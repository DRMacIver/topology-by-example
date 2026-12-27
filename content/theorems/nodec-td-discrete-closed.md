---
name: 'Discrete sets of nonisolated points in $T_D$ nodec spaces'
kind: general
concerns:
  properties: [nodec, t-d]
status: lean
lean: TopologyByExample.NodecSpace.closed_of_discrete
---
## Statement

In a [$T_D$](../properties/t-d.md) [nodec](../properties/nodec.md) space
every discrete subset consisting of nonisolated points of the space is closed.

## Proof

Let $D$ be such a subset. If $\overline D$ has nonempty interior, this
interior contains some $x\in D$. Choose an open neighbourhood $U$ of $x$
inside $\overline D$ with $U\cap D=\{x\}$. Then $U$ lies in
$\overline{\{x\}}$ since $U\cap D$ is dense in $U$. By $T_D$ there is an
open neighbourhood $V$ of $x$ with $V\cap\overline{\{x\}}=\{x\}$.
Consequently $U\cap V=\{x\}$ is open, a contradiction. Hence $D$ is
nowhere dense and therefore closed. $\blacksquare$
