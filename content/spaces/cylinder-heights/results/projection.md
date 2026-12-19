---
name: Compact sets outside the intact cylinders
order: 4
status: lean
lean: TopologyByExample.CylinderHeights.projection
---
## Statement

Each compact subset of the [strip](../index.md) meets only finitely
many columns outside the cylinders at points of $M$.

## Proof

For compact $K$ let $E_q$ be the projection onto $B$ of the part of $K$
at heights at least $q$. This part is closed in $K$ by the lower-ray
topology, so its projection is compact and hence closed.

If $E_0$ has infinitely many points outside $M\times\beta\mathbb N$,
let $b_E$ be the column chosen for this family. The part of $K$ over
$b_E$ is nonempty and compact since $\{b_E\}$ is closed in $B$. Its
heights have a maximum $t$, for otherwise the rays ending at those
heights cover the part with no finite subcover. Now $b_E\in E_q$ exactly
when $q\le t$. Thus $(b_E,t)$ was removed, a contradiction. $\blacksquare$
