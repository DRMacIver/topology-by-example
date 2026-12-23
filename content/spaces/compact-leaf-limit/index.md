---
name: Rational duplicate with a limit at infinity
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactLeafLimit.Space
  module: TopologyByExample.Spaces.CompactLeafLimit
forms:
  subject: the rational duplicate with a limit at infinity
---
## Definition

Take the [Alexandroff duplicate](../../operators/alexandroff-duplicate.md)
$D$ of $\mathbb Q$. Write $i(q)$ for the inner point over $q$,
$o(q)$ for the isolated outer point and $\pi$ for projection onto
$\mathbb Q$. The inner points form a copy of $\mathbb Q$.

Adjoin a point $p$, keeping $D$ open. At $p$ take as basic open
neighbourhoods
$$
B_K=\{p\}\cup\{o(q):q\notin K\}
$$
for compact $K\subseteq\mathbb Q$. These sets meet $D$ in open sets
and $B_K\cap B_L=B_{K\cup L}$, so they give a neighbourhood basis.
The inner copy is closed since its complement is $B_\varnothing$.

## Description

Every neighbourhood of $p$ has every inner point in its
[closure](t2.md), yet [compact sets are closed](kc-space.md).
The space is [pseudocompact](pseudocompact.md) and
[totally disconnected](totally-disconnected.md), with a closed
copy of the rationals witnessing [failure of scatteredness](scattered.md).
