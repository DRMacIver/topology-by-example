---
value: true
status: lean
lean: TopologyByExample.CompleteErdosInfinity.fixedPointProperty
references:
- source: abry-dijkstra-van-mill-2007
  locator: pp. 725–733
  note: Fixed points in canonical one-point connectifications of Erdős spaces.
---
## Proof

Write $E$ for the dyadic Erdős space and $p$ for the added point. A
nonempty clopen subset of $E$ is
[unbounded](../complete-erdos-space/results/clopen-unbounded.md). Consequently, for every
clopen $W$ in $E$, the set $W\cup\{p\}$ is connected. In a separation,
the side missing $p$ would be a nonempty bounded clopen subset of $E$.

Let $f$ be a continuous self-map with $f(p)=q\ne p$. Put
$A=f^{-1}(\{p\})$. This is a closed bounded subset of $E$, since some
neighbourhood of $p$ misses it. If a clopen set $W$ in $E$ misses $A$,
then $f$ is constant on $W\cup\{p\}$ with value $q$. Indeed, its image
is a connected subset of the totally disconnected space $E$.

Suppose $A$ is nonempty. We first find a point $x$ of $A$ at which
clopen neighbourhoods in $E$ cut out arbitrarily small neighbourhoods
in $A$. For any clopen $V$ meeting $A$, choose $a$ in $A\cap V$ with
squared norm arbitrarily close to the supremum there. Fix finitely many
coordinates at their nonzero values in $a$, accounting for almost all
of its squared norm. These conditions are clopen because each positive
dyadic value is isolated. For every point of $A\cap V$ satisfying them,
the sum of squares in the remaining coordinates is arbitrarily small.
Thus we can shrink $V$ to a clopen set still meeting $A$ in a set of
arbitrarily small diameter. Iterating with diameters tending to zero
gives $x$ by completeness.

Take a ball about $x$ in $E$ whose image misses $q$. By fixing finitely
many nonzero coordinates of $x$ as above, we obtain a clopen neighbourhood
$U$ of $x$ and a number $r>\lVert x\rVert$ such that every point of $U$
of norm at most $r$ lies in this ball. Choose a clopen neighbourhood
$W\subseteq U$ of $x$ so small on $A$ that every point of $A\cap W$
has norm at most $(r+\lVert x\rVert)/2$.

There must be some $y\in W$ of norm $r$. Otherwise the part of $W$
of norm less than $r$ would be nonempty, bounded and clopen. Fixing
enough positive coordinates of $y$ and intersecting the resulting clopen neighbourhood with
$W$ gives a clopen neighbourhood disjoint from $A$, since the norms on $A\cap W$ can be bounded
uniformly below $r$. Hence $f(y)=q$, contrary to the choice of the ball.

Thus $A$ is empty. Taking $W=E$ shows that $f$ is constant, so $q$
is a fixed point.

The same argument applies to any continuous map from this space to a
$T_1$ space $Y$ with a point $b$ whose complement is totally disconnected.
If $f(p)\ne b$, take $A=f^{-1}(\{b\})$. The singletons $\{b\}$ and
$\{f(p)\}$ are closed, so both neighbourhood choices still work, and
every patch missing $A$ maps into $Y\setminus\{b\}$. Thus $f$ is constant.
