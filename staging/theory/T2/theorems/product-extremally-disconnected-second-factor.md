---
name: If a product is extremally disconnected and its first factor is nonempty, its second factor is extremally disconnected
kind: transfer
operator: product
clauses:
  - [~result.extremally-disconnected, arg2.extremally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.extremallyDisconnected_of_prod_right
lean_proof: "fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [extremally disconnected](../properties/extremally-disconnected.md) and $X$ is nonempty, then $Y$ is extremally disconnected.

## Proof

Let $\pi \colon X \times Y \to Y$ be the projection. It is continuous, it is open (the image of an open box $A \times B$ is $B$ or $\emptyset$, and images commute with unions), and it is surjective because $X$ is nonempty.

For an open map $\pi$ and any $S \subseteq Y$ we have $\pi^{-1}(\overline{S}) = \overline{\pi^{-1}(S)}$. The inclusion $\supseteq$ holds because $\pi^{-1}(\overline{S})$ is closed and contains $\pi^{-1}(S)$. For $\subseteq$, let $p \in \pi^{-1}(\overline{S})$ and let $N$ be an open neighbourhood of $p$. Then $\pi(N)$ is an open neighbourhood of $\pi(p) \in \overline{S}$, so it meets $S$: some $q \in N$ has $\pi(q) \in S$, that is, $N$ meets $\pi^{-1}(S)$. Hence $p \in \overline{\pi^{-1}(S)}$.

Now let $V$ be open in $Y$. Then $\pi^{-1}(V)$ is open in $X \times Y$, so its closure $\overline{\pi^{-1}(V)} = \pi^{-1}(\overline{V})$ is open. Since $\pi$ is surjective, $\overline{V} = \pi\bigl(\pi^{-1}(\overline{V})\bigr)$, the image of an open set under an open map, so $\overline{V}$ is open. $\blacksquare$

The hypothesis that $X$ is nonempty is needed: $\emptyset \times Y$ is empty, and so extremally disconnected, whatever $Y$ is.
