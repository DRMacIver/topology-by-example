---
value: false
status: lean
lean: TopologyByExample.ClosureComplementSubsets.not_baire_original
---
## Proof

The intersection $U = A \cap (7, 8) = \mathbb{Q} \cap (7, 8)$ is a nonempty countable open subset of $A$ with no isolated points. For each $q \in U$, the singleton $\{q\}$ is closed in $A$ and not open in $A$, so $A \setminus \{q\}$ is open and dense in $A$. The countable intersection $\bigcap_{q \in U} (A \setminus \{q\}) = A \setminus U$ is disjoint from the nonempty open set $U$ and is therefore not dense in $A$. Thus $A$ is not Baire. $\blacksquare$
