---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_sigmaPointFiniteBase
---
Suppose there were a base $\bigcup_n\mathcal B_n$ with each
$\mathcal B_n$ point-finite. For each point $p$ of the
[closed discrete set $P$](results/closed-layers.md), choose
$U_p\in\mathcal B_{f(p)}$ containing $p$ and no other point of $P$.
The $U_p$ are distinct.

For fixed $k$, take the traces on $D$ of the $U_p$ with $f(p)\le k$.
They form a point-finite indexed family of open sets on $D$.
The word space is completely metrizable by the
[first-difference metric](results/layers.md), so it is Baire.
The family is therefore [locally finite at every point of some
dense open set](../../theorems/point-finite-open-families-baire.md)
$G_k$ in $D$.

The intersection $G=\bigcap_k G_k$ is dense in $D$. At each $d\in G$
and for each $k$, some cylinder about $d$ meets only finitely many
$U_p$ with $f(p)\le k$. This contradicts the
[expansion result](results/expansion.md). $\blacksquare$
