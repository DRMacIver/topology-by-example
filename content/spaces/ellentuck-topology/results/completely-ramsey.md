---
name: Ellentuck’s theorem
status: lean
lean: TopologyByExample.Ellentuck.baireMeasurableSet_iff_completelyRamsey
order: 5
references:
  - {source: ellentuck-1974-analytic-ramsey, locator: 'Theorem 9'}
---
## Statement

A family of infinite subsets of $\mathbb N$ has the
[Baire property](../../../theorems/baire-property-hull.md) in the
Ellentuck topology if and only if it is
[completely Ramsey](open-completely-ramsey.md).

## Proof

*From the Baire property to complete Ramseyness.* Let $\mathcal F$
differ from an open family $U$ by a meagre set. Given a stem $s$ and
an infinite reservoir $A$, first thin $A$ so that the interval misses
the symmetric difference, which is [Ramsey null](meagre-ramsey-null.md).
Since [open families are completely Ramsey](open-completely-ramsey.md),
a further thinning with the same stem gives an interval contained in
$U$ or disjoint from it. On this interval $\mathcal F$ agrees with $U$.

*From complete Ramseyness to the Baire property.* For each $s,A$ take an
infinite $B\subseteq A$ with $I(s,B)$ inside $\mathcal F$ or disjoint
from it. In the first case the interval is open and so lies in the
interior of $\mathcal F$. In either case it misses
$\mathcal F\setminus\operatorname{int}\mathcal F$. This difference is
Ramsey null and hence [meagre](meagre-ramsey-null.md). $\blacksquare$
