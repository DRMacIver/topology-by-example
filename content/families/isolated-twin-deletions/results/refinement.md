---
name: 'Countable clopen refinements'
order: 9
when: [selective]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.refinement
---
## Statement

Every countable open cover of a selective $K$ has a countable
clopen refinement covering $K$.

## Proof

Write the cover as $(K\setminus F_n)_{n\in\mathbb N}$,
repeating sets if necessary. The set
$B=\bigcap_n\overline{p[F_n]}$ is
[countable](common.md). Each code has at most two preimages.
Cover the countable set $p^{-1}[B]$ by choosing at each of its
points a [clopen cut](cuts.md) inside some member of the cover.

If $p(x)\notin B$, a cylinder about $p(x)$ misses $p[F_n]$
for some $n$. Its inverse image is clopen and misses $F_n$.
Use all such inverse images. There are only countably many
cylinders. $\blacksquare$
