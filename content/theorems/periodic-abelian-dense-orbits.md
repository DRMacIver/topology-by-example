---
name: 'A compact connected Hausdorff space with a periodic abelian action and finitely many orbits, all dense, has at most one point'
kind: general
concerns: {properties: [compact, connected, t2, finitely-many-orbits, torsion-homeomorphism-group, abelian-homeomorphism-group, subsingleton]}
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.subsingleton_of_periodic
---
## Statement

Let an abelian torsion group $G$ act by homeomorphisms on a
[compact](../properties/compact.md)
[connected](../properties/connected.md)
[Hausdorff](../properties/t2.md) space $X$.
If there are only finitely many orbits and each orbit is dense,
then $X$ has [at most one point](../properties/subsingleton.md).

## Proof

Suppose two points are distinct. Choose a continuous $f\colon X\to[0,1]$
separating them. We construct a continuous invariant pseudometric from
averages of translates of $f$ and apply the
[isometric case](periodic-abelian-isometries.md).

*Reduction to a countable subgroup.* For every finite $F\subseteq G$ and
positive integer $n$, choose a finite $T(F,n)\subseteq G$ such that for
any $x,y\in X$ there is an $h\in T(F,n)$ with
$$
|f(ghx)-f(gy)|<1/n\qquad(g\in F).
$$
Indeed, the open conditions for individual $h\in G$ cover $X\times X$
by density of each orbit. Take a finite subcover. Starting with the
identity, close under products, inverses and these choices in countably
many stages. The resulting countable subgroup $H$ contains $T(F,n)$
whenever $F\subseteq H$ is finite.

Put $p(x)=(f(hx))_{h\in H}$ and $M=p[X]$. Every $H$-orbit projects
densely onto $M$ by construction. Choose a minimal nonempty closed
$H$-invariant subset $K$ of $X$, using compactness for intersections
of chains. Every $H$-orbit in $K$ is dense in $K$, and $p[K]=M$ by
compactness. In particular $M$ is compact, metrizable and connected.

Let $S=\{g\in G:gK=K\}$. Each translate $gK$ is again minimal for $H$
by commutativity. Thus any translate meeting $K$ equals $K$.
The $S$-orbits in $K$ are the nonempty intersections with the $G$-orbits.
Write $r$ for their number.

If $x,y\in K$ are in the same $S$-orbit and $p(x)=p(y)$, then
$f(gx)=f(gy)$ for all $g\in S$. Indeed, write $y=ax$. The functions
$f$ and $f\circ a$ agree on $Hx$ by commutativity, hence on $K$ by
density. Apply this at $gx$.

*Finite averages.* Exhaust $H$ by an increasing sequence of finite
subgroups $H_n$. This is possible since each finite set of commuting
elements of finite order generates a finite group. Put
$$
d_n(x,y)=\frac{1}{|H_n|}\sum_{h\in H_n}|f(hx)-f(hy)|,\qquad x,y\in K.
$$
Choose representatives of the finitely many $S$-orbits. Use a countable
base of $M$ closed under finite unions, including the empty set.
Pass to a common subsequence along which, for every representative $s$
and basic open $U$, the fractions
$$
\frac{|\{h\in H_n:p(hs)\in U\}|}{|H_n|}
$$
converge. Denote their limits by $\mu_s(U)$.

*Countable approximation.* For every $\varepsilon>0$ there is a
countable $C\subseteq K$ such that every $x\in K$ has a $c\in C$ with
$d_n(x,c)\le\varepsilon$ for all sufficiently large $n$.
It suffices to prove this on the orbit of each representative $s$.

Suppose no such $C$ exists on $Ss$. Write $u_g(x)=f(gx)$.
Recursively choose $g_i\in S$, putting
$q(x)=(p(x),(u_{g_j}(x))_{j<i})$ at step $i$. For each basic open
$U$ with $\mu_s(U)<\varepsilon/2$, put $A=K\setminus p^{-1}[U]$.
Take a countable base closed under finite unions in
$q[K]\times[0,1]$. For each basic open $B$ choose, if possible, a
$b\in S$ with $(q,u_b)[A]\subseteq B$. There are only countably many
choices over all $U,B$. Choose $g_i$ so that $d_n(g_i s,bs)>\varepsilon$
infinitely often for each chosen $b$.

