---
name: Cardinality
status: lean
lean: TopologyByExample.FiniteSupportOrdinalPower.cardinality
order: 10
---
## Statement

The space has cardinality $\aleph_1$.

## Proof

Every point can be encoded by a finite list of ordinals in $[0,\omega_1]$,
since it is obtained from such a list by appending zeros. This interval has
cardinality $\aleph_1$, and its set of finite lists also has cardinality
$\aleph_1$. For the reverse bound, every ordinal in the interval gives a
different sequence when used as the first coordinate with zeros elsewhere.
$\blacksquare$
