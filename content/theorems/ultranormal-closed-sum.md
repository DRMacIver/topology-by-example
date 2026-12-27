---
name: "The countable closed sum theorem for ultranormality"
kind: general
concerns: {properties: [normal, ultranormal]}
status: lean
lean: TopologyByExample.UltranormalSpace.of_closed_iUnion
---
## Statement

A [normal](../properties/normal.md) space covered by countably
many closed [ultranormal](../properties/ultranormal.md) subspaces is ultranormal.

## Proof

Write the closed cover as $(F_n)_{n\in\mathbb N}$.
Given disjoint closed sets $A,B$, choose
[open neighbourhoods](normal-ultranormal-closed-separation.md)
$U_0,V_0$ with disjoint closures and $F_0\subseteq U_0\cup V_0$.
Repeat for $\overline{U_n},\overline{V_n}$ and $F_{n+1}$ to
obtain $U_{n+1},V_{n+1}$. The two increasing sequences of open
sets have disjoint unions, since any intersection would occur
already at a common finite stage. Together their unions cover
$X$. Hence $\bigcup_n U_n$ is a clopen separator. $\blacksquare$
