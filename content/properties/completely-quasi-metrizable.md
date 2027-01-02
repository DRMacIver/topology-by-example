---
name: Completely quasi-metrizable
aliases: []
role: secondary
counted: false
lean: (TopologyByExample.CompletelyQuasiMetrizableSpace X)
lean_invariant: TopologyByExample.CompletelyQuasiMetrizableSpace.invariant
forms:
  adjective: completely quasi-metrizable
  predicate: is completely quasi-metrizable
  negation: is not completely quasi-metrizable
  plural: are completely quasi-metrizable
  plural_negation: are not completely quasi-metrizable
references:
  - {source: de-brecht-quasi-polish, locator: "Definition 15", note: "definition of a complete quasi-metric, following M. Smyth"}
---
## Definition

A sequence $(x_n)$ is *forward Cauchy* for a
[quasi-metric](quasi-metrizable.md) $d$ if for every $\varepsilon>0$
there is an $N$ such that $d(x_i,x_j)<\varepsilon$ whenever $N\le i\le j$.
The quasi-metric is *Smyth complete* if each forward Cauchy sequence has
a limit for the metric $d^s(x,y)=\max\{d(x,y),d(y,x)\}$.

A space is **completely quasi-metrizable** if it admits a compatible
Smyth-complete quasi-metric.

## Motivation

The Cauchy condition compares earlier terms with later ones in just one
direction. Convergence controls both directions. This gives the second
player a [convergent strategy](../theorems/completely-quasi-metrizable-implies-convergently-strongly-choquet.md)
and ensures [sobriety](../theorems/completely-quasi-metrizable-implies-sober.md).
