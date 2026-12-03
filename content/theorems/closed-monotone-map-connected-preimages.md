---
name: Connected preimages under closed maps
kind: general
status: lean
lean: TopologyByExample.isPreconnected_preimage_of_connectedFibers
references:
- source: nadler-continuum-theory
  locator: 8.46, p. 137
---
## Statement

Let $f : X \to Y$ be a closed map whose fibres are connected. If $S \subseteq f(X)$ is connected, then $f^{-1}(S)$ is connected (the empty set counts as connected).

## Proof

We verify the closed-set criterion for connectedness: suppose $U, V \subseteq X$ are closed sets covering $f^{-1}(S)$ such that $f^{-1}(S) \cap U$ and $f^{-1}(S) \cap V$ are both nonempty. Because $f$ is closed, $f(U)$ and $f(V)$ are closed in $Y$. Using the hypothesis $S \subseteq f(X)$, we have $S = f(f^{-1}(S)) \subseteq f(U \cup V) = f(U) \cup f(V)$, and both $S \cap f(U)$ and $S \cap f(V)$ are nonempty.

Because $S$ is connected, $S \cap f(U) \cap f(V)$ is nonempty; choose $y$ in this intersection. Then $y \in S$, so $f^{-1}(\{y\}) \subseteq f^{-1}(S) \subseteq U \cup V$, and $f^{-1}(\{y\})$ meets both $U$ and $V$ (since $y \in f(U) \cap f(V)$). Because the fibre $f^{-1}(\{y\})$ is connected, it meets $U \cap V$, and therefore $f^{-1}(S) \cap U \cap V$ is nonempty. Hence $f^{-1}(S)$ is connected. $\blacksquare$
