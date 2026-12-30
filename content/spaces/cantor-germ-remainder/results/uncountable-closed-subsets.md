---
name: A separable nonnormal subspace in each uncountable closed set
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.obstruction
---
## Statement

Every uncountable closed subset of the
[refinement](../index.md) contains a separable subspace
which is neither [normal](../../../properties/normal.md)
nor [countably paracompact](../../../properties/countably-paracompact.md).

## Proof

Let $F$ be uncountable and closed. Choose a sequence $s$ in
$F$ whose range is dense in $F$ for the ordinary Cantor topology.
Its ordinary closure is uncountable. Choose a countable ordinal
$\alpha$ above the ranks of all terms of $s$.

Every point $a(s,\alpha,t)$ lies in the closure of the range of
$s$ in the finer topology. Indeed the corresponding patch
collects a term of $s$ from each first-difference shell meeting
the range, and those shells occur arbitrarily close to the
reserved point.

These $\mathfrak c$ points are discrete as a subspace. Each
patch has its centre as the unique point of highest rank,
by induction since the other points come from patches of
strictly lower rank. Thus a patch meets the chosen rank level
only at its centre when centred there.

The [separable closure obstruction](../../../theorems/countable-closure-large-discrete-jones.md)
applies inside the closure of the range of $s$, which lies
in $F$. $\blacksquare$
