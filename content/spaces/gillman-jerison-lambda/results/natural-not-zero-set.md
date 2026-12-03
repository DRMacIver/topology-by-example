---
name: The naturals are not a zero-set
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_zeroSet_range_natural
references:
- source: gillman-jerison
  locator: 6P.5, p. 97
---
## Statement

There is no continuous function $f : \Lambda \to \mathbb{R}$ with $f^{-1}(\{0\}) = \mathbb{N}$.

## Proof

By the [interval-valued extension](interval-extension.md), the function $n \mapsto 1 / (n + 1)$ on $\mathbb{N}$ extends to a continuous function $h : \Lambda \to I$. Suppose $f : \Lambda \to \mathbb{R}$ is continuous with $f^{-1}(\{0\}) = \mathbb{N}$. Then $|f| + h$ is strictly positive everywhere on $\Lambda$: on $\mathbb{N}$ we have $h(n) = 1 / (n + 1) > 0$, while off $\mathbb{N}$ we have $|f(x)| > 0$ and $h(x) \ge 0$. Hence
$$
g(x) = \frac{1}{|f(x)| + h(x)} - 1
$$
defines a continuous function $g : \Lambda \to \mathbb{R}$ satisfying $g(n) = n$ for all $n \in \mathbb{N}$, contradicting the [unextendible natural-number function](unbounded-extension-obstruction.md). $\blacksquare$
