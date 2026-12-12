---
value: true
status: lean
lean: instance
---
We prove that each open neighbourhood $U$ of $z$ contains a compact
neighbourhood containing a set of the form
$$
W(s,F)=\{y:h(y)>s,\ y\not\le w\text{ for all }w\in F\}
$$
with $s<h(z)$ and $F$ finite and disjoint from $\uparrow z$.
These sets are open by the [height calculation](d-space.md).

### Parameters at one height

We use the [bounds and blocks](index.md) of the construction.
In specifying a block we can leave unused positions unrelated to all
positions and give them no earlier successors. For the positions we
use, we specify an internal order and an order-reversing assignment
of external upper sets in earlier ranks. When heights are monotone
and the bounds on markers hold, it remains to check directed suprema
within the block. A directed set with internal supremum must have
there the intersection of the external upper sets. If there is no
internal upper bound, that intersection must be principal. In both
cases the resulting height must be the supremum of the heights.

A parameter $v=(g,E)$ at height $s$ consists of an array of exponent
$p(s)$ and an upper set $E$ covered by $g$ with heights strictly
above $s$. Fix a rank $b(g)$ strictly above all ranks covered by
$g$ at any height. In a singleton block at rank $b(g)$ with label
$g$, take a point $x(v)$ of height $s$ with strict upper set $E$.
At its own height only its own markers occur, and at every other
height $g$ provides the required bound. Different parameters give
different points by the label and strict upper set.

For any $y$ with $h(y)>s$, the upper set $\uparrow y$ can serve
as $E$ since $u(h(y))<p(s)$.

### Approaching a point from below

For some $s<h(z)$, every parameter at height $s$ with
$E\subseteq\uparrow z$ gives a point in $U$. Otherwise choose rational
$s_n$ strictly increasing to $h(z)$ and corresponding counterexamples
$y_n=x(v_n)$. At a rank later than $z$ and all $y_n$ insert an
increasing chain of points $c_n$ of heights $s_n$ with external
upper sets
$$
\uparrow z\ \cup\ \{y_j:j\ge n\}.
$$
These are upper by our choice of parameters. At each height $s_j$
only two ranks contribute markers, and elsewhere the bound for
$\uparrow z$ suffices. Indeed at each coordinate $i$ we have
$4B(\epsilon,w_i)\le B(p(s),w_i)$ for every $s$, by the choice
of weights. Bounded nonempty subchains have a last point and
unbounded ones have supremum $z$. Thus $c_n\in U$ for some $n$,
forcing $y_n\in U$.

### Approaching a point at the same height

Suppose $z'$ and a set $Y$ have common height $s$, with
$Y\cap\uparrow z'=\varnothing$. Suppose for each finite $F$
disjoint from $\uparrow z'$ there is $y\in Y$ with
$\uparrow y\cap F=\varnothing$. Assume also that at some rank $a$
later than $z'$ and all of $Y$, an array of exponent $u(s)$ covers
$\uparrow z'\cup\uparrow Y$ and the markers of rank $a$ at height $s$.
Then every open neighbourhood of $z'$ meets $Y$.

Indeed, put $T=\uparrow Y\setminus\uparrow z'$, which must be infinite
by finite avoidance. At rank $a$ insert points of height $s$ indexed
by proper subsets $L$ of $T$, ordered by inclusion. These positions
can be indexed as required since $T$ consists of earlier points.
The external upper set at $L$ contains $\uparrow z'$ and, outside
$\uparrow z'$, precisely the points $w$ such that for every finite
$F\subseteq L$ some $y\in Y$ satisfies
$y\le w$ and $\uparrow y\cap F=\varnothing$.

The external sets are upper, decrease under inclusion and satisfy
the assumed bounds. For a directed family the intersection of these
sets is given by the same formula at the union, since each finite
subset of the union lies in one member. If the union is $T$, the
result is exactly $\uparrow z'$, since a point $w$ outside this set
would have to belong to $T$ and would be excluded by $F=\{w\}$.
This verifies the supremum condition. The finite subsets of $T$
therefore give a directed family with supremum $z'$, each of whose
points lies below a member of $Y$. This proves the assertion.

### Compactness of the parameters

Give the parameters at height $s$ the topology of coordinatewise
agreement on the array entries and on the membership bits of $E$.
This is a compact space. In the product of finite discrete spaces,
every violation of a parameter condition is witnessed on finitely
many coordinates. We show that $v\mapsto x(v)$ is continuous.

Fix a Scott-open $V$ and call $v$ bad if $x(v)\notin V$. A limit
$v$ of bad parameters with one fixed array is bad. Otherwise, every
finite $F$ disjoint from $\uparrow x(v)$ can be avoided by the upper
set of a bad point. Match the membership bits on $F$ and avoid the
finitely many bad parameters whose own points lie in $F$, possible
by injectivity. Apply the same-height assertion with $z'=x(v)$ and
$Y$ the bad points of this fixed array. They all have the same rank
as $z'$, so take any later rank. At height $s$ we need only those
two ranks, and elsewhere the common array suffices.

Now take an arbitrary limit $v=(g,E)$ of bad parameters and fix
a finite set of membership bits to match. Choose an ultrafilter of
bad parameters converging to $v$. For each $i=(q,j,k)$ put
$$
l_i=B(u(s)-p(s),w_i)-1.
$$
Choose bad parameters $v_n=(g_n,E_n)$ matching the prescribed bits,
and for all $i$ with $l_i\le n$ matching both $g_i$ and the
ultrafilter value of $\Gamma(b(g_n),j,k)$ at that coordinate.
Only finitely many requirements are imposed at each step.

Take a limit $v'$ along a free ultrafilter on the sequence.
It has array $g$ and matches the prescribed bits. We claim it is bad.
Otherwise apply the same-height assertion to $x(v')$ and
$Y=\{x(v_n):n\in\mathbb N\}$. Finite avoidance follows as before.
Choose a rank later than all these points. At each coordinate
$i$ the first $l_i$ terms cost at most $l_i B(p(s),w_i)$ letters.
For $q\ne s$ the remaining terms and the limit use just $g_i$.
At $q=s$ the remaining terms have identical marker entries.
Together with the limit and the new rank this costs at most
$3B(\epsilon,w_i)\le B(p(s),w_i)$. In either case the total fits since
$$
(l_i+1)B(p(s),w_i)\le B(u(s),w_i).
$$
The assertion would force $V$ to meet $Y$, a contradiction.
As we can thus match any finite set of bits by a bad parameter
of array $g$, the fixed-array argument gives that $v$ is bad.
This proves continuity.

### Compact neighbourhoods

Use the height $s$ found by approaching $z$ from below.
The compact set of parameters bad for $U$ is covered by the open
conditions $w\in E$ for $w\notin\uparrow z$. Take a finite subcover
indexed by $F$. Parameters avoiding $F$ in their strict upper sets
form a compact set, so their points have compact image in $U$.
Its upward closure is still compact and contained in $U$.
It contains $W(s,F)$ since for each $y\in W(s,F)$ we may prescribe
$E=\uparrow y$. $\blacksquare$
