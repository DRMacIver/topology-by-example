---
property: sigma-compact
value: true
when: [finite]
status: lean
lean: TopologyByExample.MarkedScottSum.sigma_compact
---
For each depth $n$ and length $k$, take the subspace $B_{n,k}\subseteq C$
of codes $x$ satisfying
$$
L_n(x)\cap[a]_k\subseteq\{a\}\qquad(a\in A).
$$
It is closed, since failure means that some
[continuous leaf map](../results/closed-graph.md) takes a value in
the open set $[a]_k\setminus\{a\}$. Hence $B_{n,k}$ is compact.

For each length $k$ cylinder choose an unmarked branch in it, using
[simultaneous local constancy](../results/countable-marks.md) and
[the existence of unmarked branches](../results/outside.md).
Attach to a leaf the chosen branch in its cylinder. This depends
continuously on the leaf and gives a [valid parameter](../results/valid.md),
since a cylinder missing the attached branch must be smaller than the
original cylinder. A leaf taking a marked value $a$ is locally constant
on $B_{n,k}$ at that code, since the condition that it lie in $[a]_k$
already forces equality to $a$. Thus $x\mapsto L_n(x)$ is
[continuous on $B_{n,k}$](../results/continuity.md).

Every allowed support occurs in one of these compact images. For
finitely many marks take the maximum of their isolating lengths, or
zero if there are no marks. The images form a countable compact cover
of $P_A$, and $Q_A$ itself is finite. $\blacksquare$
