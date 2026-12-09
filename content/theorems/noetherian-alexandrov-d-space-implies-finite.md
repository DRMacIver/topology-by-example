---
name: 'Noetherian Alexandrov $d$-spaces are finite'
kind: implication
hypotheses: [noetherian, alexandrov, d-space]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_noetherian_of_alexandrov_of_dSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) [Alexandrov](../properties/alexandrov.md) [$d$-space](../properties/d-space.md) is [finite](../properties/finite.md).

## Proof

Suppose for contradiction that $X$ is an infinite Noetherian Alexandrov $d$-space. In any infinite open set $U$, the open cover $\{\uparrow y : y \in U\}$ has a finite subcover because $X$ is Noetherian, so some $y \in U$ has $\uparrow y$ infinite. Starting from $U = X$ gives $x_0$ with $\uparrow x_0$ infinite. Given $x_n$ with $\uparrow x_n$ infinite, the set $S = (\uparrow x_n) \setminus \{x_n\} = (\uparrow x_n) \cap (X \setminus \overline{\{x_n\}})$ is open and infinite, so it contains $x_{n+1}$ with $x_n < x_{n+1}$ and $\uparrow x_{n+1}$ infinite. The resulting strictly ascending chain $D = \{x_n : n \in \mathbb{N}\}$ is directed; because $X$ is a $d$-space, $D$ has a least upper bound $s \in \overline{D}$. The open neighbourhood $\uparrow s$ meets $D$ at some $x_k$, giving $x_{k+1} \le_\tau s \le_\tau x_k$ and hence $x_{k+1} = x_k$ by T₀ separation, a contradiction. $\blacksquare$
