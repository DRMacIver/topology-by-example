---
name: A space that is pseudocompact and has open homeomorphism orbits has finitely many homeomorphism orbits
kind: implication
hypotheses:
- pseudocompact
- open-orbits
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.s12_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s12_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is pseudocompact](../properties/pseudocompact.md) and [has open homeomorphism orbits](../properties/open-orbits.md), then $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

If there were infinitely many orbits, choose pairwise distinct orbits
$O_0,O_1,\dots$. Define $f : X\to\mathbb R$ to have value $n$ on $O_n$
and $0$ on all remaining orbits. The inverse image of every open set
is a union of open orbits, so $f$ is continuous. Since every $O_n$
is nonempty, $f$ is unbounded, contradicting pseudocompactness. $\blacksquare$

## Examples

* [The Boolean incidence sum](../spaces/boolean-incidence-sum/index.md) does not have finitely many homeomorphism orbits and has open homeomorphism orbits.
* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have finitely many homeomorphism orbits and is pseudocompact.
* [The circle](../spaces/circle/index.md) has open homeomorphism orbits and is pseudocompact.
