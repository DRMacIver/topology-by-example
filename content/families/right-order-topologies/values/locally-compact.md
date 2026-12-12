---
property: locally-compact
value: true
status: lean
lean: TopologyByExample.LocalMore.upper
---
## Proof

Every neighbourhood of $x$ either contains an open ray $(a,\to)$ with
$a<x$, or is the whole space. In the first case choose $a<b<x$ if possible.
The [compact ray](../results/closed-rays-compact.md) $[b,\to)$ contains
the open ray $(b,\to)$ and lies in the given neighbourhood. If there is no
such $b$, the open ray $(a,\to)$ itself equals $[x,\to)$. For the whole
space use the same argument if $x$ has a smaller element. Otherwise the
whole space equals $[x,\to)$. $\blacksquare$
