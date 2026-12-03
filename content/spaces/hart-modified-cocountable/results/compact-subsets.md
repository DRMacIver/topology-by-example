---
name: Compact subsets are countable
status: lean
lean: TopologyByExample.HartModifiedCocountable.countable_of_isCompact
---
## Statement

Every compact subset of $X$ is countable.

## Proof

Let $K \subseteq X$ be compact. Its image $q(K)$ under the [continuous collapse map](collapse-map.md) $q : X \to Y \cup \{*\}$ is compact in the cocountable topology on $Y \cup \{*\}$. Any compact subset of a cocountable space is finite: if it contained a countably infinite subset $E = \{x_n : n \in \mathbb{N}\}$, then the open cover $\{(Y \cup \{*\}) \setminus E\} \cup \{((Y \cup \{*\}) \setminus E) \cup \{x_n\} : n \in \mathbb{N}\}$ would have no finite subcover. Thus $q(K)$ is finite. Since every fibre of $q$ is countable (a singleton for points of $Y$, and the countable set $Z$ for $*$), $K \subseteq q^{-1}(q(K))$ is a finite union of countable sets and hence countable. $\blacksquare$
