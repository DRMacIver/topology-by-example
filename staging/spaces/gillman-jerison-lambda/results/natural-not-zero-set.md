---
name: The naturals are not a zero-set
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_zeroSet_range_natural
references:
- source: gillman-jerison
  locator: 6P.5, p. 97
---
## Statement

There is no continuous $f:\Lambda\to\mathbb R$ whose zero-set is exactly $\mathbb N$.

## Proof

Use the [interval-valued extension](interval-extension.md) to extend the function $n\mapsto1/(n+1)$ to a continuous $h:\Lambda\to[0,1]$. If $f$ had zero-set $\mathbb N$, the function $|f|+h$ would be strictly positive everywhere. Its reciprocal minus one would then be continuous and agree with $n\mapsto n$ on $\mathbb N$, contradicting the [extension obstruction](unbounded-extension-obstruction.md). $\blacksquare$
