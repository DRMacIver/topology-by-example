---
name: Decorated bridge bouquet
arity: 1
lean: TopologyByExample.LiphamBouquet.Rich {arg1}
notation: 'U^+({arg1})'
phrase: the decorated bridge bouquet over {arg1}
---
## Definition

Use the [uniform bridge bouquet](uniform-bridge-bouquet.md) construction
with the following modification to its model tree. Write $a_i$ for the
apex to be replaced and choose the row with parent $a_i$ and index $i$.
It is a copy of the punctured fan $Z$ with the point $q$ identified with
$a_i$.

Number the countably many feet of endpoint legs of $Z$ injectively by
natural numbers. On the leg numbered $n$ choose a mark of rational height
strictly between $\max(1/4,1/2-1/(n+1))$ and $1/2$. Mark $q$ as well.
Take a fresh copy of $Z$ and identify each of its marks with the
corresponding point of the chosen row, using the quotient topology.
Now replace $a_i$ by the label space and share all other apexes as in
the uniform bridge bouquet.

## Description

The marks form a closed discrete set. Near any point of height below
$1/2$ only finitely many marks occur. Each nonempty clopen subset of
the punctured fan contains a foot and hence the mark on its leg.
Consequently the additional fan [preserves connectedness](../theorems/decorated-bridge-bouquet-dispersion.md)
and gives the bouquet [second category](../theorems/decorated-bridge-bouquet-category.md)
for nonempty label spaces.
