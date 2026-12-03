---
name: A closed discrete edge in a deleted product
kind: general
status: lean
lean: TopologyByExample.isClosed_isDiscrete_deletedProduct_edge
concerns:
  properties: [discrete, countable-extent]
---
## Statement

Let $X$ and $Y$ be topological spaces, and let $a \in X$ and $b \in Y$ with $\{b\}$ closed in $Y$. If every point of $X \setminus \{a\}$ is isolated in $X$, then the edge $(X \setminus \{a\}) \times \{b\}$ is closed and discrete in $(X \times Y) \setminus \{(a, b)\}$.

## Proof

Write $D = (X \times Y) \setminus \{(a, b)\}$. The edge $E = (X \setminus \{a\}) \times \{b\}$ is the preimage of the closed singleton $\{b\} \subseteq Y$ under the continuous second projection $D \to Y$, so $E$ is closed in $D$. For each $x \in X \setminus \{a\}$, the singleton $\{x\}$ is open in $X$, so its preimage under the continuous first projection $D \to X$ is an open subset of $D$ meeting $E$ only at $(x, b)$. Hence $E$ is discrete. $\blacksquare$
