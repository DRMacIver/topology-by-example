---
value: true
status: lean
lean: TopologyByExample.UltrafilterSelection.strongFan
lean_proof: TopologyByExample.UltrafilterSelection.strongFan required_pos_tower_2d_number_2d_continuum
---
Suppose $x\in\overline{S_n}$ for every $n$. If some $S_n$ contains
$x$, choose it there and choose any point in each remaining set.
In particular this works at any isolated point.

Otherwise $x=p$ and every $S_n$ is a set of integers meeting every
member of $U$. Thus every $S_n$ belongs to $U$. By the
[selection property](../../theorems/tower-number-ultrafilter-selections.md)
we can choose $x_n\in S_n$ with $\{x_n:n\in\mathbb N\}\in U$.
This set meets every neighbourhood of $p$.
$\blacksquare$
