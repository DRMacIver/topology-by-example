---
name: 'Large jumps are finite in number'
order: 2
status: lean
lean: TopologyByExample.OrdinalFunction.jump_finite
---
## Statement

Fix a compatible metric $d$ on $G$. For every $f\in H_\alpha(G)$ and
$\varepsilon>0$, only finitely many $i<\kappa$ satisfy
$d(f(i),f(i+1))>\varepsilon$.

## Proof

The pairs $(s,t)\in K^2$ with $d(f(s),f(t))\ge\varepsilon$ form a
compact set. For each $i<\kappa$ the pairs separated by the clopen
cut $[0,i]$ form an open set in $K^2$. These open sets cover the
compact set, so finitely many cuts suffice. Only the cut at $i$
separates $i$ from $i+1$, so every required $i$ occurs among those
finitely many cuts. $\blacksquare$
