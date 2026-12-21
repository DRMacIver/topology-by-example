---
name: 'The continuum hypothesis implies a Sierpiński set exists'
kind: general
status: lean
lean: TopologyByExample.SetTheory.existsSierpinskiSet_of_ch
axiom_implication:
  hypothesis: ch
  conclusion: exists-sierpinski-set
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, Theorem 2.1, p. 205
---
## Statement

The [continuum hypothesis](../axioms/ch.md) implies the [existence of a Sierpiński set](../axioms/exists-sierpinski-set.md).

## Proof

Because $\mathbb{R}$ has a countable base, it has at most $\mathfrak{c}$ open subsets and hence at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ Lebesgue-null $G_\delta$ subsets. Under $\mathrm{CH}$, $\mathfrak{c} = \aleph_1$, so we may enumerate all Lebesgue-null $G_\delta$ subsets of $\mathbb{R}$ as $(G_\alpha)_{\alpha < \omega_1}$.

By transfinite recursion on $\alpha < \omega_1$, choose a point $x_\alpha \in \mathbb{R}$ outside $\bigcup_{\beta \le \alpha} G_\beta \cup \{x_\beta : \beta < \alpha\}$; this union is a countable union of Lebesgue-null sets and therefore has Lebesgue measure zero, so its complement in $\mathbb{R}$ is nonempty. The set $S = \{x_\alpha : \alpha < \omega_1\}$ is uncountable because the points $x_\alpha$ are pairwise distinct. For any Lebesgue-null set $N \subseteq \mathbb{R}$, outer regularity of Lebesgue measure yields open sets $U_n \supseteq N$ of measure less than $(n + 1)^{-1}$, so $G = \bigcap_{n \in \mathbb{N}} U_n$ is a Lebesgue-null $G_\delta$ set containing $N$. Picking $\beta_0 < \omega_1$ with $G = G_{\beta_0}$ gives $S \cap N \subseteq S \cap G_{\beta_0} \subseteq \{x_\alpha : \alpha < \beta_0\}$, which is countable. Hence $S$ is a Sierpiński set. $\blacksquare$
