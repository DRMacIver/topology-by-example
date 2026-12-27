---
property: sigma-connected
value: true
status: lean
lean: TopologyByExample.JonesGraph.Example.sigma_connected
lean_proof: 'TopologyByExample.JonesGraph.Example.sigma_connected A'
---
Suppose $(A_n)$ is a countable partition of $X$ into relatively closed
sets. Let $F_n$ be their closures in the plane. The complement of
$\bigcup_nF_n$ and each intersection $F_m\cap F_n$ with $m\ne n$
are Borel sets disjoint from $X$. Their
[first projections](../results/small-projection.md) together form
a countable set.

Above each remaining coordinate, the traces of the $F_n$ partition
the vertical into closed sets after discarding empty traces.
A line is [$\sigma$-connected](../../../theorems/path-connected-implies-sigma-connected.md)
since it is path connected. Thus the whole vertical belongs to one
$F_n$.

Let $B_n$ be the set of coordinates whose entire vertical lies in
$F_n$. This is closed, being an intersection of closed horizontal
sections. The $B_n$ are pairwise disjoint since every vertical
contains a graph point and $F_n\cap X=A_n$.
They [cover all but countably many points](../results/almost-cover.md)
of the first coordinate line, so some $B_n$ is the entire line.
Then $A_n=X$. $\blacksquare$
