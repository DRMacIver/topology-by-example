---
name: Uncountable subsets of a Hausdorff P-space contain uncountable discrete subsets
kind: general
concerns: {properties: [t2, p-space, countable-spread]}
status: lean
lean: TopologyByExample.ColourGraph.uncountable_discrete
---
## Statement

Every uncountable subset of a Hausdorff P-space contains an
uncountable discrete subset.

## Proof

Otherwise the subspace on that subset would have countable spread,
hence satisfy the countable chain condition. A Hausdorff P-space
with the countable chain condition is discrete. Indeed for each
point $x$, take a maximal disjoint family of open sets whose
closures miss $x$. Their union is dense outside $x$, since
Hausdorffness separates every other point from $x$ by disjoint
open sets. The family is countable. Its closed sets of the form
$\overline U$ have closed union by the P-space property, so their
union contains every point except $x$. Thus $x$ is isolated.
This contradicts countable spread of an uncountable subspace. $\blacksquare$
