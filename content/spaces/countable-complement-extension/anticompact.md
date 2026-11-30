---
value: true
status: lean
lean: TopologyByExample.CountableComplementExtension.anticompactSpace
---
We show that every compact set $S$ is finite. Every countable set $T$ is closed, by the
description of the [open sets](results/open-sets.md), and so is every subset of $T$. So
$T$ is discrete in its subspace topology: each $t \in T$ has the open neighbourhood
$\mathbb{R} \setminus (T \setminus \{t\})$, which meets $T$ only in $t$.

Suppose that $S$ is compact and infinite. It contains a countably infinite set $T$, which is
closed, so $T = T \cap S$ is a closed subset of a compact set and is compact. It is also
discrete, and [compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
a contradiction. $\blacksquare$
