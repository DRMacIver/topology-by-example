---
name: "No upper cardinal bound for injective paths and countable dispersion"
kind: general
concerns:
  properties: [injectively-path-connected, t1, has-countable-dispersion-set, nondegenerate]
status: lean
lean: TopologyByExample.ArcSize.Tips.spectrum
---
## Statement

Among nondegenerate $T_1$ spaces with
[injective paths between distinct points](../properties/injectively-path-connected.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
the possible cardinalities are precisely
$\kappa\ge\mathfrak c$.

## Proof

One injective path gives the lower bound. For the converse take
the open interval $(0,1)$ and $\kappa$ extra points, called tips.
For each ordered pair of tips take the map on $[0,1]$ sending
the endpoints to those tips and each interior point to itself.
A set is open when each such map pulls it back to an open set.

Two distinct points lie on one of these maps with different tips
at the ends. Restricting and reparametrising gives an injective path
between them. The function $h(t)=\min(t,1-t)$ on the open interval
extended by zero on all tips is continuous. Every subset of every
level is closed, since it pulls back to a set of at most two points.
This gives $T_1$ and makes every level discrete.

Remove the rational interior points. Then $h$ takes no positive rational
value, so each connected subset has constant height. It lies in a
discrete level and therefore has at most one point. $\blacksquare$
