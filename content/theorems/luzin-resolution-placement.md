---
name: 'Luzin sites throughout an open subset of the axis'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [second-countable, locally-second-countable]
status: lean
lean: TopologyByExample.LuzinResolution.place
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
Given an open $U\subseteq(-1,1)$ there is a set $E\subseteq U$
satisfying the [Luzin condition](luzin-resolution-sites.md)
such that $E\cap V$ is uncountable for every nonempty open
$V\subseteq U$.

## Proof

Start with an [uncountable set $L$ of real numbers satisfying the
Luzin condition](luzin-resolution-sites.md). Fix a countable dense set $D$ of real numbers
and put
$$
E=U\cap\bigcup_{d\in D}(L+d).
$$
The Luzin condition is preserved by translations, countable unions
and passage to subsets. If $V\subseteq U$ is nonempty and open then
for each $x\in L$ some $d\in D$ belongs to $V-x$. Consequently
$$
L\subseteq\bigcup_{d\in D}((E\cap V)-d).
$$
The right hand side would be countable if $E\cap V$ were countable.
$\blacksquare$
