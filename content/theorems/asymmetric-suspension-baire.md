---
name: "The asymmetric suspension of a nonempty space is Baire iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: baire
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OrdinalSumLeft.baireSpace_iff
---
## Statement

If $X$ is nonempty, then [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [Baire](../properties/baire.md) if and only if
$X$ is Baire.

## Proof

Because $X$ is nonempty and every open set containing an adjoined point contains all of
$X$, $X$ is a dense open subspace of $S_{\mathrm{asym}}(X)$. A sequence of dense open subsets of
$S_{\mathrm{asym}}(X)$ restricts to a sequence of dense open subsets of $X$ whose intersection is dense
in $X$ if and only if the original intersection is dense in $S_{\mathrm{asym}}(X)$, and every dense open
subset of $X$ is itself dense and open in $S_{\mathrm{asym}}(X)$. $\blacksquare$
