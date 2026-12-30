---
name: Every colour is dense on the base
status: lean
lean: TopologyByExample.ColourGraph.full_colours
order: 10
---
## Statement

Every nonempty open subset of $D$ contains a point of each colour
$t\in[0,1]$.

## Proof

Fix arbitrary answers to countably many membership tests and
countably many unmodified tests $r_j$. Take a countable set
$T\subseteq\mathbb R$ separating the corresponding $Q_j$ by
intersection. For each pair of distinct sets put into $T$ one point
of their symmetric difference. Put the traces $T\cap Q_j$ of just
the positive answers in $\mathcal A$.

Take the set of markers required to be present and adjoin a marker
with code $(t,T,\mathcal A)$ above all ranks mentioned in the
membership requirements. Such a rank exists because every countable
subset of $\omega_1$ is bounded. This realizes all the answers in
colour $t$.

These are precisely the independence hypotheses of the
[realization theorem](../../../theorems/supported-prescriptions-retain-colours.md).
The modification of the tests therefore [retains every colour in
every nonempty open set](../../../theorems/dense-colours-under-countable-refinement.md). $\blacksquare$
