---
name: Folding over a prescribed subcontinuum
status: lean
lean: TopologyByExample.PseudoArcConstruction.LocalFold.exists_of_dist
---
## Statement

Suppose $0<\delta\le\eta$ and a subcontinuum $B$ of the pseudo-arc
$P$ contains two points at distance greater than $8\eta$. There
are a subcontinuum $K\subseteq B$, points $p,q\in K$, a number
$0<a<1/2$ and continuous real functions $u,v$ on $P$ with the
following properties.

- On $K$, the function $u$ takes values in $[0,1]$, with $u(p)=0$
  and $u(q)=1$. Also $d(p,q)>3\eta$.
- For $x,y$ anywhere in $P$, if $|u(x)-u(y)|\le5a$ then
  $d(x,y)<\delta$.
- The function $v$ satisfies $v(p)=0$ and $v(q)=3-4a$. At each
  point one of the three alternatives holds
  $$
  v=u\ \text{and}\ u\le1-a,\qquad
  v=2-2a-u,\qquad
  v=2-4a+u\ \text{and}\ u\ge a.
  $$

## Proof

Take a [chart](arc-like.md) $w:P\to[0,1]$ whose fibres have
diameter less than $\delta$. Choose $0<a<1/2$ such that
$|w(x)-w(y)|\le5a$ implies $d(x,y)<\delta$. This uses compactness
of the set of pairs at distance at least $\delta$, on which
$|w(x)-w(y)|$ is positive.

Let $p$ minimise $w$ on $B$. One of the two given points, say $z$,
has $d(p,z)>4\eta$, so $\alpha=w(p)<w(z)=\beta$. Let $K$ be the
component of $p$ in $B\cap\{w\le\beta\}$. It meets $\{w=\beta\}$.
Indeed, if $B$ lies in $\{w\le\beta\}$ then $z\in K$. Otherwise a
component missing that level would have a clopen neighbourhood
in the sublevel set missing the level, by the
[component theorem](../../../theorems/compact-t2-component-quasi-component.md)
and compactness of the level. Such a neighbourhood would be a
proper nonempty clopen subset of $B$.

Choose $q\in K$ with $w(q)=\beta$. Then $d(q,z)<\delta$, so
$d(p,q)>3\eta$. Put $u=(w-\alpha)/(\beta-\alpha)$ on all of $P$.
Since $\beta-\alpha\le1$, this rescaling preserves the required
control of distances.

For the fold, let $A_0$ be the component of $p$ in $\{u\le1-a\}$
and $A_1$ the component of $q$ in $\{u\ge a\}$. Neither contains
the other. By [hereditary indecomposability](hereditarily-indecomposable.md)
they are disjoint. Using compactness and the component theorem
again, choose a relatively clopen neighbourhood of $A_0$ in the
first set missing $A_1$, then one of $A_1$ in the second set missing
the first neighbourhood. Use the first and third formulas for $v$
on the respective neighbourhoods and the middle formula elsewhere.
On their frontiers the corresponding formulas agree, at $u=1-a$
and $u=a$ respectively. Thus $v$ is continuous. $\blacksquare$
