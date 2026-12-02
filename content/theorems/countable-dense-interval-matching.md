---
name: Matching countable dense subsets of an interval
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_interval_homeomorph_countable_dense
references:
- source: nadler-continuum-theory
  locator: 6.22(e), pp. 97–98
---
## Statement

If $D,E\subseteq(0,1)$ are countable and dense in $I$, there is a
homeomorphism $h:I\to I$ with $h(0)=0$, $h(1)=1$ and $h(D)=E$.

## Proof

Both $D$ and $E$, with their inherited orders, are countable dense linear
orders without endpoints. A back-and-forth construction gives an order
isomorphism $e:D\to E$. Extend it by lower cuts:
$$h(x)=\sup\{e(d):d\in D,\ d\le x\},$$
where the supremum of the empty set in $I$ is $0$.

For $d\in D$, the formula gives $h(d)=e(d)$. Density of $D$ makes $h$
strictly increasing: if $x<y$, choose $d,b\in D$ with $x<d<b<y$ and
compare their images. Its range contains $E$, so is dense. A monotone
map of intervals with dense range has no jump and is continuous. Its
compact range is closed, hence is all of $I$. Thus $h$ is a homeomorphism,
and monotonicity fixes the endpoints. The equality on $D$, injectivity
and surjectivity of $e$ give $h(D)=E$. $\blacksquare$
