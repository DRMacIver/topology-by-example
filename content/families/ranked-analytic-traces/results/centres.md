---
name: 'Recognising the earlier indicators'
order: 42
status: lean
lean: TopologyByExample.RankedTrace.prefix_index
---
## Statement

For each fixed $i$, if $u,a$ and $v,b$ have a common first
differing indicator $j$ sufficiently large, then $d_i(a)=d_i(b)$.

## Proof

Take $j>i$ with $w_j$ at least as long as $w_i$.
In each pair the indicator at $i$ has the same value on both
branches, and one branch begins with $w_j$. The indicator of
$w_i$ on those two branches agrees since they begin with the
same sufficiently long word. $\blacksquare$
