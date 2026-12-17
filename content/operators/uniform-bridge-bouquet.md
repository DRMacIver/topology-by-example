---
name: Uniform bridge bouquet
arity: 1
lean: TopologyByExample.LiphamBouquet.Tree {arg1}
notation: 'U({arg1})'
phrase: the uniform bridge bouquet over {arg1}
---
## Definition

Fix an apex $a$ in the [uniform bridge tree](../spaces/uniform-bridge-tree/index.md)
$Y$. For each $x\in X$ take a copy of $Y$ and identify its copy of
$a$ with $x$. For every other apex identify all its copies to a single
point. Give the result the final topology for the maps from $X$ and
from the individual trees. Include the shared apexes even if $X$ is empty.

## Description

Projection onto $Y$ forgets the label $x$. Its fibre over $a$ is $X$,
the other apexes have singleton fibres and the remaining fibres are
discrete. This allows the bouquet to [retain biconnectedness](../theorems/uniform-bridge-bouquet-dispersion.md)
for a wide choice of label spaces.
