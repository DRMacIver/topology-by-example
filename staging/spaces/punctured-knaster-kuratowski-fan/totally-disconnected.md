---
value: true
status: lean
lean: TopologyByExample.PuncturedKnasterKuratowskiFan.totallyDisconnectedSpace
---
Since $K^*$ is homeomorphic to $P$, it suffices to show that every connected subset $S$ of $P$ has
at most one point. The projection $(c, y) \mapsto c$ is continuous, so it maps $S$ onto a connected
subset of $\mathbb{R}$, an interval, contained in $C$. Since
[$C$ contains no interval with more than one point](../knaster-kuratowski-fan/results/endpoints.md),
all points of $S$ have the same first coordinate $c$. The projection $(c, y) \mapsto y$ maps $S$
onto an interval $J$, and by the definition of $P$ every point of $J$ is rational if $c \in E$ and
irrational if $c \in F$. An interval with two points contains both rationals and irrationals, so
$J$ has at most one point. Hence $S$ has at most one point. $\blacksquare$
