---
name: Compact generation in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: k2-space
status: lean
lean: TopologyByExample.PrivateExtension.k2_iff
---
## Statement

The [private extension](../operators/private-extension.md) is compactly
generated if and only if $X$ is compactly generated.

## Proof

Say a set passes the test if its preimage under each continuous map from
a compact Hausdorff space is open. Passing the test is preserved by
continuous preimages, by composition.

Suppose $X$ is compactly generated and $A$ passes the test in the
extension. Then $A\cap X$ is open in $X$. For each point $x\in A\cap X$
and each of its leaves $y$, the trace of $A$ on $\{x,y\}$ also passes
the test. This finite subspace is first countable, hence sequential and
[compactly generated](sequential-implies-k2-space.md). The trace is
therefore open, so it contains $y$. This proves that $A$ is open.

Conversely, if the extension is compactly generated and $B$ passes the
test in $X$, then $\pi^{-1}(B)$ passes it in the extension. Hence
$\pi^{-1}(B)$ is open, so its trace $B$ is open in $X$. $\blacksquare$
