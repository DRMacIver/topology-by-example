---
value: true
status: lean
lean: instance
---
## Proof

Fix a subspace $A$. Suppose an ultrafilter on $A$ has a finite limit
under every continuous real-valued function. It must contain a member
of every countable clopen cover of $A$. Otherwise the least index of a
cover member containing a point would define a locally constant real
function tending to infinity along the ultrafilter. Each fibre is clopen by finite subtraction,
and finite unions of omitted members are omitted.

If it converges to no point, choose for each point of $A$ a
[clopen basic neighbourhood](results/clopen.md) in the subspace outside
the ultrafilter. At each level $a$, take these neighbourhoods for all
points at or below $a$, together with the traces of the
[clopen cones](results/cones.md) rooted at level $a$. This is a countable
cover, so one of these cone traces must belong to the ultrafilter.
The chosen cones meet pairwise, making their roots a branch through all
levels of the [Souslin tree](../../axioms/binary-souslin-tree.md).
This is impossible.

Thus every such ultrafilter converges. In the
[evaluation embedding](../../theorems/realcompact-evaluation-criterion.md)
of $A$ into a product of real lines, each point of the closure of the
image is the limit of an ultrafilter from $A$. Indeed, for a closure
point $z$ the inverse images of its neighbourhoods have the finite
intersection property. Extend them to an
[ultrafilter](../../glossary/filter-and-ultrafilter.md). Its coordinate
limits are finite, so it converges to a point $p$ of $A$. Continuity and
uniqueness of limits in the product give $z=e(p)$. The characteristic
functions of clopen basic sets are among the coordinates. They separate
points and recover every basic open set, so the evaluation map is an
embedding. Hence $A$ is realcompact. $\blacksquare$
