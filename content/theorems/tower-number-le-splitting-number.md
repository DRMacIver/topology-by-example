---
name: The tower number is at most the splitting number
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.towerNumber_le_splittingNumber
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 3 (van Douwen), Theorem 3.1(a)
---
## Statement

The [tower number](../axioms/tower-number-aleph-one.md) is at most the [splitting number](../axioms/splitting-number-aleph-one.md): $\mathfrak{t} \le \mathfrak{s}$.

## Proof

Let $\mathcal{S} = \{S_\alpha : \alpha < \kappa\}$ be a splitting family of cardinality $\kappa = \mathfrak{s}$. If $\kappa < \mathfrak{t}$, build by transfinite recursion along $\alpha < \kappa$ an almost-decreasing chain $(A_\alpha)_{\alpha < \kappa}$ of infinite subsets of $\mathbb{N}$ such that at each successor step $A_{\alpha+1}$ is chosen as an infinite subset of either $A_\alpha \cap S_\alpha$ or $A_\alpha \setminus S_\alpha$, and at each limit stage $\lambda < \kappa < \mathfrak{t}$ a pseudo-intersection $A_\lambda$ exists. Finally, since $\kappa < \mathfrak{t}$, the entire chain has an infinite pseudo-intersection $A$, which is almost contained in $S_\alpha$ or $\mathbb{N} \setminus S_\alpha$ for every $\alpha < \kappa$ and is therefore split by no member of $\mathcal{S}$, a contradiction. $\blacksquare$
