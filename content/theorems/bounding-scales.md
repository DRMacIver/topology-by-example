---
name: Unbounded increasing scales
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.exists_bounding_scale
references:
- source: tsaban-2017-selection
  locator: Definition 2.8 and Lemma 2.9
---
## Statement

A *$\mathfrak{b}$-scale* is a family $(f_\alpha)_{\alpha < \mathfrak{b}}$ of strictly increasing functions $\mathbb{N} \to \mathbb{N}$ that is unbounded for [eventual domination](bounding-dominating-splitting-numbers.md) and satisfies
$$
\alpha < \beta \quad \Longrightarrow \quad
f_\alpha(n) < f_\beta(n) \text{ for all sufficiently large } n.
$$
There exists a $\mathfrak{b}$-scale.

## Proof

Choose an unbounded family $(u_\alpha)_{\alpha < \mathfrak{b}}$ of functions $\mathbb{N} \to \mathbb{N}$ of cardinality $\mathfrak{b}$. We define $f_\alpha : \mathbb{N} \to \mathbb{N}$ by transfinite recursion on $\alpha < \mathfrak{b}$. Given $f_\xi$ for all $\xi < \alpha$, the family $\{f_\xi : \xi < \alpha\}$ has cardinality strictly less than $\mathfrak{b}$ and therefore has a common $\le^*$-bound $g_\alpha : \mathbb{N} \to \mathbb{N}$. Define $f_\alpha : \mathbb{N} \to \mathbb{N}$ recursively by
$$f_\alpha(0) = \max\bigl(g_\alpha(0) + 1,\ u_\alpha(0)\bigr), \qquad f_\alpha(n + 1) = \max\bigl(f_\alpha(n) + 1,\ g_\alpha(n + 1) + 1,\ u_\alpha(n + 1)\bigr).$$
Then $f_\alpha$ is strictly increasing, with $f_\alpha(n) > g_\alpha(n)$ and $f_\alpha(n) \ge u_\alpha(n)$ for every $n \in \mathbb{N}$.

For $\xi < \alpha$, since $f_\xi(n) \le g_\alpha(n) < f_\alpha(n)$ for all sufficiently large $n$, the family is strictly eventually increasing. Finally, any common $\le^*$-bound for $(f_\alpha)_{\alpha < \mathfrak{b}}$ would also be a $\le^*$-bound for $(u_\alpha)_{\alpha < \mathfrak{b}}$, contradicting the unboundedness of $(u_\alpha)_{\alpha < \mathfrak{b}}$. $\blacksquare$
