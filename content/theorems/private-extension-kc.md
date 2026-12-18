---
name: Private extensions of KC spaces are coherent
kind: transfer
operator: private-extension
clauses:
  - [~arg1.kc-space, result.coherent]
status: lean
lean: TopologyByExample.PrivateExtension.coherent_of_kc
lean_proof: 'fun h ↦ @TopologyByExample.PrivateExtension.coherent_of_kc X _ h'
---
## Statement

If $X$ is [KC](../properties/kc-space.md), the
[private extension](../operators/private-extension.md) $P(X)$ is
[coherent](../properties/coherent.md). In fact the intersection of
any two compact subsets of $P(X)$ is compact.

## Proof

Let $K,L$ be compact and let an ultrafilter contain $K\cap L$.
If it contains a singleton, it converges to that point of $K\cap L$.
Otherwise it has a limit in $K$, necessarily an original point $x$
since every leaf is isolated.

Remove the two leaves above $x$ from $L$. The remainder is compact
because the leaves are open. Its image under projection is compact,
hence closed in $X$. The projected ultrafilter contains this image,
since it came from an ultrafilter avoiding every finite set.
It converges to $x$, so $x$ belongs to the image. Only the original
point $x$ can project to $x$ after these deletions. Thus $x\in L$,
which gives a limit in $K\cap L$. $\blacksquare$
