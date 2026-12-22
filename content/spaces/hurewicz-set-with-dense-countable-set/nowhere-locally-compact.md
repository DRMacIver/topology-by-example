---
value: true
status: lean
lean: TopologyByExample.SpikedHurewiczSet.dense_nowhereLocallyCompact
---
The set $A\times\{0\}$ is closed in $X$. It has empty interior, because $Q\times R$ is dense in $X$: each neighbourhood of
$(a,0)$ contains a point $(q,r)$ with $q\in Q$ close to $a$ and $r\in R$ close to $0$. The singletons
$\{(q,r)\}$ with $q\in Q$ and $r\in R$ are closed. They have empty interior, because $R$ has no isolated points and
$(q,r')$ is close to $(q,r)$ when $r'\in R$ is close to $r$.

Thus $X$ is a union of countably many closed sets with empty interior. The traces of these sets on a nonempty open
$V\subseteq X$ are closed in $V$ with empty interior, so $V$ is not Baire.

Suppose that a compact $K\subseteq X$ has nonempty interior $V$. The space $K$ is compact Hausdorff, hence Baire, and so is
its open subset $V$. This is a contradiction. $\blacksquare$
