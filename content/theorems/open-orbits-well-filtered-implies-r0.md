---
name: Well-filtered spaces with open orbits are R₀
kind: implication
hypotheses: [open-orbits, well-filtered]
conclusion: r0
status: lean
lean: TopologyByExample.OpenOrbitsSpace.r0_of_wellFiltered
---
## Statement

Every [well-filtered](../properties/well-filtered.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) is
[$R_0$](../properties/r0.md).

## Proof

Write $x\le y$ when $x\in\overline{\{y\}}$. Each principal upper set
is saturated and compact, since a cover member containing its least
point covers it. The principal upper sets of the members of a nonempty
chain form a filtered family. Their intersection is nonempty by
well-filteredness applied to the empty open set. A point in this
intersection bounds the chain above.

By Zorn's lemma applied to the upper set of $x$, there is a maximal
point $m$ above $x$. The orbit of $x$ is open, so it contains $m$.
Homeomorphisms preserve maximality, hence $x$ itself is maximal.
Thus $x\le y$ implies $y\le x$, as required. $\blacksquare$
