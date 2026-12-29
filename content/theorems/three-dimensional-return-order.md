---
name: Ordering returns to a disk with prescribed heights on opposite sides
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Prepared.order
---
## Statement

Let $f$ be a homeomorphism of a metric space $X$ in the
[prepared position](three-dimensional-prepared-disk.md) described
there for the resulting map $g$, with time bound $N$. Use $C$
for the original arc, $B$ for the raised arc and $D$ for the
disk between them. Here $X$ need not be compact.

Take disjoint compact sets $L\subseteq B([a,b])$ and
$H\subseteq C([a,b])$, and a nonnegative integer $m$ with
$3m\le N$. There is a continuous function $r\colon X\to[0,3]$
equal to $0$ on $L$ and $3$ on $H$ such that
$$
 x,f^n(x)\in D,\quad 1\le n\le m
 \quad\Longrightarrow\quad r(x)+1\le r(f^n(x)).
$$

## Proof

Draw an arrow $x\to f^n(x)$ for each of these returns. For
fixed $n$ the arrows form the continuous image of the compact
set $D\cap f^{-n}(D)$ under $x\mapsto(x,f^n(x))$. Thus the whole
relation is compact. Three successive arrows would give four
visits to $D$ in an interval of length at most $3m$.

No arrow can end on $B([a,b])$. Indeed $f C$ covers $B$ by the
intermediate value theorem, the first preimage of any point of
$B([a,b])$ lies in $C([0,a))$ since $f C([a,1])\subseteq C((b,1])$,
and every further preimage stays in $C([0,a))$ by strict advance.
Dually, no arrow starts on $C([a,b])$, since this part of the
axis goes into $C((b,1])$ and stays there. The
[ordering theorem for compact relations](compact-relation-order.md)
now applies.
$\blacksquare$
