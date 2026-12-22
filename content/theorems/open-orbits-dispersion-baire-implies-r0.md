---
name: Baire spaces with open homeomorphism orbits and countable dispersion are R₀
kind: implication
hypotheses: [open-orbits, has-countable-dispersion-set, baire]
conclusion: r0
status: lean
lean: TopologyByExample.OrbitDispersion.r0
---
## Statement

Every [Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [R₀](../properties/r0.md).

## Proof

Suppose $y\in\overline{\{x\}}$ with $y\ne x$. Then $x$ belongs
to the [countable clopen set of nonclosed points](open-orbits-dispersion-nonclosed-points.md).
Since this set is closed, it contains $y$ as well. Thus $y$ has a
countable neighbourhood and [lies in the interior of its closure](baire-open-orbits-countable-neighbourhood.md).
This open neighbourhood of $y$ must contain $x$, proving
$x\in\overline{\{y\}}$. $\blacksquare$
