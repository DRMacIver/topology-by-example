---
name: Bounded prefixes with descents
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrefixDescents.Space
  module: TopologyByExample.Spaces.BoundedPrefixesWithDescents
forms:
  subject: the space of bounded prefixes with descents
---
## Definition

In the [bounded prefix space](../bounded-prefixes/index.md), keep
every branch $x\in\omega_1^{\mathbb N}$ and just those isolated
points $(b,t)$ whose sequence of bounds $b$ has a descent, that
is, $b_{k+1}<b_k$ for some $k\in\mathbb N$. Give the resulting set
the subspace topology.

Thus a basic neighbourhood of a branch $x$ is the trace of
$B(x,n,F)$, where $F$ is a finite set of colours constant on the
cylinder of length $n$ at $x$. It contains all branches agreeing with
$x$ in the first $n$ coordinates. The isolated points $(b,t)$ in it
are those with
$$
x_i\le b_i\quad(i<n),\qquad
b_i\le x_{i+1}\quad(i+1<n),\qquad
t(c)=c(x)\quad(c\in F).
$$

## Description

This [para-Lindelöf](para-lindelof.md) space is
[subparacompact](subparacompact.md) because a descent prevents an
isolated point from lying in any sufficiently long basic neighbourhood.
It [fails metacompactness](metacompact.md) because infinitely many
neighbourhoods separating first coordinates can be forced to share
an isolated point using a single finite prefix of its bounds.

The [clopen base](zero-dimensional.md) and the
[$T_1$ property](t1.md) give
[total separation](../../theorems/zero-dimensional-t0-implies-totally-separated.md)
and hence [Hausdorffness](../../theorems/totally-separated-implies-t2.md).
