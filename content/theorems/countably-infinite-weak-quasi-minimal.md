---
name: Weak quasi-minimality on a countably infinite set
kind: general
concerns:
  properties: [countable, finite, toronto]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.countable_iff
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

For a countably infinite space $X$, the following are equivalent.

* $X$ is weakly quasi-minimal, meaning it embeds in every infinite
  subspace.
* $X$ is [Toronto](../properties/toronto.md), meaning it is
  homeomorphic to every infinite subspace.

## Proof

*From weak quasi-minimality to the Toronto property.*
By the [Ginsburg–Sands theorem](ginsburg-sands-toronto.md), $X$ has
a countably infinite Toronto subspace. It follows from
[weak quasi-minimality](weak-quasi-minimal-toronto-subspace.md) that
$X$ is Toronto.

*From the Toronto property to weak quasi-minimality.*
A homeomorphism onto an infinite subspace is an embedding into it. $\blacksquare$
