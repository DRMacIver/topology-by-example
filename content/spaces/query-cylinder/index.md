---
name: Cylinder space of finite extension tests
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.QueryCylinder.Point
  module: TopologyByExample.Spaces.QueryCylinderWords
forms:
  subject: the cylinder space of finite extension tests
---
## Definition

A point of $X$ is a pair $(w,i)$ consisting of a finite binary word $w$
of length $n$ and an index $0\le i\le n$. Write $e$ for the unique point
at depth $0$. Fix an enumeration $(a_i,b_i,c_i)$ of all triples of
rational numbers. The *height* of $x=(w,i)$ is $h(x)=b_i$.

Let $P=2^{\mathbb N}$ be Cantor space. Write $p|n$ for the prefix of
length $n$ of a path $p\in P$ and $[w]$ for the cylinder of paths
beginning with $w$. Each $x=(w,i)$ will have a nonempty closed
*support* $S_x\subseteq [w]$. The basic open sets are
$$
 B(U,r,F)=\{x:S_x\subseteq U,\,h(x)<r\}\setminus F,
$$
where $U\subseteq P$ is clopen, $r\in\mathbb Q$ and $F\subseteq X$ is
finite. These sets cover $X$. Intersections use the intersection of the
clopen sets, the smaller bound and the union of the exclusions.

*Tests.* Assign distinct even natural numbers $j(w,F,t)$ to all triples
of a finite binary word $w$, a finite subset $F$ of $X$ and a rational
$t$. A path $p$ gives answers to these tests by its bits at the assigned
positions. Starting with $F_0(p)=\varnothing$, set
$$
 T_n(p,t)=p\bigl(j(p|n,F_n(p),t)\bigr).
$$
At stage $n$ make the words $(p|n,i)$ with $i\le n$, $a_i<b_i$ and
$T_n(p,a_i)=0$ *permanent*. Adjoin all these words to $F_n(p)$ to form
$F_{n+1}(p)$.

*Supports.* Set $S_e=P$. For $x=(w,i)$ of positive depth $n$, a path
$p\in[w]$ belongs to $S_x$ if at least one of the following holds.

- $p(2n+1)=1$.
- The word $x$ is permanent on $p$.
- $b_i<c_i$ and $T_m(p,c_i)=1$ for every $m\ge n$.

The first condition ensures nonemptiness because bit $2n+1$ lies beyond
$w$. The states $F_n$ and tests $T_n(\cdot,t)$ are locally constant by
induction. Indeed, after fixing the prefix and the current state, each
test reads one fixed bit, and only finitely many tests are needed to
form the next state. Thus the last condition is an intersection of
closed sets and each support is closed.

## Description

The space is [countable](countable.md), [second countable](second-countable.md),
[$T_1$](t1.md) and [core-compact](core-compact.md). The space has
[a point without a compact neighbourhood](weakly-locally-compact.md).
The tests allow a single path to describe all finite extensions
relevant to a proposed compact neighbourhood in the
[finite lower hyperspace](../finite-lower-query-cylinder/index.md).
There, [coherence](../../theorems/finite-lower-coherent.md) holds
and [compact neighbourhoods still fail](../finite-lower-query-cylinder/weakly-locally-compact.md).
