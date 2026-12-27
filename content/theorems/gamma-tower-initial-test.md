---
name: 'A complete normality test for the initial Franklin–Rajagopalan space'
kind: general
concerns:
  properties: [completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.canonical_test
---
## Statement

The [initial Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md)
is completely normal if and only if its
[shifted complements](gamma-tower-initial.md) give a separator
for each pair of families of basic ordinal intervals with
disjoint unions.

## Proof

*Sufficiency.* The [separator condition](../families/gamma-towers/results/separation.md)
gives complete normality of the chain space. Transfer it by the
[homeomorphism](gamma-tower-initial.md).

*Necessity.* The same homeomorphism carries complete normality
to the chain space. Apply the converse of the separator criterion. $\blacksquare$
