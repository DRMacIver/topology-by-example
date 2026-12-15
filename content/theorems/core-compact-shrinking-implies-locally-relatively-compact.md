---
name: 'Core-compact shrinking spaces are locally relatively compact'
kind: implication
hypotheses: [core-compact, shrinking]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.SatQ.locallyRelativelyCompact_of_shrinking
---
## Statement

Every core-compact shrinking space is locally relatively compact. No separation axiom is assumed.

## Proof

*A criterion for compactness.* Let $V \ll U$ be open sets and let $D \subseteq V$ be such that $U \setminus D$ is
open. Then $D$ is compact: given an open cover of $D$, add the open set $U \setminus D$. This covers $U$, so
finitely many members cover $V \supseteq D$, and the added set misses $D$.

Let $X$ be core-compact and shrinking. By core-compactness the open sets $V$ with $V \ll X$ cover $X$. Shrink
this cover: there are open sets $W_V \subseteq V$ covering $X$ with $\overline{W_V} \subseteq V$. A point $a$ lies
in some $W_V$, an open set whose closure lies in $V \ll X$. The closure is closed, so $X \setminus
\overline{W_V}$ is open, and the criterion with $U = X$ shows that $\overline{W_V}$ is compact. $\blacksquare$
