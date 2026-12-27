---
property: submetrizable
value: true
status: lean
lean: TopologyByExample.TransversalFans.Data.submetrizable
lean_proof: 'TopologyByExample.TransversalFans.Data.submetrizable M'
---
Let $N$ be the set of nodes. Give the disjoint union
$K\sqcup N$ the discrete topology and map the fan into its
countable power. Each tip $p_x$ maps to the sequence $x$.
At a node $u=(n,A)$ with $A\ne\varnothing$, read the common
prefix of the branches in $A$ up to but excluding position $n$,
then repeat $u$ forever. For $A=\varnothing$ repeat $u$ from
the beginning.

The node symbols distinguish all nodes from one another and
from the tips. Distinct tips give different branches. Coordinate
$i$ is constant on $U(x,i+1)$, so the injection is continuous.
Pulling back a metric for the countable product gives a coarser
metric topology. $\blacksquare$
