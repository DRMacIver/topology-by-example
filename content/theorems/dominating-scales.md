---
name: Dominating scales
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.exists_dominating_scale
references:
- source: tsaban-2017-selection
  locator: Definition 1.8 and Lemma 1.9
---
## Statement

A *$\mathfrak{d}$-scale* is a dominating family $(f_\alpha)_{\alpha < \mathfrak{d}}$
of strictly increasing functions $\mathbb{N} \to \mathbb{N}$ such that
$$
\alpha < \beta \quad \Longrightarrow \quad f_\beta \not\le^* f_\alpha,
$$
where $\mathfrak{d}$ and $\le^*$ are the
[dominating number and eventual order](bounding-dominating-splitting-numbers.md).
There exists a $\mathfrak{d}$-scale.

## Proof

Choose a dominating family of cardinality $\mathfrak{d}$ and enumerate it as
$(u_\alpha)_{\alpha < \mathfrak{d}}$ over the initial ordinal of $\mathfrak{d}$.
We define $f_\alpha : \mathbb{N} \to \mathbb{N}$ by transfinite recursion on
$\alpha < \mathfrak{d}$.

At stage $\alpha < \mathfrak{d}$, the family $\{f_\xi : \xi < \alpha\}$ has
cardinality less than $\mathfrak{d}$ and is therefore not dominating. Hence
there is a function $g_\alpha : \mathbb{N} \to \mathbb{N}$ with
$g_\alpha \not\le^* f_\xi$ for every $\xi < \alpha$. Choose a strictly
increasing function $f_\alpha : \mathbb{N} \to \mathbb{N}$ satisfying
$f_\alpha(n) \ge \max(g_\alpha(n), u_\alpha(n))$ for all $n \in \mathbb{N}$.

For every $\xi < \alpha$, we have $f_\alpha \not\le^* f_\xi$, since
$f_\alpha \le^* f_\xi$ would imply $g_\alpha \le^* f_\xi$. Finally, the
completed family $(f_\alpha)_{\alpha < \mathfrak{d}}$ is dominating because
each $f_\alpha$ pointwise dominates $u_\alpha$ and $(u_\alpha)$ is dominating.
$\blacksquare$
