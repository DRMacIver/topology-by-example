---
value: false
status: lean
lean: TopologyByExample.RadialInterval.not_firstCountableTopology
---
By [the description of $X$ as a wedge](results/wedge.md), $X$ is homeomorphic to the space
obtained from the metrizable space $\mathbb{R} \times D$ ($D$ discrete) by collapsing the closed set
$A = \{0\} \times D$ to a point. The set $A$ is infinite, closed and discrete in
$\mathbb{R} \times D$ (the open set $\mathbb{R} \times \{\ell\}$ meets it only in $(0, \ell)$), and
has empty interior. So the quotient is not first countable, by the theorem that
[collapsing a set containing an infinite closed discrete set of non-interior points destroys first countability](../../theorems/collapse-not-first-countable.md).
$\blacksquare$
