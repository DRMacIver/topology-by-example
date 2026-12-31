---
name: 'There are exactly continuum many nonconstant continuous self-maps'
order: 9
status: lean
lean: TopologyByExample.SequenceApex.endomorphisms
---
## Statement

There are exactly $\mathfrak c$ nonconstant continuous maps $X\to X$.

## Proof

Fix an omitted label $q\in D$. Partition the graph by the first
coordinate at which a label differs from $q$. Each part is clopen
in the punctured space and is nonempty by
[density of the graph](large-projections.md).
Every union of parts is clopen there. Keep the first part and
any selection of the rest, collapsing the remaining points to $p$.
This yields $\mathfrak c$ different nonconstant
[continuous retractions](maps.md).

For the upper bound $X$ is [Hausdorff](../t2.md) and the graph
has at most one point at each of $\mathfrak c$ labels.
A continuous map is determined by its values on a
[countable dense set](../separable.md), giving at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ possibilities. $\blacksquare$
