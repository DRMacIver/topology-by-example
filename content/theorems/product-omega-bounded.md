---
name: Products of ω-bounded spaces are ω-bounded
kind: general
status: lean
lean: TopologyByExample.omegaBounded_pi
concerns:
  properties: [omega-bounded]
  operators: [countable-power]
---
## Statement

If $(X_i)_{i \in I}$ is a family of [ω-bounded](../properties/omega-bounded.md)
spaces, then the product $\prod_{i \in I} X_i$ is ω-bounded.

## Proof

Let $\pi_i$ be the projections, and let $A \subseteq \prod_i X_i$ be countable.
Each $\pi_i(A)$ is countable, so its closure $K_i$ in $X_i$ is compact. The set
$K = \prod_i K_i$ is compact, by [Tychonoff's theorem](tychonoff.md). It is
closed, since its complement is the union of the open sets
$\pi_i^{-1}(X_i \setminus K_i)$. It contains $A$, since $\pi_i(A) \subseteq K_i$
for every $i$. So $\overline{A}$ is a closed subset of the compact set $K$, and
hence compact. $\blacksquare$
