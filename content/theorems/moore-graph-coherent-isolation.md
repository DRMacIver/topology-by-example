---
name: 'Isolating countably many vertices of the coherent graph'
kind: general
concerns:
  properties: [pseudonormal]
status: lean
lean: TopologyByExample.MooreGraphs.Coherent.isolates
---
## Statement

In the [coherent graph](moore-graph-coherent.md) cutoffs
isolate each countable set of labels.

## Proof

Take a countable set $S$ and choose $z<\omega_1$ above all
members of $S$. Extend $c_z$ by zero outside $z$. At $y$ choose
a cutoff $f(y)>c_z(y)$ also exceeding every $c_y(x)$ for which
$x<\min(y,z)$ and $c_y(x)\ne c_z(x)$. There are only finitely
many such disagreements by coherence.

For any edge $x\to y$ incident to $S$ we have $x<z$.
If $c_y(x)=c_z(x)$, its level is below $f(x)$. Otherwise
its level is below $f(y)$. $\blacksquare$
