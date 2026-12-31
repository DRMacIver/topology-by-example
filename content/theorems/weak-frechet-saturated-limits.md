---
name: 'Saturated weak bases in Fréchet–Urysohn spaces'
kind: general
concerns:
  properties: [weakly-first-countable, frechet-urysohn, first-countable]
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.first
---
## Statement

Suppose that for every infinite $S$ converging to $x$ and disjoint
from the saturation of $\{x\}$ one can choose an infinite $T\subseteq S$
and a neighbourhood of $x$ in which $x$ is the only limit of any
infinite subset of $T$. Then a
[weakly first countable](../properties/weakly-first-countable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space is
[first countable](../properties/first-countable.md).

## Proof

As in the [saturation argument](weak-base-saturated-limits.md), the
saturations $C_n(x)$ of a decreasing weak base at $x$ refine the
neighbourhoods of $x$ and contain almost all points of every infinite
set converging to $x$.

If $C_n(x)$ were not a neighbourhood, there would be a sequence in its
complement converging to $x$. This sequence must have finite range by
the preceding observation. Then $x$ lies in the closure of one of its
singletons, which puts the corresponding term in the saturation of
$\{x\}$ and hence in $C_n(x)$. This contradiction shows the $C_n(x)$
form a countable neighbourhood base. $\blacksquare$
