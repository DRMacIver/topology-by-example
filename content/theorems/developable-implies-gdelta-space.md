---
name: Every developable space is a $G_\delta$ space
kind: implication
hypotheses: [developable]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.Develop.gDelta
---
## Statement

Every [developable](../properties/developable.md) space is a
[$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Given a closed set $F$ and a development $(\mathcal U_n)$, let $W_n$
be the union of the members of $\mathcal U_n$ meeting $F$. Each
$W_n$ is open and contains $F$. For $x\notin F$ some $\mathcal U_n$
has the star of $x$ contained in the complement of $F$. Then no member
of $\mathcal U_n$ containing $x$ meets $F$, so $x\notin W_n$.
Hence $F=\bigcap_n W_n$. $\blacksquare$
