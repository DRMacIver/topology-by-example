---
name: 'Continuous ultrafilter limits of sections'
kind: general
concerns:
  properties: [pseudocompact, separable, countable-tightness, countably-compact, k1-space, pseudoradial]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.continuous_limit
---
## Statement

Let $X$ be [pseudocompact](../properties/pseudocompact.md) and let
$Y$ satisfy one of the five [countable trace hypotheses](real-function-countable-traces.md).
For every separately continuous $f:X\times Y\to\mathbb R$, sequence
$(a_n)$ in $X$ and ultrafilter $u$ on $\mathbb N$, the pointwise
limit
$$
g(y)=\lim_{n\to u} f(a_n,y)
$$
exists and is continuous on $Y$.

## Proof

For each fixed $y$, existence follows from
[realisation of ultrafilter limits](pseudocompact-ultrafilter-realisation.md).
For any countable $D\subseteq Y$ apply the same result simultaneously
to $x\mapsto f(x,y)$ for $y\in D$. It gives $x_D\in X$ such that
$g(y)=f(x_D,y)$ on $D$. This section is continuous on $Y$.
The continuous map $e(y)=(f(a_n,y))_{n\in\mathbb N}$ determines $g(y)$
by uniqueness of the ultrafilter limit. Apply the
[countable trace test](real-function-countable-traces.md).
$\blacksquare$
