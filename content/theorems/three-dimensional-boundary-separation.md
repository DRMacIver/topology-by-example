---
name: Clearing both edges of a spanning disk in dimension three
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Prepared.boundary
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space in the [prepared position](three-dimensional-prepared-disk.md)
described there for the resulting map $g$, with any time bound $N$.
Assume $f(O)=O$. Write $C^*=C([0,1])$ for the axis, $B^*=B([0,1])$
for the raised arc and
$$
 C_0=C([a,b]),\qquad B_0=B([a,b]),\qquad S=C_0\cup B_0
$$
for the two edges and the boundary of the disk $D$ between them.

For every nonnegative integer $M$ there is an isotopy $J_t$
from the identity supported in $O$ such that $g=J_1 f$ has
precisely the fixed points of $f$ and agrees with $f$ near each
one. The map $g$ agrees with $f$ on $C^*$ and is in prepared
position for the same disk with time bound $M$. Moreover
$$
 g(S)\cap D=\varnothing,\qquad g(D)\cap S=\varnothing.
$$
Thus every one-step return to $D$ starts and ends in its
relative interior.

## Proof

*Moving an edge while protecting other arcs.* Write $A,T$ for
the two edges in either order and $T^*$ for the extension of
$T$ over both tails. Use coordinates in which $A$ has height
zero and $T$ height $l(s)$, reflecting $z$ to $l(s)-z$ if
necessary. Let $h$ be a homeomorphism preserving $O$ with just
the two marked fixed points $p,q$ there. Suppose
$$
 T^*\subseteq T\cup h(T^*),\qquad h(S)\cap S=\varnothing,
 \qquad h(T)\cap D=\varnothing.
$$
Let $W$ be a finite union of compact subsets of chart lines,
possibly empty, and suppose $W$ misses $D\cup h(S)$. We shall
keep the values of $h$ on $T^*\cup W$ and move the image of
$A$ off $D$.

By compactness, for some $\delta>0$ the graph at height
$r(s)=\max(0,l(s)-\delta)$ over $[a,b]$ maps under $h$ into
the complement of $D\cup W$. Indeed the images approach the
parametrised arc $h(T)$ uniformly as $\delta$ decreases to zero.
Choose $a<c<d<b$ with $r=0$ outside $(c,d)$ in $[a,b]$.
Use the [panel crossing theorem](three-dimensional-panel-crossing.md)
in the chart obtained by applying $h$ to the current coordinates,
with the two heights $0,r$ on $[c,d]$, in the patch
$$
 O\setminus\bigl(\{p,q\}\cup h(T^*)\bigr).
$$
The whole panel lies there since $r(s)<l(s)$ on $[c,d]$.
Use $S\cup W$ as the compact source. Each edge of $S$ is
on a chart line by the reflection above. Both edges of the
panel miss the source. Protect the image under $h$ of $T\cup W$ and of the
parts of $A$ outside $(c,d)$. These images miss every nontrivial
fibre, as one sees before applying $h$.

This gives a new map $Q_1 h P_1$ with unchanged fixed points.
The precomposition fixes $S\cup W$ and also fixes $T^*$,
since the rest of $T^*$ belongs to $h(T^*)$. The postcomposition
fixes $h(T^*\cup W)$. The new image of $A$ is the prescribed
graph in the image chart and misses $D$. Thus the whole boundary
now maps off $D$.

*The two directions.* First take $h=f$, $A=B_0$, $T=C_0$
and $W=\varnothing$. The full image $f(C^*)$ is $B^*$ by
the intermediate value theorem, and $f(C_0)$ lies on the far
tail $C((b,1])$ by acceleration. Write $k$ for the resulting
map. It preserves the given values on $C^*$, and $k(S)$ misses
$D$. Put $W=k(B_0)$, a compact subset of a chart line.

We may also arrange $k(W)\cap S=\varnothing$ without changing
$k$ on $C^*\cup B_0$. Indeed, if $x\in W\cap(C^*\cup B_0)$,
then $x\in C^*\setminus D\subseteq k(C^*)$. As $x\in k(B_0)$,
its preimage lies in $B_0\cap C^*$ and hence in $C_0$.
Consequently $x$ belongs to the far tail, and so does $k(x)$.
Thus every contact to be removed lies off $k(C^*\cup B_0)$.
Use [separation of chart lines](three-dimensional-chart-lines.md)
on $k(W)$ and the two pieces of $S$ in turn. The motions can
be supported in a compact neighbourhood of the contacts in
$O$ off $p,q$ and the protected images. Keep them small enough
to preserve earlier separations and the fixed set, using the
positive minimum displacement of $k^{-1}$ there.

Now use $h=k^{-1}$, $A=C_0$ and $T=B_0$ with this $W$.
The full image $h(B^*)$ is $C^*$, and $h(B_0)$ lies on
$C([0,a))$ by acceleration. The two separations just obtained
give $h(S)\cap(S\cup W)=\varnothing$. Apply the panel argument
and take inverses. The resulting map agrees with $k$ on
$C^*\cup B_0$, since the inverse values on $B^*\cup W$ were
protected. Both asserted separations now hold.

*Restoring the time bound.* Apply the
[sparse return theorem](sparse-planar-returns.md) as in the
preparation of the disk, with the desired bound $M$. Take
the support near $D$ and off both the image of $S$ and the
image of $C^*$. No return from $D$ to $D$ can land on the
latter image, since all preimages in positive time of $B_0$
lie on the initial tail. The first separation is therefore
preserved, and the second persists by taking the perturbation
smaller than the distance between the current image of $D$
and $S$. Again use the displacement bound to protect the
fixed set.

Each step is a precomposition and postcomposition by isotopies
supported in compact subsets of $O\setminus\{p,q\}$. This
also holds after taking inverses in the second panel argument,
with the factors reversed and inverted. Since the current
homeomorphism preserves $O$ in both directions and fixes the
ends, conjugating the precomposition through it gives a single
postcomposition with the same support restriction. Their product
gives $J_t$. $\blacksquare$
