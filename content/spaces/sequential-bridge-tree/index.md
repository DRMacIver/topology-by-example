---
name: Sequential bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequentialBridgeTree
  module: TopologyByExample.Spaces.SequentialBridgeTreeLabels
forms:
  subject: the sequential bridge tree
---
## Definition

Let $I=\omega_1\times\mathbb N$, where $\omega_1$ is the first uncountable
ordinal. Fix an [ultrafilter](../uniform-bridge-tree/index.md) $\mathcal F$
on $I$ containing every cocountable set and every tail
$\omega_1\times[n,\infty)$. Call a set of indices *large* if it belongs to
$\mathcal F$.

Let $P=2^{\mathcal P(I)}$ with the product topology, where $2=\{0,1\}$ is
discrete. Define points $p,e_i\in P$ by
$$p(A)=1\iff A\in\mathcal F,\qquad e_i(A)=1\iff i\in A.$$
The points $e_i$ are distinct from each other and from $p$, as seen at
the singleton coordinates. Each takes opposite values on complementary
sets, as does $p$. Put
$$B=\{x\in P:x(A)=x(I\setminus A)\text{ for some }A\subseteq I\}.$$

Start with distinct vertices $a_i$ for $i\in I$, called *apexes*.
At each vertex $w$ just introduced, attach a copy of
$Y=B\cup\{p\}\cup\{e_i:i\in I\}$, identifying $p$ with $w$ and every
$e_i$ with $a_i$. The points indexed by $B$ are all new vertices, the
*children* of $w$. Continue through all finite stages. Write $r_w$ for
the resulting map from $Y$ into the set $X$ of all vertices.

A subset $U$ of $X$ is open if for every $w$ and every sequence
$x_n\in B$ converging in $P$ to $x\in Y$ with $r_w(x)\in U$, eventually
$r_w(x_n)\in U$. These conditions hold for $\varnothing$ and $X$ and
are preserved under unions and finite intersections.

## Description

This [sequential](sequential.md) space is [biconnected](biconnected.md)
and has [no countable dispersion set](has-countable-dispersion-set.md).
In particular it has
[countable tightness](../../theorems/sequential-implies-countable-tightness.md).
