---
name: 'Saturated weak bases in Fréchet–Urysohn spaces'
kind: general
concerns:
  properties: [weakly-first-countable, frechet-urysohn, first-countable]
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.first
---
## Statement

Write $\uparrow\{x\}$ for the intersection of all open sets containing
$x$. Say $S\to x$ if every neighbourhood of $x$ contains all but finitely
many points of $S$.

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md)
and [Fréchet–Urysohn](../properties/frechet-urysohn.md). Suppose that
whenever $S\to x$ with $S$ infinite and $S\cap{\uparrow\{x\}}=\varnothing$,
there are an infinite $T\subseteq S$ and an open neighbourhood $U$ of $x$
such that the only point in $U$ to which any infinite subset of $T$
converges is $x$. Then $X$ is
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
