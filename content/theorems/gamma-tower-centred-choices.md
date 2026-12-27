---
name: 'Two choices under Martin’s axiom for $\sigma$-centred orders'
kind: general
concerns:
  properties: [completely-normal]
axioms: [martins-axiom-sigma-centred, ~ch, sigma-centred-nsv-tower]
status: lean
lean: TopologyByExample.GammaTowers.sigma_choices
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred orders](../axioms/martins-axiom-sigma-centred.md),
the failure of [CH](../axioms/ch.md) and
[the $\sigma$-centred NSV tower principle](../axioms/sigma-centred-nsv-tower.md).
There are towers of least length for which the
[initial space](../spaces/franklin-rajagopalan-initial/index.md)
is completely normal and others for which it is not.

## Proof

Here [$\mathfrak p=\mathfrak c$](martins-axiom-sigma-centred-implies-p-eq-c.md)
and $\mathfrak c>\aleph_1$, so
[$\mathfrak t>\aleph_1$](pseudo-intersection-and-tower-at-aleph-one.md).
Apply the [same two constructions](gamma-tower-nsv-choices.md)
using the [completely normal $\sigma$-centred NSV compactification](../spaces/nsv-gamma-n-compact-sigma-centred/completely-normal.md)
for the first. All chains are again
[realisable](../families/gamma-towers/results/realisable.md). $\blacksquare$
