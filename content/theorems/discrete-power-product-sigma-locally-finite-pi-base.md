---
name: "A σ-locally finite $\\pi$-base using a discrete power"
kind: general
concerns: {properties: [sigma-locally-finite-pi-base, discrete]}
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.prod_discrete_power
---
## Statement

Suppose $(U_i)_{i\in I}$ is a $\pi$-base for $X$, and give $I$
the [discrete topology](../properties/discrete.md).
Then $X\times I^{\mathbb N}$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

For $s\in I^n$ and $i\in I$ take the rectangles
$$
U_i\times\{f\in I^{\mathbb N}:f|_n=s,\ f(n)=i\}.
$$
At a fixed $n$ the cylinders in the second coordinate form
an open partition, so every point has a neighbourhood meeting
at most one of these rectangles. Finally, every nonempty open
set in the product contains $V\times[s]$, with $V$ nonempty
open and $[s]$ the cylinder of a finite prefix $s$. Choose
$U_i\subseteq V$ and append $i$ to $s$ to obtain a rectangle
inside the given set. $\blacksquare$
