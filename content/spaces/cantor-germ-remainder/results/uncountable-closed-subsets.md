---
name: 'Every uncountable closed subset contains a separable subspace that is neither normal nor countably paracompact'
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.obstruction
---
## Statement

Every uncountable closed subset of
[the space](../index.md) contains a [separable](../../../properties/separable.md) subspace
which is neither [normal](../../../properties/normal.md)
nor [countably paracompact](../../../properties/countably-paracompact.md).

## Proof

Let $F$ be uncountable and closed. Choose a sequence $s$ in
$F$ whose range is dense in $F$ for the ordinary Cantor topology.
Its ordinary closure is uncountable. Choose a countable ordinal
$\alpha$ above the ranks of all terms of $s$.

In the notation of the [construction](../index.md), every point
$x=a(s,\alpha,t)$ lies in the closure of the range of $s$ in the
finer topology. Indeed the patch $P_x$ contains a term of $s$ in each
set $B_n(x)$ meeting the range, and the range meets $B_n(x)$ for
arbitrarily large $n$.

These $\mathfrak c$ points are discrete as a subspace. Each
patch has its centre as the unique point of highest rank,
by induction since the other points come from patches of
strictly lower rank. Thus the open patch $P_x$ of a point $x$ of rank $\alpha$
contains no other point of rank $\alpha$.

The [separable closure obstruction](../../../theorems/countable-closure-large-discrete-jones.md)
applies inside the closure of the range of $s$, which lies
in $F$. $\blacksquare$
