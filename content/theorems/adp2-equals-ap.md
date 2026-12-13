---
name: The asymmetric almost disjointness principle cardinal $\mathfrak{adp}_2$ equals $\mathfrak{ap}$
kind: general
status: lean
lean: TopologyByExample.AlmostDisjointnessPrinciples.adp2_eq_ap
references:
- {source: rodrigues-2026-almost-disjointness-q-spaces, locator: "Theorem 2.3"}
---
## Statement

Let $\mathfrak{ap}$ be the least cardinality of $\mathcal{A} \cup \mathcal{B}$ for orthogonal families $\mathcal{A}, \mathcal{B} \subseteq [\mathbb{N}]^{\aleph_0}$ whose union $\mathcal{A} \cup \mathcal{B}$ is an almost disjoint family and for which $\mathcal{A}$ is not weakly separated from $\mathcal{B}$, and let $\mathfrak{adp}_2$ be the same minimum with only $\mathcal{B}$ required to be an almost disjoint family. Then, in ZFC,
$$\mathfrak{adp}_2 = \mathfrak{ap}.$$

## Proof

Every witness for $\mathfrak{ap}$ has $\mathcal{B}$ almost disjoint, so $\mathfrak{adp}_2 \le \mathfrak{ap}$. Conversely, suppose $\mathcal{A}, \mathcal{B} \subseteq [\mathbb{N}]^{\aleph_0}$ are orthogonal with $\mathcal{B}$ almost disjoint, $\mathcal{A}$ not weakly separated from $\mathcal{B}$, and $|\mathcal{A} \cup \mathcal{B}| < \mathfrak{ap}$. Since $\mathfrak{ap} \le \mathfrak{c}$, we have $|\mathcal{A}| < \mathfrak{c}$, so the almost disjoint refinement theorem yields an almost disjoint family $\mathcal{A}' = \{a' : a \in \mathcal{A}\}$ with each $a' \subseteq a$ infinite.

Then $\mathcal{A}' \perp \mathcal{B}$ and $\mathcal{A}' \cup \mathcal{B}$ is an almost disjoint family of cardinality at most $|\mathcal{A} \cup \mathcal{B}| < \mathfrak{ap}$. By definition of $\mathfrak{ap}$, some $X \subseteq \mathbb{N}$ weakly separates $\mathcal{A}'$ from $\mathcal{B}$. Since $a' \subseteq a$ for all $a \in \mathcal{A}$, the same $X$ weakly separates $\mathcal{A}$ from $\mathcal{B}$, a contradiction. $\blacksquare$
