---
name: A closed extension is σ-relatively compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: sigma-relatively-compact
status: lean
lean: TopologyByExample.SatX3.sigmaRelative_closedExtension_iff
---
## Statement

$X^+$ is [σ-relatively compact](../properties/sigma-relatively-compact.md) if and only if $X$ is
σ-relatively compact.

## Proof

A space is σ-relatively compact exactly when it is [Markov Menger](../properties/markov-menger.md), and
the closed extension [is Markov Menger exactly when the space is](closed-extension-markov-menger.md).
$\blacksquare$
