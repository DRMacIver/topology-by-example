---
value: false
status: lean
lean: TopologyByExample.BaireMetricC.not_countableExtent
---
Let $C \subseteq D^{\mathbb{N}}$ be the set of constant sequences, where $D$ is the uncountable discrete space $\mathbb{R}$. Because the coordinate projections $x \mapsto x_n$ are continuous into the Hausdorff space $D$, each locus $\{x \in D^{\mathbb{N}} : x_n = x_0\}$ is closed, and therefore $C = \bigcap_{n \in \mathbb{N}} \{x \in D^{\mathbb{N}} : x_n = x_0\}$ is closed.

For each $a \in D$, the basic open set $N_{(a)} = \{x \in D^{\mathbb{N}} : x_0 = a\}$ meets $C$ only at the constant sequence with value $a$, so $C$ is discrete in the subspace topology. Since $D$ is uncountable, $C$ is an uncountable closed discrete subspace, which [excludes countable extent](../../theorems/uncountable-closed-discrete-obstructs-countable-extent.md). $\blacksquare$
