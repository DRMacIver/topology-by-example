---
value: false
status: lean
lean: TopologyByExample.GenericLuzinSpace.not_isCompletelyMetrizableSpace
lean_proof: TopologyByExample.GenericLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
---
Suppose that $H$ admitted a complete compatible metric. Removing the union
of its countable open subsets leaves a nonempty closed set without isolated
points: second countability makes the removed union countable, while $H$
is uncountable. Inside the remaining set, recursively choose two disjoint
closed balls within each previously chosen open ball, with diameters tending
to zero. Completeness gives one point for each binary branch. This yields
a continuous injection of the compact Cantor space into $H$ and hence an
uncountable compact subset. But [every compact subset of $H$ is countable](results/compact-subsets.md),
a contradiction. $\blacksquare$
