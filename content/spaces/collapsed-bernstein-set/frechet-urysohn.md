---
value: true
status: lean
lean: TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.frechetUrysohnSpace
---
## Proof

Let $q:A\to A/D$ collapse the closed discrete set $D$ in
[Bernstein's connected set](../bernstein-connected-set/index.md).
For any closed $F\subseteq A$, the set $q^{-1}(q(F))$ is either $F$
or $F\cup D$, according as $F$ misses $D$ or meets it. Both are
closed, so $q(F)$ is closed in the quotient.

Suppose $x\in\overline S$ in $A/D$. The closed set
$q(\overline{q^{-1}(S)})$ contains $S$, so it contains $x$.
Choose $y\in\overline{q^{-1}(S)}$ with $q(y)=x$. Since $A$ is a
metric space, some sequence in $q^{-1}(S)$ converges to $y$.
Its image is a sequence in $S$ converging to $x$. $\blacksquare$
