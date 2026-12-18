---
name: "The asymmetric suspension of a nonempty space is hyperconnected iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: hyperconnected
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OrdinalSumLeft.preirreducibleSpace_iff
---
## Statement

If $X$ is nonempty, then [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is
[hyperconnected](../properties/hyperconnected.md) if and only if $X$ is hyperconnected.

## Proof

*If $X$ is hyperconnected.* Since $X$ is nonempty and every open set containing an
adjoined point contains $X$, any two nonempty open sets of $S_{\mathrm{asym}}(X)$ have nonempty open
traces on $X$, which intersect.

*If $S_{\mathrm{asym}}(X)$ is hyperconnected.* This holds
[without the nonemptiness hypothesis](asymmetric-suspension-hyperconnected-reflection.md). $\blacksquare$
