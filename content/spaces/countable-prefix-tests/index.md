---
name: Countable tests at binary prefixes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrefixTests.Space
  module: TopologyByExample.Spaces.CountablePrefixTests
forms:
  subject: the space of countable tests at binary prefixes
---
## Definition

Write $C=\{0,1\}^{\mathbb N}$ and let $x|n$ denote the first
$n$ bits of $x\in C$. Take one point $d_x$ for each $x\in C$,
called a foot. Add an isolated point $t(n,s)$, called a test,
for each $n\in\mathbb N$ and each sequence $s:\mathbb N\to C$.

A neighbourhood base at $d_x$ consists of the sets
$$
U(x,k)=\{d_x\}\cup
\{t(n,s):n\geq k,\ x\in\operatorname{ran}(s),\
                  x|n=s(0)|n\}
\qquad(k\in\mathbb N).
$$
These sets are nested as $k$ increases, and all their points
other than $d_x$ are isolated.

## Description

The tests of each length form a
[closed discrete subspace](sigma-closed-discrete.md).
Since a test uses only countably many feet, the space has a
[point-countable base](point-countable-base.md). Yet for any
assignment of neighbourhoods to the feet, one test belongs to
infinitely many assigned neighbourhoods. This prevents
[metacompactness](metacompact.md).
