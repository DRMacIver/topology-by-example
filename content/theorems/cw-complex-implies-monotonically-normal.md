---
name: CW-complexes are monotonically normal
kind: implication
hypotheses: [cw-complex]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.CWMonotoneNormal.monotoneNormal
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

Let $X$ be a CW-complex. It is Hausdorff, hence $T_1$. We construct
open neighbourhoods $\mu(x,U)$ for $x\in U$ with $U$ open, using
the metrics on the closed unit balls of the characteristic maps.

For a characteristic map $\Phi:D^n\to X$ use the following condition
on a coordinate $v\in D^n$ and a radius $d\ge 0$.
$$
P_U(v,d)\quad\Longleftrightarrow\quad
\text{for some }r>d,\ \Phi(B(v,r)\cap D^n)\subseteq U.
$$
This is open in $(v,d)$ by the triangle inequality. It implies that
every coordinate at distance at most $d$ from $v$ maps into $U$.
At $d=0$ it is equivalent to $\Phi(v)\in U$.

Let $e$ be the unique open cell containing $x$, let $p$ be its
coordinate there, and put $m=\dim e$. We specify $\mu(x,U)$ on
successive open cells, writing $\delta(v)=1-\lVert v\rVert$.

* In dimensions at most $m$, include points only in $e$. Include
  $\Phi(v)$ there when $d=\lVert v-p\rVert$ satisfies
  $d<\delta(v)$ and $P_U(v,d)$.
* In an open cell of dimension greater than $m$, include $\Phi(v)$
  when $v\ne0$, $P_U(v,\delta(v))$ holds and the point
  $\Phi(v/\lVert v\rVert)$ is already included. The last point
  belongs to a lower-dimensional cell.

These rules include $x$ and give a subset of $U$. To see openness,
consider the inverse images on the closed unit balls. In dimensions
at most $m$ the rule gives open sets missing the boundary. Inductively
suppose the selected set is relatively open on the preceding skeleton.
The second rule extends to the sphere, where it agrees exactly with
the selection already made, since $\delta=0$ there. It gives an open
set in the closed ball by continuity of the radial projection away
from zero and of the attaching map. This proves relative openness on
each successive skeleton by the weak topology. Indeed the omitted
part of each closed cell is the image of a closed subset of a compact
ball and is therefore closed. The same argument gives openness in
$X$.

Finally suppose a point belongs to both $\mu(x,U)$ and $\mu(y,V)$.
Whenever both selections use the second rule, replace the common
point by its radial boundary image. The dimension decreases, so we
reach a common point $\Phi(v)$ for which at least one selection uses
the first rule. Say $x$ belongs to this cell. If the other selection
uses the second rule, $P_V(v,\delta(v))$ gives $x\in V$, since $p$
is closer to $v$ than $\delta(v)$. If both use the first rule, compare
the distances to $v$ of the coordinates of $x$ and $y$. The condition
for the larger distance puts the nearer point in the other original
open set, with either choice allowed in a tie. Thus $x\in V$ or
$y\in U$ as required. $\blacksquare$
