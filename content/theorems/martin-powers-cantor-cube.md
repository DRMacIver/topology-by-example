---
name: 'Countable dense homogeneity of Cantor cubes under Martin’s axiom'
kind: general
concerns: {properties: [countable-dense-homogeneous, separable]}
status: lean
lean: TopologyByExample.MartinPower.binary_iff
references:
  - source: hernandez-hrusak-van-mill-2014-lambda
    locator: '§5, p. 165, opening paragraph'
    note: 'The authors attribute the positive result for cubes below the pseudointersection number to Steprāns and Zhou.'
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred orders](../axioms/martins-axiom-sigma-centred.md).
Then the Cantor cube $2^I$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
if and only if $|I|\ne\mathfrak c$.

## Proof

*Sufficiency.* If $|I|<\mathfrak c$, apply the
[matching theorem](martin-powers-matching.md) with
$\kappa=\max(\aleph_0,|I|)$. On the two-point space take one
binary test, the identity, and let $H$ be the whole space.
Transposing the points gives transitivity. Singleton
neighbourhoods give the local moves and constancy.
If $|I|>\mathfrak c$, the
[density bound](power-density-infinite-cardinal.md)
precludes a countable dense set, so the condition holds vacuously.

*Necessity.* The discrete two-point space satisfies the hypotheses
of the [continuum power obstruction](continuum-power-not-cdh.md).
$\blacksquare$
