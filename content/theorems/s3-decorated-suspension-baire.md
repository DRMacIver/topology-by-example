---
name: "The $S_3$-decorated suspension of a nonempty space is Baire iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: baire
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OrdinalSumLeft.baireSpace_iff
---
## Statement

If $X$ is nonempty, then [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [Baire](../properties/baire.md) if and only if
$X$ is Baire.

## Proof

Because $X$ is nonempty and every open set containing an adjoined point contains all of
$X$, $X$ is a dense open subspace of $S_{S_3}(X)$. A sequence of dense open subsets of
$S_{S_3}(X)$ restricts to a sequence of dense open subsets of $X$ whose intersection is dense
in $X$ if and only if the original intersection is dense in $S_{S_3}(X)$, and every dense open
subset of $X$ is itself dense and open in $S_{S_3}(X)$. $\blacksquare$
