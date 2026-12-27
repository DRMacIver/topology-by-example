---
name: Approximating the identity while making a second map constant
status: lean
lean: TopologyByExample.PseudoArcConstruction.simultaneous_approximation
---
## Statement

Let $P$ be the pseudo-arc, with distinguished point $p=(0,0)$.
Suppose $f,g:P\to P$ are continuous and $B$ is a subcontinuum
with $f(B)$ nondegenerate and disjoint from $g(B)$. For every
$\varepsilon>0$ there are continuous maps $Q,R:P\to P$ such that
$$
Q g R(x)=p,\qquad d(Q f R(x),x)<\varepsilon\qquad (x\in P).
$$

## Proof

Choose $a,b\in B$ with $f(a)\ne f(b)$. Take a minimal
subcontinuum $K$ of $B$ containing $a,b$. Such a continuum exists
since the intersection of a nested family of subcontinua containing
both points is another such subcontinuum. Thus no proper subcontinuum
of $K$ contains both.

The [fine chains](chainable.md) restrict to $K$ by discarding
empty links. Connectedness ensures that no gap remains. Shrinking
the finite cover first gives disjoint closures for nonadjacent
links. Since [intersecting subcontinua are nested](hereditarily-indecomposable.md),
$K$ has [fine charts at $a,b$](../../../theorems/composants-endpoint-charts.md).
The [construction](construction.md) of $P$ also gives fine charts
at $p,q$, where $q=(1,0)$, by using the chains with those two points
in the first and last links alone.

Choose a chart $w:P\to[0,1]$ at $p,q$ with fibres of diameter
less than $\varepsilon$. Choose $\delta>0$ so small that
$|w(x)-w(y)|\le2\delta$ implies $d(x,y)<\varepsilon$, using
compactness of the pairs at distance at least $\varepsilon$.

By normality there is a continuous $v:P\to[0,1]$ that is zero
on $g(B)\cup\{f(a)\}$ and one at $f(b)$. Apply
[relative approximate lifting](../../../theorems/relative-interval-lift.md)
twice.

* Lift $v$ through $w$, prescribing the constant $p$ on $g(B)$.
  This gives $Q:P\to P$ with $|wQ-v|\le\delta$.
* Lift $w$ through $vf|_K$, prescribing $a$ at $p$. This gives
  $R:P\to K$ with $|vfR-w|\le\delta$.

Since $K\subseteq B$, the map $QgR$ is constant at $p$. Adding
the errors gives $|wQfR-w|\le2\delta$, proving the assertion.
$\blacksquare$
