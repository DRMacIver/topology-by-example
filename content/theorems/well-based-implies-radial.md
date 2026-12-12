---
name: 'Well-based spaces are radial'
kind: implication
hypotheses: [well-based]
conclusion: radial
status: lean
lean: TopologyByExample.RadialMore.radial
---
## Statement

Well-based spaces are radial.

## Proof

For $x\in\overline A$, take a decreasing neighbourhood base
$(U_\alpha)_{\alpha<\lambda}$ at $x$. Choose $x_\alpha\in A\cap U_\alpha$.
Then $x_\beta\in U_\alpha$ for all $\beta\ge\alpha$, giving convergence to $x$. $\blacksquare$
