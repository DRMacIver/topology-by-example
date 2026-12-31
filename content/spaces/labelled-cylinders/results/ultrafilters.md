---
name: Nonconvergent ultrafilters meet the base only finitely
order: 13
status: lean
lean: TopologyByExample.LabelledCylinders.basis_finite
---
## Statement

An [ultrafilter](../../../glossary/filter-and-ultrafilter.md) on $X$
which does not converge contains only finitely many members of the
base in the [definition](../index.md).

## Proof

As in the [proof of Čech completeness](../cech-complete.md), the
ultrafilter must miss all enlarged cylinders of some fixed length $k$
and every greater length. Of each smaller length it contains at most
one, since distinct cylinders of equal length have disjoint enlargements.
It also contains only finitely many enlarged cells.

If $\widehat{V_{r,j}}$ belongs to the ultrafilter, so must some
$\widehat{C_{r,i}}$ with $i\ge j$. Otherwise the decomposition of a
tail into its first cell and the next tail would put every later
enlarged tail of $r$ in the ultrafilter, forcing convergence to $p_r$.
Each of the finitely many enlarged cells therefore accounts for at
most finitely many cutoffs $j$, proving the assertion. $\blacksquare$
