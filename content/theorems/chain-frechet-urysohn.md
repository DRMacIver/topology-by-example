---
name: Fréchet–Urysohn chains
kind: general
concerns:
  properties: [frechet-urysohn]
status: lean
lean: TopologyByExample.JonesChain.frechetUrysohnSpace
---
## Statement

Let $Z$ be a [Fréchet–Urysohn](../properties/frechet-urysohn.md) space, and let $C_A(Z)$ be a [chain](../glossary/chain-along-thick-family.md) with the chain filter $\{Z\}$. Then $C_A(Z)$ is a Fréchet–Urysohn space.

## Proof

Let $x\in\overline S$ with $S\subseteq C_A(Z)$ and $x\notin S$.

Let $x$ be a point of a copy. Suppose that $w\notin\overline{\kappa_m^{-1}(S)}$ for all pairs $(m,w)$ with $\kappa_m(w)=x$. Then the complement of $S$ is a [neighbourhood](chain-neighbourhoods.md) of $x$, a contradiction. So $w\in\overline{\kappa_m^{-1}(S)}$ for some such pair. There is a sequence in $\kappa_m^{-1}(S)$ that converges to $w$, and $\kappa_m$ maps it to a sequence in $S$ that converges to $x$.

Let $x=+\infty$. For every $k\in\mathbb N$ the set $\{+\infty\}\cup\bigcup_{n>k}Z_n$ is a neighbourhood of $+\infty$. So there is a point $x_k\in S$ in a copy $Z_n$ with $n>k$. Every neighbourhood of $+\infty$ contains all copies $Z_n$ with $n$ sufficiently large. So $x_k\to+\infty$. The argument for $-\infty$ is the same. $\blacksquare$
