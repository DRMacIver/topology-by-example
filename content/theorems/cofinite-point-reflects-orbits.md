---
name: Old orbits in the cofinite-point extension of a T₁ space
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t1, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.t1, ~result.open-orbits, arg1.open-orbits]
status: lean
lean: TopologyByExample.CofinitePoint.reflect_finite
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.CofinitePoint.reflect_finite,
    fun _ ↦ TopologyByExample.CofinitePoint.reflect_open⟩
---
## Statement

Let $X$ be [T₁](../properties/t1.md). Each homeomorphism orbit in $X$
is the trace of an orbit in its [cofinite-point extension](../operators/cofinite-point.md).
Thus if the extension has [finitely many orbits](../properties/finitely-many-orbits.md)
or [open orbits](../properties/open-orbits.md), so does $X$.

## Proof

Write $p$ for the added point. Extending a homeomorphism of $X$ by
fixing $p$ gives a homeomorphism of the extension. Conversely, suppose
a homeomorphism $h$ of the extension sends $x$ to $y$ with $x,y\in X$.
Both $p$ and $h(p)$ have only cofinite open neighbourhoods. Interchanging
them, with every other point fixed, is therefore a
[homeomorphism](cofinite-point-small-homeomorphism-groups.md).
This interchange fixes $y$ since $h$ is injective. Composing $h$ with
the interchange gives a homeomorphism fixing $p$ and still sending $x$
to $y$, so it restricts to one of $X$. The two assertions now follow
by taking traces. $\blacksquare$
