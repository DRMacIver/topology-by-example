---
name: Deforming the identity preserves the parameters along the section
kind: general
concerns:
  properties: [contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.section_fixed
---
## Statement

For the projection $p:B\to P$ and section $s$ of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md),
every homotopy $F:B\times I\to B$ with $F_0=1_B$ satisfies
$$
p(F(s(x),t))=x\qquad(x\in P,\ t\in I).
$$

## Proof

Apply the [parameter test](rigid-parameter-locus.md) with the whole
space as domain of the identity projection to $B$. It gives a clopen
subset of $P\times I$ containing $P\times\{0\}$ on which the asserted
equality holds. Each vertical interval is connected and meets this
set, so lies in it. $\blacksquare$
