---
name: Concentration of a bounding scale
kind: general
status: lean
lean: TopologyByExample.ScaleSets.concentrated_withFiniteSupport
references:
- source: tsaban-2017-selection
  locator: Lemma 2.10
- source: tsaban-zdomskyy-2010-scales
  locator: Theorem 2.20
---
## Statement

For subsets $A, Q \subseteq 2^{\mathbb{N}}$ and a cardinal $\kappa$, say that $A$ is *$\kappa$-concentrated on $Q$* if every open set $U \subseteq 2^{\mathbb{N}}$ containing $Q$ satisfies $|A \setminus U| < \kappa$.

Identify each subset of $\mathbb{N}$ with its characteristic function in $2^{\mathbb{N}}$, writing $[\mathbb{N}]^{<\omega}$ for the set of finite subsets of $\mathbb{N}$. Let $(f_\alpha)_{\alpha < \mathfrak{b}}$ be a [$\mathfrak{b}$-scale](bounding-scales.md), and put
$$A = [\mathbb{N}]^{<\omega} \cup \{\operatorname{range}(f_\alpha) : \alpha < \mathfrak{b}\}.$$
Then $A$ is $\mathfrak{b}$-concentrated on $Q = [\mathbb{N}]^{<\omega}$.

## Proof

Let $U \subseteq 2^{\mathbb{N}}$ be an open set containing $Q$. Its complement $2^{\mathbb{N}} \setminus U$ is closed in the compact space $2^{\mathbb{N}}$, hence compact, and is disjoint from $Q$. By the [compact support bound](compact-support-bounds.md), there is a function $g : \mathbb{N} \to \mathbb{N}$ such that every infinite subset of $\mathbb{N}$ in $2^{\mathbb{N}} \setminus U$ has its strictly increasing enumeration bounded pointwise by $g$.

Since $(f_\alpha)_{\alpha < \mathfrak{b}}$ is unbounded for $\le^*$, there exists $\alpha < \mathfrak{b}$ with $f_\alpha \not\le^* g$. For any $\beta$ with $\alpha \le \beta < \mathfrak{b}$, we have $f_\alpha \le^* f_\beta$, and $f_\beta$ is the strictly increasing enumeration of $\operatorname{range}(f_\beta)$. If $\operatorname{range}(f_\beta) \notin U$, then $f_\beta \le g$ pointwise and hence $f_\alpha \le^* g$, contradicting the choice of $\alpha$. Thus every element of $A \setminus U$ has the form $\operatorname{range}(f_\beta)$ for some $\beta < \alpha$. Since $\alpha < \mathfrak{b}$, there are fewer than $\mathfrak{b}$ such ordinals, so $|A \setminus U| < \mathfrak{b}$. $\blacksquare$
