---
name: ω-bounded spaces are countably compact
kind: implication
hypotheses: [omega-bounded]
conclusion: countably-compact
status: proved
---
## Statement

Every [ω-bounded](../properties/omega-bounded.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Let $X$ be ω-bounded and let $U_0, U_1, \dots$ be a countable open cover with
no finite subcover. Choose $x_n \notin U_0 \cup \dots \cup U_n$. The closure
$K$ of the countable set $\{x_n : n \in \mathbb{N}\}$ is compact, so finitely
many of the $U_i$, say $U_0, \dots, U_m$, cover $K$. But
$x_m \in K$ lies in none of them. $\blacksquare$
