---
name: 'A nonconstant map from a dense row traverses a tail of a target row'
kind: general
concerns:
  properties: [strongly-connected, semi-hausdorff]
status: lean
lean: TopologyByExample.LineBridges.Rows.image_tail
---
## Statement

Let $X$ and $Z$ be formed from Hausdorff spaces by adding
[line bridges](line-bridges-constant.md). Suppose one row of
marks is dense in the old part of $X$. Every nonconstant
continuous map $f\colon X\to Z$ has in its image all but finitely
many marks and bridges of some single row of $Z$.

## Proof

In each row write the points in the order
$$
v_0=p_0,\quad v_1=b_0,\quad v_2=p_1,\quad v_3=b_1,\quad\ldots.
$$
The [inseparable pairs](line-bridges-hausdorff-subspaces.md)
are exactly successive pairs in one of these sequences. By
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
