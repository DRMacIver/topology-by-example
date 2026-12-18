---
name: Separable countable dense homogeneous spaces of countable tightness have open orbits
kind: implication
hypotheses: [separable, countable-dense-homogeneous, countable-tightness]
conclusion: open-orbits
status: lean
lean: TopologyByExample.TightCdhOrbits.openOrbits
---
## Statement

Every [separable](../properties/separable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space of [countable tightness](../properties/countable-tightness.md)
has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Fix a countable dense set $D$. Given any dense set $A$, for each $d\in D$
choose a countable $C_d\subseteq A$ with $d\in\overline{C_d}$. The union
of these sets is countable and dense, since its closure contains $D$.

If the orbit of $x$ had empty interior, its complement would be dense
and would therefore contain a countable dense set $E$. A homeomorphism
carrying $E$ onto $E\cup\{x\}$ would take some point of $E$ to $x$,
contradicting the choice of $E$.

Thus each orbit contains a nonempty open set. Its images under all
homeomorphisms cover the orbit and lie in it, so the orbit is open.
$\blacksquare$