Let $D_i$ be the compact set of $z\in M$ with lifts $x,y\in K$ satisfying
$$
p(x)=p(y)=z,\qquad q(x)=q(y),\qquad
|u_{g_i}(x)-u_{g_i}(y)|\ge\varepsilon/2.
$$
This set cannot lie in any $U$ used at step $i$. Otherwise the compact
graph $(q,u_{g_i})[A]$ misses the compact set of pairs $(q(x),t)$
with $x\in A$, $0\le t\le 1$ and $|t-u_{g_i}(x)|\ge\varepsilon/2$.
Enclose the graph in a basic $B$ avoiding that set. The corresponding
$b$ approximates $u_{g_i}$ within $\varepsilon/2$ throughout $A$.
By commutativity $d_n(g_i s,bs)$ averages $|u_{g_i}-u_b|$ on $H_n s$,
counting each $h\in H_n$ once. The fraction outside $A$ is eventually
less than $\varepsilon/2$, and each difference is at most one.
This contradicts the choice of $g_i$.

Each $z$ belongs to at most $r^2$ of the sets $D_i$. For a witnessing
pair $x,y$, record the ordered pair of their orbits. Within the fibre
over $z$ all $u_g$ are constant on each orbit intersection, so this
pair can witness only the first index at which its two values differ.
For any $N$ the first $N$ compact sets admit basic open enlargements
of the same multiplicity bound. Indeed, cover $M$ by finitely many
closed neighbourhoods, each meeting only those $D_i$ among the first
$N$ that contain its centre. Enlarge $D_i$ inside the complement of
the union of the closed neighbourhoods whose centres miss $D_i$.
Each point lies in some closed neighbourhood, so all the enlargements
containing it correspond to sets containing that centre.

Every such enlargement $U_i$ satisfies $\mu_s(U_i)\ge\varepsilon/2$.
Summing the fractions before passing to the limit gives
$N\varepsilon/2\le r^2$, impossible for large $N$.

*Continuity and invariance.* Take a limit $d$ of the $d_n$ along a
free ultrafilter on the natural numbers. This is a pseudometric.
It is $H$-invariant since every fixed $h\in H$ belongs to all sufficiently
late subgroups. Given $\varepsilon>0$, take $C$ for tolerance
$\varepsilon/3$. The closed sets
$$
\{x\in K:d_n(x,c)\le\varepsilon/3\text{ for all }n\ge m\},
\qquad c\in C,\quad m\in\mathbb N,
$$
cover $K$. By the Baire theorem one contains a nonempty open set of
$d$-diameter at most $2\varepsilon/3$. Its $H$-translates cover $K$
by density of the orbits. This proves continuity of $d$.

For fixed $h\in H$, the function $x\mapsto d(x,hx)$ is continuous and
$H$-invariant, hence constant. Thus for $g\in S$,
$d(gx,ghx)=d(x,hx)$. Density of $Hx$ then gives
$d(gx,gy)=d(x,y)$ for all $y\in K$.

The pseudometric topology on $K$ is compact and connected. Indeed it is
coarser than the original compact topology, and points with equal
$p$-values have distance zero. A separation would therefore project
to a partition of $M$ into two nonempty disjoint compact sets.
The [isometric case](periodic-abelian-isometries.md) applied to $S$
now gives $d=0$.

*Recovering the function.* If $f$ is nonconstant on $K$, there are
$a\in H$ and $\delta>0$ for which $|f(y)-f(ay)|>\delta$ on a nonempty
open set. Inverse translates by some finite $T\subseteq H$ cover $K$.
For each $x\in K$, apply this cover at every $hx$ with $h\in H_n$ and
average to obtain
$$
\delta\le\sum_{t\in T}d_n(tx,atx).
$$
The ultrafilter limit gives a contradiction. Thus $f$ is constant on
$K$. Since $p[K]=p[X]$, the identity coordinate shows that $f$ is
constant on $X$, contradicting the initial choice. $\blacksquare$
