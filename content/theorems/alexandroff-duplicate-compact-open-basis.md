---
name: Compact open bases and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.AlexandroffDuplicate.prespectralSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[a basis of compact open sets](../properties/compact-open-basis.md) if and
only if $X$ does.

## Proof

If $D(X)$ has such a basis, restrict it to the closed inner copy.
The intersections remain compact since they are closed in the original
basis elements.

Conversely, at an inner point $i(x)$ take a basic neighbourhood $B(U,F)$.
Choose a compact open neighbourhood $K$ of $x$ inside $U$. Then $B(K,F)$
is open and [compact](alexandroff-duplicate-compact.md), and lies inside
$B(U,F)$. At outer points take singletons. $\blacksquare$
