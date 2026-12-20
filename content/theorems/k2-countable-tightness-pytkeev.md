---
name: The Pytkeev property in compactly generated T₁ spaces
kind: implication
hypotheses: [k2-space, t1, countable-tightness]
conclusion: pytkeev
status: lean
lean: TopologyByExample.PytkeevSpace.of_compactlyGenerated
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[T₁](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md) has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

Let $x\in\overline S\setminus S$ for a countable set $S$, and let $U$
be an open neighbourhood of $x$. The set $E=(X\setminus U)\cup S$
is not closed. There is a continuous map $f:K\to X$ from a compact
Hausdorff space with some $p\in\overline{f^{-1}[E]}\setminus f^{-1}[E]$.
Take a compact neighbourhood $L$ of $p$ inside $f^{-1}[U]$.

Then $f(p)$ is in the closure of $S\cap f[L]$ but outside $S$.
Since finite sets are closed, $S\cap f[L]$ is infinite. In the
[way-below criterion](compact-pytkeev-way-below.md) take every $V_m$
equal to the compact set $f[L]$. $\blacksquare$
