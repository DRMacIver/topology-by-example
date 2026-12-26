---
name: Ultrafilter tracks with sign separation
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SignLimitTracks.Space
  module: TopologyByExample.Spaces.SignLimitTracks
forms:
  subject: the space of ultrafilter tracks with sign separation
---
## Definition

Choose a [free ultrafilter](../../glossary/filter-and-ultrafilter.md)
$D$ on a set $J$ with $|J|\le\aleph_1$, a set $X$ with
$|X|\le 2^{\aleph_1}$ and a
[limit operation with sign separation](../../theorems/sign-limits.md)
$L:X^J\to X$. A function $f$ on $X$ preserves these limits if for
every $a:J\to X$ the family $(f(a(i)))_{i\in J}$ tends along $D$
to $f(L(a))$. We require three properties.

* Every function to the discrete two-point space preserving limits is constant.
* Some real function preserving limits is nonconstant.
* Every real function $f$ preserving limits admits a real function $g$
  preserving limits with $g=1$ on $\{f>0\}$ and $g=-1$ on $\{f<0\}$.

Put $B=J\cup\{p\}$, with each $i\in J$ isolated and the sets
$\{p\}\cup A$ for $A\in D$ forming a neighbourhood base at $p$.
For each $a:J\to X$, extend $a$ to a *track* $t_a:B\to X$ by
$t_a(p)=L(a)$.

Take a root $r_x$ for each $x\in X$, a vertex $v_{a,b}$ for each
$a\in X^J$ and $b\in B$, and a link $\ell_{a,b}$ for each vertex.
The endpoints of $\ell_{a,b}$ are $v_{a,b}$ and $r_{t_a(b)}$.
A set $U$ is open if both conditions hold.

* For every $a$, the set $\{b:v_{a,b}\in U\}$ is open in $B$.
* A link belongs to $U$ whenever either endpoint belongs to $U$.

The empty set and the full space satisfy both conditions, which are
preserved by arbitrary unions and finite intersections.

## Description

A [continuous map into a $T_1$ space](results/functions.md) amounts
to a function on the labels $X$ preserving the prescribed limits.
Thus the space is [connected](connected.md) and admits a
[nonconstant continuous real function](strongly-connected.md).
Disjoint cozero sets lie in
[disjoint zero sets](zero-set-f-space.md), yet the endpoints of
a single link can [prevent normality](normal.md).
The space has [exactly $2^{\aleph_1}$ points](results/cardinality.md).
