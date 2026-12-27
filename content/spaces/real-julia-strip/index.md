---
name: Real Julia strip
aliases: [real quadratic Julia graph]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.QuadraticJuliaStrip.nonempty}
lean:
  type: TopologyByExample.QuadraticJuliaStrip
  module: TopologyByExample.Spaces.QuadraticJuliaStrip
forms:
  subject: the real Julia strip
---
## Definition

For real $b$ put $f_b(x)=x^2+b$. The **real Julia strip** is the
subspace
$$
 S=\{(b,x)\in[-3,-2]\times\mathbb R:
                  (f_b^n(x))_{n\ge0}\text{ is bounded}\}
$$
of the plane. More generally write $S_L$ for the strip obtained
using $[-2-L,-2]$ with $L>0$, so $S=S_1$.

## Description

All the [Julia sets](../../families/quadratic-julia-sets/index.md)
in this parameter interval are real and agree with their
[filled Julia sets](../../families/filled-quadratic-julia-sets/results/real-orbits.md).
They are Cantor sets up to the last fibre $\{-2\}\times[-2,2]$.
A [sign code](results/cylinder.md) traces a path across the strip.
These paths can meet only on the last fibre.

The strip is [compact](compact.md) and [contractible](contractible.md).
A point has a [basis of connected neighbourhoods](results/connected-neighbourhoods.md)
exactly on the last fibre. The [cut points](results/cuts.md)
form a [copy of the rationals](results/rationals.md) [dense there](results/cut-closure.md).
Deleting a point preserves [path connectedness](results/paths.md)
exactly on the opposite fibre. The [dynamics up to conjugacy](results/length.md)
are independent of $L$.
