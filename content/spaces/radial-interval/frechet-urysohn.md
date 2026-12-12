---
value: true
status: lean
lean: TopologyByExample.RadialInterval.frechet
---
Use the [wedge description](results/wedge.md), collapsing the closed
set $\{0\}\times D$ in the metrizable space $\mathbb R\times D$.

The quotient map $q$ is closed, since the saturation of a closed set is
either that set or its union with the closed set being collapsed.
Given $x\in\overline A$ in the quotient, $q(\overline{q^{-1}(A)})$
is closed and contains $A$, so it contains $x$. Choose a point over
$x$ in $\overline{q^{-1}(A)}$. By first countability in the domain it
is a limit of a sequence from $q^{-1}(A)$, whose image converges to $x$. $\blacksquare$
