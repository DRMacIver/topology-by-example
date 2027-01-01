---
value: true
status: lean
lean: TopologyByExample.QuasiTwins.locallyCompactSpace
---
Start with a basic neighbourhood of $x$ as in the
[definition](index.md). Choose $t_x<s<\min\{r,1\}$ and replace the
strict bound $t_y<r$ by $t_y\le s$, keeping the letter and tag
conditions. This gives a neighbourhood contained in the original one.

For an ultrafilter containing the smaller set, take its
[greatest limit](results/greatest-limit.md). Its parameter lies in
$[0,s]$, each prescribed letter inclusion holds at the limit, and
each excluded tag is absent from it. Thus the smaller neighbourhood
is compact. $\blacksquare$
