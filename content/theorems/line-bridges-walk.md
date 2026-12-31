---
name: 'A nonconstant map from a dense row follows a single target row and covers a tail of it'
kind: general
concerns:
  properties: [strongly-connected, semi-hausdorff]
status: lean
lean: TopologyByExample.LineBridges.Rows.image_tail
---
## Statement

Let $X$ and $Z$ be formed from Hausdorff spaces by adding
[line bridges](line-bridges-constant.md). In each row write the marks and
bridges, its *vertices*, in the order
$$
v_0=p_0,\quad v_1=b_0,\quad v_2=p_1,\quad v_3=b_1,\quad\ldots.
$$
Suppose the marks of some row of $X$, with vertices $v_n$, are dense in the
old part of $X$, and let $f\colon X\to Z$ be continuous and nonconstant.
Then there are a row of $Z$, with vertices $w_m$, and an unbounded function
$p\colon\mathbb N\to\mathbb N$ such that for all $n$
$$
f(v_n)=w_{p(n)},\qquad p(n+1)\le p(n)+1.
$$
Moreover the image of $f$ contains $w_m$ for every $m\ge p(0)$.

## Proof

Call two distinct points inseparable if they have no disjoint
neighbourhoods. The inseparable pairs
[are exactly](line-bridges-trivial-stabilizer.md) the successive pairs of
vertices in a single row. By
continuity, two successive points in the chosen source row
have equal or inseparable images.

A finite set of values on this row would imply a finite image.
Indeed the row is dense and the target is $T_1$, so the preimage
of that finite set is closed. A finite $T_1$ subspace is discrete,
and [every map to a Hausdorff space](line-bridges-constant.md)
would then be constant.

Consequently the images form an unbounded walk along a single
target row. Writing $f(v_n)=w_{p(n)}$ in that row gives
$|p(n+1)-p(n)|\le 1$. Such a walk visits every index from $p(0)$
onwards, proving the assertion. $\blacksquare$
