---
name: Pseudonormality in locally relatively compact countably paracompact collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, locally-relatively-compact, countably-paracompact]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudonormal_of_dSpace
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
[countably paracompact](../properties/countably-paracompact.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Every point $x$ has a closed point in $C=\overline{\{x\}}$.
Assign $X$ to the points of $C$ and $X\setminus C$ to the others.
A closed discrete set whose assigned neighbourhoods cover $X$ meets
$C$, and each of its points is closed in $X$.

The [separation argument for the $T_0$ case](t0-collectionwise-hausdorff-locally-relatively-compact-countably-paracompact-implies-pseudonormal.md)
only uses $T_0$ to obtain these closed points. Compact neighbourhood
closures then allow each point of a countable closed set to be separated
from a disjoint closed set, and a locally finite refinement combines
these separations. $\blacksquare$
