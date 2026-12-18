---
name: Uniform ultrafilter attachments are hyperconnected
kind: transfer
operator: ultrafilter-attachment
clauses: [[result.hyperconnected]]
status: lean
lean: TopologyByExample.UniformAttachment.hyperconnected
---
## Statement

Every [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [hyperconnected](../properties/hyperconnected.md).

## Proof

Any two nonempty open sets have large traces on the core. Their
intersection therefore has large trace and is nonempty. $\blacksquare$
