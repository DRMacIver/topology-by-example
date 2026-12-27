---
name: 'Which sets are compact?'
order: 3
status: lean
lean: TopologyByExample.IdealPoint.System.compact_at_star
---
## Statement

If $p\in K$, then $K$ is compact if and only if
$K\setminus\{p\}\in\mathcal I^\perp$. A subset of $D$ is compact
if and only if it is finite.

## Proof

*Necessity.* For each small $A$, cover $K$ by the complement of $A$ and the
singletons from $K\cap A$. A finite subcover forces $K\cap A$ to
be finite.

*Sufficiency.* After choosing a cover member containing $p$,
only finitely many points of $K$ remain to be covered. A subset
omitting $p$ is discrete, so its singleton cover suffices to test
compactness. $\blacksquare$
