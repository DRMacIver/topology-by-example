---
name: Every Rothberger subset of the real line has Lebesgue measure zero
kind: general
status: lean
lean: TopologyByExample.CohenAndRandomTopology.volume_eq_zero_of_rothberger_real
concerns:
  properties: [rothberger]
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: §2
- source: tsaban-2017-selection
  locator: §2
---
## Statement

Every subset $S \subseteq \mathbb{R}$ that is [Rothberger](../properties/rothberger.md) in the subspace topology has Lebesgue measure zero.

## Proof

Let $S \subseteq \mathbb{R}$ be Rothberger. We show that $\mu(S) \le \varepsilon$ for every $\varepsilon > 0$, where $\mu$ denotes Lebesgue outer measure on $\mathbb{R}$, which forces $\mu(S) = 0$.

Fix $\varepsilon > 0$. If $S$ is empty, $\mu(S) = 0 \le \varepsilon$. Otherwise set $r_n = \varepsilon / (4 \cdot 2^n)$ for each $n \in \mathbb{N}$. For each $n \in \mathbb{N}$, the family $\mathcal{U}_n = \{S \cap B(x, r_n) : x \in S\}$ is an open cover of $S$. Applying the Rothberger property to $(\mathcal{U}_n)_{n \in \mathbb{N}}$ yields a sequence $(c_n)_{n \in \mathbb{N}}$ in $S$ such that $S \subseteq \bigcup_{n \in \mathbb{N}} B(c_n, r_n)$. By countable subadditivity,
$$
\mu(S) \le \sum_{n=0}^{\infty} \mu(B(c_n, r_n)) = \sum_{n=0}^{\infty} 2 r_n = \sum_{n=0}^{\infty} \frac{\varepsilon}{2^{n+1}} = \varepsilon.
$$
Since $\varepsilon > 0$ was arbitrary, $\mu(S) = 0$. $\blacksquare$
