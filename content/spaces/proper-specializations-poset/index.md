---
name: Scattered limit point compact non-pseudocompact lower-set poset
construction: base
lean:
  type: TopologyByExample.ProperSpecializations.X
  module: TopologyByExample.Spaces.ProperSpecializations
---
## Definition

Let $X$ be the partially ordered set of pairs $(n, (k, l)) \in \mathbb{N} \times (\mathbb{N} \times_{\mathrm{lex}} \mathbb{N})$ satisfying $k \le n$, ordered by $(n_1, p_1) \le (n_2, p_2)$ if and only if $n_1 = n_2$ and $p_1 \le_{\mathrm{lex}} p_2$. Thus $X$ is the disjoint union of well-ordered chains, the $n$-th of order type $\omega \cdot (n + 1)$. Endow $X$ with the lower-set (Alexandrov) topology.

## Properties

Because the order is well-founded, $X$ is scattered. Every infinite subset has an accumulation point, so $X$ is limit point compact, yet the projection $(n, p) \mapsto n$ to $\mathbb{R}$ is continuous and unbounded, so $X$ is not pseudocompact.
