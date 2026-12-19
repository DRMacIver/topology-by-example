---
name: Approximating maps of Z-sets by ambient homeomorphisms
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.Unknot.approximate_extension
---
## Statement

A **Z-set** in the [Hilbert cube](../spaces/hilbert-cube/index.md)
$Q=[0,1]^{\mathbb N}$ is a closed subset $A$ such that continuous maps
$Q\to Q\setminus A$ approximate the identity uniformly. Equivalently, given
an open cover, the map can be chosen so that each point and its image lie
in a common member of the cover.

Let $e\colon K\to Q$ be an embedding onto a Z-set, and $g\colon K\to Q$
continuous. Suppose that for some finite set $D$ and $\delta>0$,
$$
  |g(x)_i-e(x)_i|<\delta/4
  \qquad (x\in K,\ i\in D).
$$
Then maps $h\circ e$ approximate $g$ uniformly, where $h$ runs over
homeomorphisms of $Q$ with $|h(y)_i-y_i|<\delta$ for every $y\in Q$ and
$i\in D$.

## Proof

Uniform approximation in $Q$ means approximation on any prescribed
finite set of coordinates to any prescribed positive tolerance.
The equivalence with the open cover definition follows by compactness,
using a Lebesgue number in one direction and covers by small balls in
the other.

Put $A=e(K)$. Apply the Tietze extension theorem to each displacement
$g(x)_i-e(x)_i$ on $A$, with bounds $\pm\delta/4$ on $D$ and $\pm1$
elsewhere. Add the displacements to the coordinates and project each
value back to $[0,1]$. The resulting $F\colon Q\to Q$ satisfies
$F\circ e=g$ and moves coordinates in $D$ by less than $\delta/2$.

We first show that an arbitrarily small homeomorphism can move $A$
off a face $\{y_k=0\}$ with $k$ outside any prescribed finite set.
Choose a continuous map near the identity whose image misses $A$.
The compact image and $A$ have positive distance. By
[approximation on faces](hilbert-cube-face-approximation.md) a
homeomorphism arbitrarily near the identity can approximate this map
on a sufficiently late face closely enough to send that face off $A$.
Its inverse has the required effect.

Fix the desired output coordinates $E\supseteq D$ and tolerance
$\varepsilon$. Choose a finite $B\supseteq E$ so that sufficiently small
changes on $B$ change $F$ by less than $\varepsilon/3$ on $E$. Enlarge
$B$ so the face approximation theorem for $F$ with bounds $\delta/2$
and $\varepsilon/3$ applies for all $k\notin B$. Move $A$ off such a face
by a homeomorphism $a$ moving $B$ by less than both the chosen input
tolerance and $\delta/2$. Take a homeomorphism $t$ approximating $F$
on that face as above.

The $k$th coordinate on $a(A)$ is bounded away from zero if $A$ is
nonempty. Changing this coordinate alone by $s\mapsto(1-s)^n$ for large
$n$ puts $a(A)$ in an arbitrarily thin band about the face. Let $u$ be
this change of coordinate. Uniform continuity of $t$ makes its values
on the band differ by less than $\varepsilon/3$ on $E$ from its values
at the projections onto the face. At these projections $F$ is within
$\varepsilon/3$ on $E$ of its value at the original point of $A$, by the
choice of $B$ and $a$. Thus $h=t\circ u\circ a$ has the desired accuracy
and moves $D$ by less than $\delta$. $\blacksquare$
