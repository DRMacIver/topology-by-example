---
name: 'Hereditary separability is preserved and reflected'
order: 11
status: lean
lean: TopologyByExample.RankedTrace.hs_iff
when: [continuous]
---
## Statement

The extension $L(r)$ is hereditarily separable if and only if $X$ is.

## Proof

*From $X$ to the extension.* Given $A\subseteq L(r)$, choose a
countable $D\subseteq A$ dense in $A$ for the ordinary topology.
Fix a countable base of ordinary open intervals. For every such
interval $I$ for which $A\cap I$ is covered by finitely many copies
$g[K]$, choose a countable subset $D_I$ dense in $A\cap I$ for the
refined topology. This is possible by taking samples separately on
each of the [copies of $X$](embedding.md).

Consider the union of $D$ and all these $D_I$. For $x\in A$ take a
basic neighbourhood $I\setminus N$ with $I$ from the fixed base.
If it misses $D$, the set $D\cap I$ lies in the finite union of the
full copies used for $N$. This union is [closed in the ordinary
line](nowhere.md), so it contains $A\cap I$. The sample $D_I$ thus
exists and meets $I\setminus N$. The union is countable and dense in $A$.

*From the extension to $X$.* Restrict to one [copy](embedding.md). $\blacksquare$
