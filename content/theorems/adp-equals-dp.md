---
name: The almost disjointness principle cardinal $\mathfrak{adp}$ equals $\mathfrak{dp}$
kind: general
status: lean
lean: TopologyByExample.AlmostDisjointnessPrinciples.adp_eq_dp
references:
- {source: rodrigues-2026-almost-disjointness-q-spaces, locator: "Theorem 2.2"}
---
## Statement

Call two families $\mathcal{A}, \mathcal{B} \subseteq [\mathbb{N}]^{\aleph_0}$ *orthogonal* ($\mathcal{A} \perp \mathcal{B}$) if $a \cap b$ is finite for every $a \in \mathcal{A}$ and $b \in \mathcal{B}$, and say that $\mathcal{A}$ is *weakly separated* from $\mathcal{B}$ if there exists $X \subseteq \mathbb{N}$ such that $a \cap X$ is infinite for every $a \in \mathcal{A}$ and $b \cap X$ is finite for every $b \in \mathcal{B}$.

Let $\mathfrak{dp}$ be the least cardinality of $\mathcal{A} \cup \mathcal{B}$ for orthogonal families $\mathcal{A}, \mathcal{B} \subseteq [\mathbb{N}]^{\aleph_0}$ such that $\mathcal{A}$ is not weakly separated from $\mathcal{B}$, and let $\mathfrak{adp}$ be the same minimum with $\mathcal{A}$ required to be an almost disjoint family. Then, in ZFC,
$$\mathfrak{adp} = \mathfrak{dp}.$$

## Proof

Every witness for $\mathfrak{adp}$ is also a witness for $\mathfrak{dp}$, so $\mathfrak{dp} \le \mathfrak{adp}$. For the reverse inequality, let $\mathcal{A}, \mathcal{B} \subseteq [\mathbb{N}]^{\aleph_0}$ be orthogonal families not weakly separated with $|\mathcal{A} \cup \mathcal{B}| < \mathfrak{adp}$. Since $\mathfrak{adp} \le \mathfrak{ap} \le \mathfrak{c}$ (a continuum-sized almost disjoint family admits a subset not weakly separated from its complement by Cantor's theorem), we have $|\mathcal{A}| < \mathfrak{c}$.

Choose an almost disjoint refinement $\mathcal{A}' = \{a' : a \in \mathcal{A}\}$ with each $a' \subseteq a$ infinite and pairwise almost disjoint: setting $\lambda = \max\{\aleph_0, |\mathcal{A}|\} < \mathfrak{c}$, pick an almost disjoint family $(b^\alpha_\xi : \xi < \lambda^+)$ inside each $a_\alpha$, define $F(\alpha)$ as the least $\beta \le \alpha$ for which $\lambda^+$ many $b^\beta_\xi$ meet $a_\alpha$ infinitely, exclude the union $Y$ of size at most $\lambda$ of all indices $\xi$ where $b^\beta_\xi$ meets $a_\alpha$ infinitely for some $\beta < F(\alpha)$, and recursively pick distinct $G(\alpha) \notin Y$ with $b^{F(\alpha)}_{G(\alpha)} \cap a_\alpha$ infinite, setting $a'_\alpha = a_\alpha \cap b^{F(\alpha)}_{G(\alpha)}$.

Then $\mathcal{A}'$ is an almost disjoint family orthogonal to $\mathcal{B}$ with $|\mathcal{A}' \cup \mathcal{B}| \le |\mathcal{A} \cup \mathcal{B}| < \mathfrak{adp}$. Hence $\mathcal{A}'$ is weakly separated from $\mathcal{B}$ by some $X \subseteq \mathbb{N}$. Because $a' \subseteq a$ for every $a \in \mathcal{A}$, the same set $X$ meets every $a \in \mathcal{A}$ infinitely and therefore weakly separates $\mathcal{A}$ from $\mathcal{B}$, a contradiction. $\blacksquare$
