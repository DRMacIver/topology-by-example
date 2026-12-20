---
name: ω-Rothberger domains give countable strong fan tightness for metrizable targets
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.omega-rothberger, ~arg2.metrizable, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.fanTightness_of_omega
---
## Statement

If $X$ is [ω-Rothberger](../properties/omega-rothberger.md)
and $Y$ is [metrizable](../properties/metrizable.md), the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Fix a compatible metric $d$ on $Y$. Suppose $f\in\overline{A_n}$
for every $n$. Partition $\mathbb N$ into infinite blocks $I_k$.
For $n\in I_k$ form the open sets
$$U_{ng}=\{x\in X:d(g(x),f(x))<1/(k+1)\},\qquad g\in A_n.$$
Every finite subset of $X$ lies in some $U_{ng}$ for each $n$,
since the corresponding finite tests define a neighbourhood of $f$.

Apply [indexed selection](omega-selections-indexed.md) separately
within each block. Choose one member of each $A_n$ so that
within each block every finite set lies in some selected $U_{ng}$.

A basic neighbourhood of $f$ prescribes open neighbourhoods of
$f(x)$ at finitely many points $x$. Choose $k$ so large that balls
of radius $1/(k+1)$ fit inside all these neighbourhoods. A selected
$U_{ng}$ in block $I_k$ containing the finite set then gives a
chosen function $g$ in the basic neighbourhood. $\blacksquare$
