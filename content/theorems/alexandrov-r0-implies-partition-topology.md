---
name: Alexandrov R₀ spaces have partition topologies
kind: implication
hypotheses: [alexandrov, r0]
conclusion: partition-topology
status: lean
lean: TopologyByExample.PartitionTopologySpace.of_alexandrov_r0
---
## Statement

Alexandrov R₀ spaces have partition topologies.

## Proof

The intersection of all open neighbourhoods of $x$ is open and consists
of the points $y$ for which $x \in \overline{\{y\}}$. By the R₀ axiom
these are precisely the points indistinguishable from $x$. The resulting
classes form a partition and a base. $\blacksquare$
