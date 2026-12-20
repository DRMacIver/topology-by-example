---
name: Covering dimension of finitely many marked trees with a common point at infinity
kind: general
concerns: {properties: [totally-separated, polish, finite-dimensional, has-dispersion-point]}
status: lean
lean: TopologyByExample.MarkedSheets.coveringDimLe_iff
---
## Statement

Let $W$ be the [marked railway tree](../operators/marked-railway.md)
over an infinite [totally separated](../properties/totally-separated.md)
[Polish](../properties/polish.md) space $Z$. For $n\ge1$ form a space
$P_n$ of $n$ disjoint copies of $W$ together with a common point $p$.
The union of the copies is open. A neighbourhood base at $p$ consists
of $\{p\}$ together with all points of norm greater than $r$ on each
copy, for $r>0$, using the summable norm of the tree.

For each integer $d\ge0$,
$$
 \dim P_n\le d \quad\Longleftrightarrow\quad d\ge1\text{ and }\dim Z\le d.
$$

## Proof

For a metric model of $P_n$, send $x$ on copy $i$, $0\le i<n$,
to $(t^2 y,t)$ where $y=(x,i/n)$ and $t=1/(1+\lVert y\rVert)$,
and send $p$ to zero. Use the maximum norm for these products.
The image point has norm $t$, and for $t>0$ division by $t^2$
recovers $y$ from the first coordinate.

The root is closed on each copy and bounded, so its image remains
closed in $P_n$. Every dimension bound on $P_n$ passes to this
closed copy of $Z$. Conversely a positive integer bound on $\dim Z$
[holds on $W$](marked-railway-dimension.md), and therefore on the
disjoint sum by the [closed sum theorem](covering-dimension-countable-closed-sum.md).
It then [extends across $p$](covering-dimension-puncture.md).

Finally every nonempty clopen subset of $W$ is unbounded by the
[branch argument](../spaces/marker-tree-nat-rigid/has-dispersion-point.md).
A clopen subset of $P_n$ missing $p$ would have a bounded clopen trace
on every copy and must therefore be empty. Hence $P_n$ is connected.
A shrinking of multiplicity one of the cover by the complements of
two distinct points would disconnect $P_n$, ruling out dimension
zero. $\blacksquare$
