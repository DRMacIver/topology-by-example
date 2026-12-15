---
value: false
status: lean
lean: TopologyByExample.CocountableColumnSpace.not_countablyTightSpace
---
Let $A = F \setminus \{0\}$. Every open neighbourhood $U$ of $0$ omits only countably many points of
$F$, so since $F = \mathbb{R}$ is uncountable, $U$ meets $A$; hence $0 \in \overline{A}$. However,
for any countable subset $C \subseteq A$, the set
$V = (F \setminus C) \sqcup \bigcup_{b \notin C} D_b$ is an open neighbourhood of $0$ disjoint from
$C$, so $0 \notin \overline{C}$. Thus $Y$ does not have
[countable tightness](../../properties/countable-tightness.md). $\blacksquare$
