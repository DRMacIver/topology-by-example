---
name: Rational tree
construction: base
lean:
  type: TopologyByExample.RationalTree
  module: TopologyByExample.Spaces.RationalTree
forms:
  subject: the rational tree
---
## Definition

A point $(k,f)$ consists of an integer $k$ and a finitely supported
function $f:\mathbb Z\to\mathbb Q$. For each open neighbourhood $U$
of $f(k)$ in the rationals take the basic neighbourhood
$$
\{(l,g):l\ge k,\quad g(i)=f(i)\text{ for }i<k,\quad g(k)\in U\}.
$$
At any higher level in this set the label at $k$ is already fixed, so
these neighbourhoods are open. Labels above the current level have no
effect on the neighbourhoods of a point.

## Description

This [countable](countable.md) space is [homogeneous](homogeneous.md)
and [contractible](contractible.md). It fails to be
[locally connected](locally-connected.md), even though it is
[second countable](second-countable.md) and
[ultraconnected](ultraconnected.md).
