---
value: false
status: lean
lean: TopologyByExample.DiscreteSupportExamples.not_countablyCompact_large
---
## Proof

Let $y_0, y_1, \dots$ be distinct points of $Y$, and for $n \in \mathbb{N}$ let $U_n$ consist of the points of $Y \setminus \{y_k : k \ge n\}$ and the vertices $v_A$ with $A \cap \{y_k : k \ge n\} = \emptyset$. If $v_A \in U_n$, then $N_A \subseteq U_n$, so $U_n$ is open. A finite subset of $Y$ contains only finitely many $y_k$, so the sets $U_n$ cover the space. They increase with $n$, and $y_n \notin U_n$, so no finite subfamily covers the space. $\blacksquare$
