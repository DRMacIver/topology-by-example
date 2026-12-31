---
value: true
status: lean
lean: TopologyByExample.ClopenRefinement.countableSetsClosed
lean_proof: TopologyByExample.ClopenRefinement.countableSetsClosed TopologyByExample.OmegaOne
---
Let $D\subseteq X$ be countable. We show it is nowhere dense. Inside
any nonempty open set $U$, take a [cylinder](results/finite-prescriptions.md)
and let $F$ be the finite set of its membership coordinates.
The set $F\cup\bigcup_{x\in D}x$ is countable, so choose a triple $m$
outside it. Adding the prescription $m\in x$ gives another cylinder,
which is nonempty. Thus $U\cap M_m$ is a nonempty open set disjoint from
$D$. This proves that $D$ is nowhere dense and therefore
[closed](nodec.md). $\blacksquare$

In particular $X$ is [anticompact](../../theorems/countable-sets-closed-implies-anticompact.md).
