---
name: If a product is extremally disconnected and its second factor is nonempty, its first factor is extremally disconnected
kind: transfer
operator: product
clauses:
  - [~result.extremally-disconnected, arg1.extremally-disconnected]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.extremallyDisconnected_of_prod_left
lean_proof: "fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [extremally disconnected](../properties/extremally-disconnected.md) and $Y$ is nonempty, then $X$ is extremally disconnected.

## Proof

Let $\pi \colon X \times Y \to X$ be the projection. It is continuous, it is open (the image of an open box $A \times B$ is $A$ or $\emptyset$, and images commute with unions), and it is surjective because $Y$ is nonempty.

For an open map $\pi$ and any $S \subseteq X$ we have $\pi^{-1}(\overline{S}) = \overline{\pi^{-1}(S)}$. The inclusion $\supseteq$ holds because $\pi^{-1}(\overline{S})$ is closed and contains $\pi^{-1}(S)$. For $\subseteq$, let $p \in \pi^{-1}(\overline{S})$ and let $N$ be an open neighbourhood of $p$. Then $\pi(N)$ is an open neighbourhood of $\pi(p) \in \overline{S}$, so it meets $S$: some $q \in N$ has $\pi(q) \in S$, that is, $N$ meets $\pi^{-1}(S)$. Hence $p \in \overline{\pi^{-1}(S)}$.

Now let $U$ be open in $X$. Then $\pi^{-1}(U)$ is open in $X \times Y$, so its closure $\overline{\pi^{-1}(U)} = \pi^{-1}(\overline{U})$ is open. Since $\pi$ is surjective, $\overline{U} = \pi\bigl(\pi^{-1}(\overline{U})\bigr)$, the image of an open set under an open map, so $\overline{U}$ is open. $\blacksquare$

The hypothesis that $Y$ is nonempty is needed: $X \times \emptyset$ is empty, and so extremally disconnected, whatever $X$ is.
