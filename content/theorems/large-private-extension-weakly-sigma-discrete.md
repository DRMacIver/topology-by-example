---
name: Weak σ-discreteness of large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: weakly-sigma-discrete
status: lean
lean: TopologyByExample.LargePrivateExtension.weaklySigmaDiscrete_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ is [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
if and only if $X$ is.

## Proof

Restricting a discrete cover with closed finite initial unions to
$i(X)$ preserves both conditions.

Conversely, let $(D_n)$ be such a cover of $X$ and write
$F_n=\bigcup_{k\le n}D_k$. Replace $D_n$ by two discrete layers,
$i(D_n)$ followed by all leaves over $D_n$. The union through
the second layer is $\pi^{-1}(F_n)$, closed by continuity. The union
through the first is the previous closed union together with $i(F_n)$,
also closed since $i$ is a closed embedding. $\blacksquare$
