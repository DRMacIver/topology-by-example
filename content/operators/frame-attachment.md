---
name: Frame attachment
arity: 1
lean: TopologyByExample.FrameAttachment {arg1}
notation: '\mathcal{F}({arg1})'
phrase: the frame attachment of {arg1}
---
## Definition

Choose the two distinct points $p,q$ used for the
[arcless frame](../spaces/arcless-frame/index.md) in the iterated
radial sine continuum. Choose a subcontinuum $K$ minimal among those
containing $p,q$. Such a choice exists by the
[nested intersection argument](../theorems/frame-attachment-rigidity.md).

In $K^4$ let $B$ consist of the tuples having at least two entries
equal to $p$ and at least one equal to $q$. In the construction of the
[arcless attachment](arcless-attachment.md), replace the pseudo-arc
throughout by $B$. In particular, take $(q,p,p,p)$ as the
basepoint and choose a dense sequence of distinct other points as marks. The same
triangular schedule of attachments gives a tree $T$ of copies of $B$.

The **frame attachment** $\mathcal F(X)$ consists of the core $X$
and the copies of $T$ attached at a repeated dense sequence, with
distinct noncut roots in $T$ and the subspace topology from
$X\times T^{\mathbb N}$ as before. If $X$ has no dense sequence set
$\mathcal F(X)=X$.

## Description

For every nondegenerate Polish $X$ the space $\mathcal F(X)$ is
[rigid](../theorems/frame-attachment-rigidity.md) and has a
[fixed-point-free continuous map](../theorems/frame-attachment-fixed-points.md).
It has a [countable dispersion set](../theorems/frame-attachment-dispersion.md)
exactly when $X$ does.
