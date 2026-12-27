---
name: Nowhere dense families are exactly the Ramsey-null families
status: lean
lean: TopologyByExample.Ellentuck.isNowhereDense_iff_ramseyNull
order: 2
references:
  - {source: ellentuck-1974-analytic-ramsey, locator: 'pp. 163–165'}
---
## Statement

A family of infinite subsets of $\mathbb N$ is nowhere dense in the
Ellentuck topology if and only if it is Ramsey null.

With the [interval notation](open-completely-ramsey.md), a family is
*Ramsey null* if for every finite $s$ and infinite $A$ there is an
infinite $B\subseteq A$ such that $I(s,B)$ misses the family.

## Proof

*From nowhere density to Ramsey nullity.* The complement of the closure
is dense open, hence [completely Ramsey](open-completely-ramsey.md).
Thin $A$ while keeping $s$ so that the resulting interval lies in this
complement or misses it. The interval is nonempty and open, so density
rules out the latter possibility.

*From Ramsey nullity to nowhere density.* Every nonempty basic open set
$[s,A]$ equals $I(s,A)$, since then $s\subseteq A$. It contains a
nonempty open interval missing the family. That interval misses its
closure too. $\blacksquare$
