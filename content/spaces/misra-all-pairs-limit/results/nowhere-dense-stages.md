---
name: Nowhere dense finite stages
status: lean
lean: TopologyByExample.MisraAllPairs.isNowhereDense_range_toLimit
---
## Statement

For every $n \in \mathbb{N}$, the image $j_n(X_n)$ is nowhere dense in $X_\omega$.

## Proof

The image $j_n(X_n)$ is [closed](closed-stages.md), so it suffices to show that its interior is empty. Let $x \in X_n$ and let $U \subseteq X_\omega$ be an open neighbourhood of $j_n(x)$. Since $j_{n+1}(i_n(x)) = j_n(x)$, the preimage $j_{n+1}^{-1}(U)$ is an open neighbourhood of $i_n(x)$ in $X_{n+1}$.

In $X_{n+1}$, the copy of $E_0$ attached along $(x, x)$ has both apices identified with $i_n(x)$. Pulling $j_{n+1}^{-1}(U)$ back to that copy gives an open neighbourhood of the apex $a$ in $E_0$, which therefore contains a cell $z$ of that copy. Let $y \in X_{n+1}$ be the image of $z$. Then $y \in j_{n+1}^{-1}(U)$ and $y \notin i_n(X_n)$. Because $j_{n+1}$ is injective (by [closed finite-stage embeddings](closed-stages.md)) and $j_{n+1}(i_n(X_n)) = j_n(X_n)$, we have $j_{n+1}(y) \in U \setminus j_n(X_n)$. Thus $U \not\subseteq j_n(X_n)$, so $j_n(X_n)$ has empty interior. $\blacksquare$
