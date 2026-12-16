---
name: Fan bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FanBridgeTree
  module: TopologyByExample.Spaces.FanBridgeTreeLabels
forms:
  subject: the fan bridge tree
---
## Definition

Use the notation of the [sequential bridge tree](../sequential-bridge-tree/index.md).
In the binary cube $P=2^{\mathcal P(I)}$, where $I=\omega_1\times\mathbb N$,
write $o$ for the point coding the fixed uniform ultrafilter $\mathcal F$,
$e_i$ for the point coding membership of $i$, and $B$ for the set of points
taking equal values on some pair of complementary coordinates. Let
$Y=B\cup\{o\}\cup\{e_i:i\in I\}$. A *test* $s$ consists of a sequence
$x_n\in B$ together with a limit $x_\infty\in Y$ in the product topology.

Let $Z$ be the [punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md)
in its coordinates $(c,y)$, with metric
$d((c,y),(c',y'))=\max\{|c-c'|,|y-y'|\}$. On one leg over an endpoint
of a deleted Cantor interval mark the foot $p$ and the point $q$ at
height $1/4$.

Start with distinct apexes $a_i$ for $i\in I$. At each vertex $w$ just
introduced add one new vertex $r_w(x)$ for each $x\in B$. Set $r_w(o)=w$
and $r_w(e_i)=a_i$. Also, for each test $s$ and each
$j\in\mathbb N\cup\{\infty\}$ attach a copy of $Z$ by identifying $q$
with $r_w(x_j)$. The other points of that copy are new vertices.
Repeat at all finite stages. The new vertices of both kinds introduced
at $w$ have parent $w$. Write $h_{w,s,j}$ for the map from $Z$ into
the resulting set $X$ given by this attachment.

Use as a base all sets $U\subseteq X$ satisfying the following conditions.

- Each $h_{w,s,j}^{-1}(U)\setminus\{q\}$ is open in $Z\setminus\{q\}$.
- If $h_{w,s,\infty}(p)\in U$, there exists $\varepsilon>0$ such that for
  all sufficiently large $n$, $h_{w,s,n}(t)\in U$ whenever $t\ne q$ and
  $d(t,p)<\varepsilon$.
- There exists $\delta>0$ such that for all $w,s,j$ with $r_w(x_j)\in U$,
  $h_{w,s,j}(t)\in U$ whenever $d(t,q)<\delta$.

The whole set satisfies these conditions and finite intersections preserve
them by taking minima of the positive radii.

Call the union of the new points of all the fans belonging to a single
pair $(w,s)$ a *block*. Its *rows* are the copies of $Z\setminus\{q\}$
indexed by $j$. A row is attached at $r_w(x_j)$. This attachment point
need not be the parent of its new vertices.

## Description

The fan bridge tree is [biconnected](biconnected.md) and has
[no countable dispersion set](has-countable-dispersion-set.md).
Giving each test its own block allows a
[σ-locally finite base](sigma-locally-finite-base.md).
Together with [regularity](regular.md) and the [T₁ property](t1.md),
this gives [metrizability](../../theorems/regular-t0-sigma-locally-finite-base-implies-metrizable.md).
