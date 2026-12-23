---
name: Weakly first countable
role: secondary
cross_ids:
  pi-base: P000228
lean: TopologyByExample.RadialMore.Weak X
lean_invariant: TopologyByExample.RadialMore.weak_iff
forms:
  adjective: weakly first countable
  predicate: is weakly first countable
  negation: is not weakly first countable
  plural: are weakly first countable
  plural_negation: are not weakly first countable
---
## Definition

A space is **weakly first countable** if at each point $x$ one can
choose a decreasing sequence of sets $V_n(x)$ containing $x$ so that
$U$ is open exactly when each $x\in U$ has some $n$ with
$V_n(x)\subseteq U$. The sets $V_n(x)$ need not be neighbourhoods of $x$.

## Motivation

A weak base assigns to each point a family of sets that determines which sets are open, although the sets in the family need not be neighbourhoods. Weak first countability asks for countable families of this kind. It holds in every [first countable](../theorems/first-countable-implies-weakly-first-countable.md) and every [symmetrizable](../theorems/symmetrizable-implies-weakly-first-countable.md) space, and it implies being [sequential](../theorems/weakly-first-countable-implies-sequential.md). The [Arens space](../spaces/arens-space/index.md) is weakly first countable but not first countable, and the [sequential fan](../spaces/sequential-fan/index.md) is sequential but not weakly first countable.
