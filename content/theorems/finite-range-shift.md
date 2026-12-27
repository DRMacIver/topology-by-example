---
name: Moving every point of a finite-range function space
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.not_homeomorphismFixedPoint_infinite
---
## Statement

For every infinite set $A$ the
[finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ admits a fixed-point-free homeomorphism.

## Proof

Split $A$ into two equipotent parts $B,B^c$ and choose an involution
$p$ interchanging them. Put
$$
w(x)=1-|x(B)-x(B^c)|,\qquad h(x)(S)=x(p^{-1}(S))+w(x).
$$
The shift $w$ vanishes at all principal evaluations and is invariant
under $h$. Thus the inverse has the same formula with $-w$.
Both maps are continuous in norm at every nonprincipal input.
At principal inputs they take principal values and continuity
follows coordinatewise. If $h(x)=x$, the empty coordinate gives
$w(x)=0$. Then $x(B)=x(B^c)$, forcing $w(x)=1$, a contradiction.
$\blacksquare$
