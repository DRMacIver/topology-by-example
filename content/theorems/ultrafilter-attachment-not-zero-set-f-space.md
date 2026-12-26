---
name: Marks obstructing separation by zero sets
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.not_zeroSetFSpace
concerns:
  operators: [ultrafilter-attachment]
  properties: [zero-set-f-space]
---
## Statement

Let $K\subseteq X$ and suppose two disjoint
[cozero sets](../glossary/zero-and-cozero-sets.md) $U,V$ in $X$ both
miss $K$ and each has closure meeting $K$. For any ultrafilter
$\mathcal F$ on $A$ the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is not an
[F-space in the zero-set sense](../properties/zero-set-f-space.md).

## Proof

Both sets [remain cozero](ultrafilter-attachment-cozero-extension.md).
Any zero set containing $U$ has closed trace on $X$, so it contains
a point of $K$. The same holds for any zero set containing $V$. Both
zero sets therefore contain the nonempty core $A$, since
[continuous real functions are constant on $A\cup K$](ultrafilter-attachment-real-values.md).
Thus no such zero sets are disjoint. $\blacksquare$
