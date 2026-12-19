---
name: The five countably infinite Toronto spaces
kind: characterisation
hypotheses: [toronto, countable, ~finite]
spaces: [discrete-naturals, indiscrete-naturals, cofinite-naturals, right-order-naturals, right-order-reverse-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.models
---
## Statement

A countably infinite space is [Toronto](../properties/toronto.md) if
and only if it is homeomorphic to one of the following topologies on
$\mathbb N$.

* The [discrete topology](../spaces/discrete-naturals/index.md).
* The [indiscrete topology](../spaces/indiscrete-naturals/index.md).
* The [cofinite topology](../spaces/cofinite-naturals/index.md).
* The [upper-set topology](../spaces/right-order-naturals/index.md),
  whose nonempty open sets are the tails $\{n,n+1,\ldots\}$.
* The [lower-set topology](../spaces/right-order-reverse-naturals/index.md),
  whose proper nonempty open sets are the initial segments $\{0,\ldots,n\}$.

## Proof

Let $X$ be a countably infinite Toronto space. If it fails T₀ it is
[indiscrete](infinite-toronto-not-t0-implies-indiscrete.md).
If it is T₁ it is
[discrete or cofinite](countable-t1-toronto-not-discrete-implies-cofinite.md).
In the remaining case the [order classification](toronto-order-classification.md)
gives the upper-set or lower-set topology of the initial ordinal of
cardinality $|X|$, which here is $\omega$.

Conversely, every infinite subset of $\mathbb N$ has an increasing
enumeration. For each of the five topologies this enumeration carries
the open sets onto precisely the relatively open sets, so it is a
homeomorphism onto the subset.

T₀ and T₁ distinguish the three cases in the proof. Within each of
the two pairs, exactly one topology has an open singleton. $\blacksquare$
