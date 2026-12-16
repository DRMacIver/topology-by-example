---
name: Biconnected uniform ultrafilter attachments
kind: transfer
operator: ultrafilter-attachment
clauses:
  - [~result.biconnected, arg1.totally-disconnected]
  - [~arg1.totally-disconnected, result.biconnected]
status: lean
lean: TopologyByExample.UniformAttachment.biconnected_iff
lean_proof: "⟨TopologyByExample.UniformAttachment.biconnected_iff.mp, TopologyByExample.UniformAttachment.biconnected_iff.mpr⟩"
---
## Statement

The [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ is [biconnected](../properties/biconnected.md) if and
only if $X$ is [totally disconnected](../properties/totally-disconnected.md).

## Proof

The core has at least two points and every point of $X$ is marked.
Thus the marked set meets every nonempty clopen subset of $X$.
The [criterion for biconnectedness](ultrafilter-attachment-biconnected.md)
gives the equivalence. $\blacksquare$
