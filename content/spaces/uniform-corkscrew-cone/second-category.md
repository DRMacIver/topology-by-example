---
value: true
status: lean
lean: TopologyByExample.UniformConeCorkscrew.not_isMeagre_univ
---
Because the Tychonoff corkscrew $X$ is nonempty and [scattered](../tychonoff-corkscrew/scattered.md), it has an isolated point $x \in X$. The spine $S = \{x\} \times (0, 1]$ is open in the product $X \times (0, 1]$, hence open in $C(X)$, and homeomorphic to $(0, 1]$.

The interval $(0, 1]$ is nonempty, regular, and weakly locally compact, so it is a [Baire space](../../theorems/regular-weakly-locally-compact-implies-baire.md) and therefore not meagre in itself. If $C(X)$ were meagre in itself — say $C(X) = \bigcup_{n \in \mathbb{N}} A_n$ with each $A_n$ nowhere dense in $C(X)$ — then because $S$ is open in $C(X)$, each intersection $A_n \cap S$ would be nowhere dense in $S$, making $S = \bigcup_{n \in \mathbb{N}} (A_n \cap S)$ meagre in itself, a contradiction. Hence $C(X)$ is of second category. $\blacksquare$
