---
name: 'Homeomorphisms extend over attached lines'
kind: general
concerns:
  operators: [attached-lines]
status: lean
lean: TopologyByExample.AttachedLines.congr
---
## Statement

Each homeomorphism $f\colon X\to Y$ induces a homeomorphism between
the spaces with [attached lines](../operators/attached-lines.md)
$L(X)$ and $L(Y)$.

## Proof

Send $(x,t)$ to $(f(x),t)$. This restricts to $f$ on the zero section
and to the identity in the real coordinate on each line, so it is
continuous. The same formula with $f^{-1}$ gives a continuous inverse. $\blacksquare$
