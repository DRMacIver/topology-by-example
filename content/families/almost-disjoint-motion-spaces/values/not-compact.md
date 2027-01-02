---
property: compact
value: false
when: [infinite-thin-sets]
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_compactSpace
---
We show that $E$ has an infinite thin subset. By assertion 1 about [compact sets and homeomorphisms](../results/compact-sets-and-homeomorphisms.md) the space is then not compact.

If all subsets of $E$ are thin, take $E$. Suppose that the thin sets are given by the ultrafilter $u$. *Every infinite set $S\subseteq E$ contains an infinite thin set.* Let $g\in G_0$. Split $S$ into two disjoint infinite sets $S_1$ and $S_2$. The sets $gS_1$ and $gS_2$ are disjoint, so one of them does not belong to
$u$. So there is an infinite $S'\subseteq S$ with $gS'\notin u$, and the same holds for all subsets of $S'$. Repeat this for the finitely many elements of $G_0$. $\blacksquare$
