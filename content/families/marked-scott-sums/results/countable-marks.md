---
name: Simultaneous local constancy for countably many marks
when: [countable]
status: lean
lean: TopologyByExample.MarkedScottSum.marking_countable
order: 7
---
## Statement

Every countable $A\subseteq C$ admits simultaneous local constancy.

## Proof

Given $v_i:H\to C$ as in the definition, take the joint image
$K\subseteq C^{\mathbb N}$. This nonempty compact metrizable space
is a [Baire space](../../../theorems/regular-weakly-locally-compact-implies-baire.md).
For $i\in\mathbb N$ and $a\in A$, the set
$\{p\in K:p_i=a\}$ is closed. Its boundary is nowhere dense.
Choose $p\in K$ outside all these countably many boundaries.
Whenever $p_i\in A$, the point $p$ lies in the interior of its
coordinate fibre. Pulling back these neighbourhoods by the joint map
gives the required property at any preimage of $p$. $\blacksquare$
