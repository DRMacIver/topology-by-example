---
name: Cozero complements descend from codense refinements
kind: general
concerns: {properties: [cozero-complemented]}
status: lean
lean: TopologyByExample.LocalRefinement.cozeroComplemented_of_codense
---
## Statement

Let $\mathcal I$ be a [codense ideal](../glossary/maximal-codense-ideal.md)
on a space $X$. If the topology with basis all $U\setminus E$ for
$U$ open in $X$ and $E\in\mathcal I$ is
[cozero complemented](../properties/cozero-complemented.md),
then so is $X$.

## Proof

Every cozero set of $X$ is a cozero set in the finer topology.
Choose a disjoint cozero set there so that the union is dense.
The real function defining this second set is
[continuous in the original topology](codense-refinement-regular-targets.md),
since the real line is regular. The union is still dense in the
coarser topology, as required. $\blacksquare$
