---
name: Submaximality of Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: submaximal
status: lean
lean: TopologyByExample.KatetovExtension.submaximal_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ is
[submaximal](../properties/submaximal.md) if and only if $X$ is
submaximal.

## Proof

A dense set in the extension has dense trace on the
[open subspace](katetov-extension-embedding.md) $X$. If $X$ is
submaximal, this trace is open and belongs to every free open
trace. The dense set is therefore open at its added points as
well as its original points. The converse follows from
[heredity](subspace-submaximal.md). $\blacksquare$
