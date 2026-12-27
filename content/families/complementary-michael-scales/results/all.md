---
name: 'Testing Hurewicz with all free ultrafilters'
order: 15
status: lean
lean: TopologyByExample.MichaelScale.all_iff
axioms: [dominating-number-aleph-one]
---
## Statement

Assume $\mathfrak d=\aleph_1$. A space is Hurewicz if and only if
it is [$U$-Menger](selection.md) for every free ultrafilter $U$.

## Proof

*From Hurewicz to ultrafilter selections.* Eventual coverage implies coverage on a member of each free
ultrafilter.

*From ultrafilter selections to Hurewicz.* The [upper bound test](sublevels.md)
gives Lindelöfness. Given countable subcovers as in that test,
write $f(x)(n)$ for the first index covering $x$ in the $n$th cover.
Replace this by $n+\max_{k\leq n}f(x)(k)$. The resulting functions
are strictly increasing, and their coordinate sublevels are still
open. The upper bound test bounds them modulo every free ultrafilter.
By [ultrafilter detection](capture.md) they therefore have a common
eventual bound. Select the finite initial segments it specifies. $\blacksquare$
