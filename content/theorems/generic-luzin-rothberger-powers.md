---
name: Rothberger finite powers of the generic Luzin set
kind: general
status: lean
lean: TopologyByExample.GenericLuzinSpace.rothberger_finite_power
axioms:
- ch
references:
- source: just-miller-scheepers-szeptycki-1995
  locator: Theorem 2.12 in the preprint
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every finite power of the [generic Luzin set](../spaces/generic-luzin-set/index.md) is [Rothberger](selection-principles.md).

## Proof

The constructed set $H$ satisfies $S_1(\Omega,\Omega)$ for arbitrary open $\omega$-covers.
To obtain this from its [diagonal selection property](../spaces/generic-luzin-set/results/selection.md), first replace each open $\omega$-cover by a countable $\omega$-subcover.
For every $k$, its sets $U^k$ cover $H^k$; second countability gives a countable subcover.
Combining these choices over all $k$ gives the required countable family covering every finite subset of $H$ in one member.
Write each member as the intersection of $H$ with an ambient real open set.
The diagonal selection property chooses one ambient set from each enumeration, still covering every finite subset of $H$ in one chosen member.
Intersecting back with $H$ gives $S_1(\Omega,\Omega)$.
Its [finite-power theorem](omega-selection-finite-powers.md) now makes every $H^n$ Rothberger. $\blacksquare$
