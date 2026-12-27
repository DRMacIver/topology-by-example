# Transitive norms and weak-ball extensions

The modules in [Rotation](../../../lean/TopologyByExample/Theorems/Banach/Rotation/)
prove the following criterion. Let the sphere of a separable reflexive
real Banach space be transitive under its surjective linear isometries.
Then the following are equivalent.

1. The norm comes from an inner product.
2. Every bounded continuous function on the unit sphere, right uniformly
   continuous for the strong action of the isometry group, extends to a
   continuous function on the weak closed unit ball.
3. For every point of the ambient space, its distance function on the
   sphere admits such an extension.

The [catalogue application](../../../lean/TopologyByExample/OpenProblems/Resolved/ReflexiveRotation.lean)
gives the equivalence of TBE-OP-4950 with the reflexive case of Mazur's
rotation problem. Neither universal statement is resolved by this argument.
A dense orbit alone does not give the extension property, as shown by the
[periodic sequence example](../../../lean/TopologyByExample/OpenProblems/Resolved/AlmostTransitiveSphere.lean)
for TBE-OP-4949.

## From an inner product to extensions

In finite dimension the topologies agree and Tietze extension suffices.
In infinite dimension take a finite set of test vectors whose pointwise
stabilizer changes the function by less than a given tolerance. Let
$P$ be projection onto their span and choose a unit vector $u$ orthogonal
to it. A continuous map from the weak ball to the norm sphere is

$$x \longmapsto P x + (1-\|P x\|^2)^{1/2}u.$$

At each sphere point a reflection fixing the test vectors carries it to
this representative. Composing with the function gives weakly continuous
uniform approximants on the sphere. The sphere is weakly dense in the
ball, since one can match finitely many linear measurements while moving
along their common kernel up to the sphere. Consequently these approximants
extend the function in the limit. This direction requires neither
separability nor completeness. Distances are among the test functions for
the second condition by the reverse triangle inequality.

## From extensions to an asymptotic sum

Finite-dimensional transitive norms come from inner products by averaging
the square of a nonzero linear functional over the compact isometry group.
Hence suppose the dimension is infinite. Write $a=\|x\|$. Given any weakly
null net of unit vectors $u_i$, set

$$N(a,b) = \lim_i \|x + b u_i\| \qquad (a,b \ge 0).$$

The extension property for distances gives the limit, independent of
the net. Transitivity makes it independent of the choice of $x$.
Normalization gives the same limit for $\|x+z_i\|$ when $z_i$ tends
weakly to zero and $\|z_i\|$ tends to $b$. The case $b=0$ is immediate.
By the triangle inequality $N$ is Lipschitz in both variables and is
positively homogeneous. Weak lower semicontinuity gives $N(a,b)\ge a$.
The extension of the distance to a sphere point shows that weak convergence
on the sphere implies norm convergence there. Thus $N(1,1)>1$, since
otherwise $x+u_i$ for unit $x$, after normalization, would converge in
norm to $x$.

Take the iterated limit of $\|x+b u_i+c u_j\|$, first in $j$, then
in $i$. This gives $N(N(a,b),c)$. The curried filter realizes this limit
as a single net on pairs. The moving sum tends weakly to zero there,
with norms tending to $N(b,c)$. This gives associativity. Now the result
$d(n)$ of combining $n$ units under $N$ is monotone and multiplicative.
Choose $p>0$ so that $d(2)^p=2$. Comparing $n^k$ with the adjacent
powers of two bounds the ratio of $d(n)^{pk}$ to $n^k$ between $1/2$
and $2$ for every $k$ and every positive $n$. Thus $d(n)^p=n$.
Homogeneity and continuity, approximating $a^p,b^p$ by rationals with
a common denominator, give

$$N(a,b)^p=a^p+b^p.$$

## Paired operators

Put $F(x)=\|x\|^p$, $B(x,y)=F(x+y)-F(x)-F(y)$ and
$D(x,y,z)=B(x+y,z)-B(x,z)-B(y,z)$. This last expression is symmetric.
The power sum formula implies weak continuity of $B(x,\cdot)$ on bounded
sets. Indeed, along any weakly converging ultrafilter the norms of the weakly
null remainders have a limit, and the two occurrences of the corresponding
power cancel.

By transitivity and weak density choose a net of rotations sending a unit
vector $v$ weakly to $v/2$. Along a refining ultrafilter take the pointwise
weak limits $T,S$ of these rotations and their inverses. Reflexivity gives
existence and both operators are contractions. Passing to the limit in
the isometry identity gives $B(x,Ty)=B(Sx,y)$. Hence

$$D(x,y,Tz)=D(Sx,Sy,z)=D(TSy,Tz,x)=D(STz,Sx,Sy).$$

Suppose that the parallelogram identity fails. Then $D$ cannot vanish
identically, since otherwise $B$ is additive in each variable, forcing
$F(2x)=4F(x)$, $p=2$ and the parallelogram identity. If $S$ shortened
one nonzero vector in the range of $T$, rotate any third argument into
its direction and apply the displayed identity. This preserves the value
of $D$, contracts the third argument by a fixed factor less than one and
keeps the other arguments bounded. Iteration forces $D=0$ by uniform
continuity of the power on bounded intervals. Thus $\|STz\|=\|Tz\|$.

The third differences separate directions. Indeed, if
$D(x,y,u)=D(x,y,w)$ for every $x,y$, then the function
$t\mapsto F(t+u)-F(t+w)$ is additive up to a constant.
Translating by $-w$ gives $D(x,y,u-w)=0$ for every $x,y$. A nonzero
such direction would imply identical vanishing by transitivity and
homogeneity. Applying separation to the display now gives $TST=T$.
Taking $x=-Ty$ in the identity for $B$ shows that the projection $P=ST$
satisfies

$$F(y)=F(Py)+F(y-Py).$$

This projection is nontrivial since $\|Pv\|=1/2$.

## Why the projection cannot exist

Every projection splitting $F$ as above is contractive, as is its
complement. Splitting permits moving a projection from one slot of $D$
to any other. Moving two projections by way of different slots shows
that $D(x,y,PQz)=D(x,y,QPz)$. Separation gives commutation.

For fixed $z$ consider the set of $x$ for which some $d>0$ satisfies
$\|Rx\|\ge d$ for every splitting projection $R$ with $\|Rz\|\ge1$.
The set is open by contractivity. To see density near $x$, choose $r>0$
small and choose a splitting projection $Q$ with $\|Qx\|<r$ such that
$F(Qz)$ is within $2^{-p}$ of its supremum under this constraint.
Take $t>0$ small and put $y=x-Qx+tQz$. If $\|Rz\|\ge1$ and
$\|Ry\|<\min(r-\|Qx\|,t/2)$, apply $1-Q$ and $Q$ to $Ry$. This gives
$\|R(1-Q)x\|<r-\|Qx\|$ and $\|RQz\|<1/2$. But $Q+R(1-Q)$ is a splitting
projection satisfying the constraint, and increases the value at $z$
by $F(R(1-Q)z)\ge 2^{-p}$. This contradicts the choice of $Q$.

Intersect these dense open sets for a countable dense set of $z$.
Every nonzero projection detects some such $z$ with $\|Rz\|>1$.
By Baire there is a vector killed by no nonzero splitting projection.
Transitivity can move it into the kernel of the nontrivial projection
$P$, so a conjugate of $P$ kills it, a contradiction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
