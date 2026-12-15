---
name: A space that has a countable homeomorphism group and has open homeomorphism orbits is ω-Lindelöf
kind: implication
hypotheses:
- countable-homeomorphism-group
- open-orbits
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T545
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T545 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a countable homeomorphism group](../properties/countable-homeomorphism-group.md) and [has open homeomorphism orbits](../properties/open-orbits.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [has finitely many homeomorphism orbits](countable-homeo-open-orbits-implies-finitely-many-orbits.md), [is countable](countable-homeo-finitely-many-orbits-implies-countable.md), and [is ω-Rothberger](countable-implies-omega-rothberger.md). It follows that $X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) has a countable homeomorphism group and is not ω-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) has a countable homeomorphism group and has open homeomorphism orbits.
* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is not ω-Lindelöf and has open homeomorphism orbits.
