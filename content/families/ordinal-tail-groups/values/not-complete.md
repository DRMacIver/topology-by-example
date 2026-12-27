---
property: completely-normal
value: false
when: [second]
status: lean
lean: TopologyByExample.OrdinalTail.not_complete_second
---
Among the [singleton supports](../results/size.md) split off
a set $A$ of size $\aleph_1$ and call the remaining ones $B$.
Neither set meets the closure of the other, by testing the
single coordinate of each support.

Given open neighbourhoods of the two sets, choose a basic test
for each point of $A$ in its neighbourhood. Their union has
size at most $\aleph_1$. Pick $\{j\}\in B$ outside these tests
and choose its test in the other neighbourhood. This countable
test misses the coordinate of some $\{i\}\in A$. The point
$\{i,j\}$ belongs to both chosen basic sets, so disjoint
neighbourhoods are impossible. $\blacksquare$
