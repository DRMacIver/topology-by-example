---
name: The fixed-point property can fail on the symmetric square of a finite space
kind: general
concerns:
  properties: [finite, t0, fixed-point-property]
status: lean
lean: TopologyByExample.SymmetricSquare.counterexample
---
## Statement

There is a ten-point [$T_0$ space](../properties/t0.md) with the
[fixed-point property](../properties/fixed-point-property.md) whose symmetric
square lacks the fixed-point property. Here the symmetric square is the
quotient of $X\times X$ by the interchange of coordinates. Its points are
unordered pairs $xy$, including pairs $xx$.

## Proof

Give a finite partially ordered set the topology of upper sets. This is a
$T_0$ topology, and the continuous self-maps are exactly the order-preserving
maps, since each point has its principal upper set as its least neighbourhood.
On the symmetric square the corresponding order is **matching**. We have
$xy\le uv$ if $x\le u$ and $y\le v$, possibly after interchanging $u$ and
$v$. Indeed, a set of pairs is upper for this order precisely when its
preimage in the product is upper for the coordinatewise order, hence open.

Take three minimal points $a,b,c$. The table gives all the other points of
$X$ and their lower covers.

| Point | Lower covers |
| --- | --- |
| $d,e$ | $a,b$ |
| $f,g$ | $a,c$ |
| $h$ | $d,f$ |
| $i$ | $e,g$ |
| $j$ | $d,e,f,g$ |

Suppose an order-preserving map $F:X\to X$ has no fixed point. Then $F(x)$
is incomparable with $x$ for every $x$, since otherwise iterating from $x$
gives a monotone sequence which must stabilise. Thus $F(j)$ is $h$ or $i$,
and $F(a)$ is $b$ or $c$. In each case the interval $[F(a),F(j)]$ is a
three-point chain. Its middle point $z$ is one of $d,e,f,g$, so $a\le z\le j$.
Consequently $F(z)$ belongs to this chain and is comparable with $z$, a
contradiction.

In the symmetric square consider the six points
$$
\{ac,bc\},\qquad \{cd,ce\},\qquad \{hi,cj\}.
$$
Each level is an antichain and every point lies below both points of each
higher level. For instance, to put $cd$ below $hi$ match $d$ to $h$, and
to put $ce$ below $hi$ match $e$ to $i$.

We retract the symmetric square onto these six points. Write
$L=\uparrow\{cd,bg\}$ and $R=\uparrow\{ce,bf\}$ for the upper sets generated
by the indicated pairs. Define $r$ by the following table.

| Position of $p$ | $r(p)$ |
| --- | --- |
| Outside $L\cup R$ | $bc$ if $p=bc$, otherwise $ac$ |
| In $L\setminus R$ | $cd$ |
| In $R\setminus L$ | $ce$ |
| In $L\cap R$ | $hi$ if $p=hi$, otherwise $cj$ |

The map fixes the six displayed points. Moving upwards can only increase
the number of sets among $L,R$ containing a pair, and cannot change
membership while preserving that number. On the bottom level, $bc$ is
minimal and every strict successor belongs to $L\cup R$, since increasing
$b$ reaches at least $d$ or $e$ and increasing $c$ reaches at least $f$ or
$g$. On the top level, $hi$ is maximal. Every strict predecessor is below
one of $di,fi,he,hg$, obtained by lowering one entry by a cover. The first
and last belong only to $L$, and the other two only to $R$. Thus no strict
predecessor lies in $L\cap R$. This proves that $r$ preserves the order.

Now follow $r$ by the permutation exchanging the two points at each level.
The composite is continuous. Any fixed point would have to be among the
six points, and the permutation moves all six. $\blacksquare$
