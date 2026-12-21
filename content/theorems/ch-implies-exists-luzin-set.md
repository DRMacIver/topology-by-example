---
name: 'The continuum hypothesis implies a Luzin set exists'
kind: general
status: lean
lean: TopologyByExample.SetTheory.existsLuzinSet_of_ch
axiom_implication:
  hypothesis: ch
  conclusion: exists-luzin-set
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, Theorem 2.1, p. 205
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies the [existence of a Luzin set](../axioms/exists-luzin-set.md).

## Proof

Because Baire space $\mathbb{N}^{\mathbb{N}}$ has a countable base, it has at most $2^{\aleph_0} = \mathfrak{c}$ open sets and hence at most $\mathfrak{c}$ closed nowhere-dense subsets. Under $\mathrm{CH}$, $\mathfrak{c} = \aleph_1$, so we may enumerate all closed nowhere-dense subsets of $\mathbb{N}^{\mathbb{N}}$ as $(F_\alpha)_{\alpha < \omega_1}$.

By transfinite recursion on $\alpha < \omega_1$, pick a point $x_\alpha \in \mathbb{N}^{\mathbb{N}}$ outside the countable union $\bigcup_{\beta \le \alpha} F_\beta \cup \{x_\beta : \beta < \alpha\}$; such a point exists because $\mathbb{N}^{\mathbb{N}}$ is completely metrizable and has no isolated points, so by the Baire category theorem no countable union of closed nowhere-dense sets and singletons covers $\mathbb{N}^{\mathbb{N}}$. The resulting set $L = \{x_\alpha : \alpha < \omega_1\}$ is uncountable because the points $x_\alpha$ are pairwise distinct. Given any meagre set $M \subseteq \mathbb{N}^{\mathbb{N}}$, write $M \subseteq \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ closed and nowhere dense. Each $K_n$ equals $F_{\beta_n}$ for some $\beta_n < \omega_1$, and putting $\gamma = \sup_{n \in \mathbb{N}} \beta_n < \omega_1$ yields $L \cap M \subseteq \{x_\alpha : \alpha < \gamma\}$, which is countable. Hence $L$ is a Luzin set. $\blacksquare$
