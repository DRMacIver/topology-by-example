---
name: Cozero complements in paracompact locally Hausdorff spaces
kind: implication
hypotheses: [paracompact, locally-hausdorff, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.cozeroComplemented_of_ccc
---
## Statement

A [paracompact](../properties/paracompact.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space satisfying
the [countable chain condition](../properties/countable-chain-condition.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $A$ be a cozero set. Choose a maximal pairwise disjoint family of
nonempty cozero sets disjoint from $A$. Each is open, so the family is
countable. Its union $B$ is again a cozero set, as one sees by taking a
uniformly convergent sum of nonnegative defining functions bounded by
$2^{-n}$.

If $A\cup B$ missed a nonempty open set, the
[construction of a continuous bump function](paracompact-locally-hausdorff-pseudocompact-implies-compact.md)
in that set would give another nonempty cozero set disjoint from $A$
and from every member of the family. Maximality thus gives density of
$A\cup B$. $\blacksquare$
