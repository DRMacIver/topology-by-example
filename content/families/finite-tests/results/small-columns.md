---
name: 'Separated subfamilies of tips'
order: 7
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.onlySmall_of_small
---
## Statement

Suppose every test has countable range. Every set of tips with
pairwise disjoint open neighbourhoods is countable.

## Proof

Shrink to basic neighbourhoods with test sets $J_y$. Their
prescriptions are [pairwise conflicting](conflicts.md). Group by
the size $n$ of $J_y$ and use induction on $n$.

At $n=0$ at most one tip is possible. At $n+1$, fix one tip $x$
if there is any. Each other $y$ uses a test $i\in J_x$ where
its answer differs from that of $x$. Group these tips by $i$
and $p_i(y)$, giving countably many groups. Within a group delete
$i$ from the test sets. Every conflict remains available since all
the discarded answers agree. Each group is countable by induction. $\blacksquare$
