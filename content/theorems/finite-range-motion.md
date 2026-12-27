---
name: How many evaluations can move in a deformation
kind: general
concerns:
  properties: [connected, second-countable, contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.countable_moved
---
## Statement

For the [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ let $H:P\times X_A\to X_A$ be continuous, where $P$ is
connected and second countable. If $H(p,-)$ is the identity for
some $p\in P$, then
$$
\{a\in A:\exists q\in P,\ H(q,e_a)\ne e_a\}
$$
is countable.

## Proof

Each such $a$ gives a [principal value lost](finite-range-departures.md)
at its own evaluation. $\blacksquare$
