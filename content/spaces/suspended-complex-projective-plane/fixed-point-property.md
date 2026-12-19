---
value: true
status: lean
lean: TopologyByExample.CWPower.negative_fixed
---
Let $X$ be the suspension of the [complex projective plane](../complex-projective-plane/index.md)
$P$. We show that every continuous self-map $f$ of $X$ has odd Lefschetz number.

The [cells of $P$](../complex-projective-plane/cw-complex.md) have dimensions $0,2,4$.
Removing either pole of $X$ leaves a contractible open cone. Their intersection retracts by
deformation to $P$, so Mayer–Vietoris shifts reduced homology up one degree. Thus $X$ has
infinite cyclic integral homology in degrees $0,3,5$ and zero elsewhere. Write $r,s$ for
the multipliers of $f$ in degrees $3,5$. They are also the rational multipliers, by clearing
denominators in cycles. The *Lefschetz number*, the alternating sum of the rational homology
traces, is $1-r-s$. In particular the Euler characteristic is $-1$.

*The square on the plane.* Work over $\mathbb F_2$. A *cochain* is a linear functional on
singular chains of a given degree. Its coboundary $\delta$ evaluates it on boundaries.
Cocycles are cochains with zero coboundary. They represent the same cohomology class
when their sum is a coboundary. Over a field cohomology is dual to homology, since
functionals on cycles and on boundaries extend to all chains of the same degree.

Let $a$ represent the nonzero class in $H^2(P;\mathbb F_2)$. On the projective line
$L\cong S^2$, multiplication of linear forms gives a continuous symmetric map
$$
\mu([x:y],[u:v])=[xu:xv+yu:yv]\quad\text{from }L\times L\text{ to }P.
$$
For $o=[0:1]$, the map $i(x)=\mu(x,o)$ includes a projective line, so induces an
isomorphism in second homology by the four-cell attachment. Take a two-cycle $z$ in $L$ with
$(i^*a)(z)=1$. We may move all its vertices to $o$ by a map homotopic to the identity.
In a plane chart containing these finitely many points and $o$, contract towards $o$
with a continuous time factor equal to one at the vertices and zero outside a large disc.

For each ordered pair of triangles in $z$ take the three four-simplices
$A=1122$, $B=1212$, $C=1221$. Each letter advances the indicated coordinate one step
in the grid of vertex indices starting at $(0,0)$. Extend affinely into the product of
standard triangles, then apply the pair of singular triangles and $\mu$.
Their sum over all pairs is a cycle. With subscripts deleting vertices from zero and a
prime interchanging inputs, $A_2=B_2$, $B_3=C_3$ and $B_1=C'_1$. The remaining triples
$(A_0,A_1,C_4)$, $(C'_0,A_3,A_4)$ and $(B'_0,C_2,B_4)$ use the words $122,112,121$
respectively. The first triple runs through the three faces of the first input and each
other triple through those of the second. They sum to zero since $\partial z=0$.

The *cup square* $a\smile a$ evaluates on a four-simplex as the product of $a$ on its
first and last triangles. The $A$ terms contribute $(i^*a)(z)^2=1$. The $B,C$ terms
have equal first triangles. Their last triangles are $12,21$ on a pair of edges.
Fixing the second edge, evaluation of $a$ on this pair of triangles gives a one-cocycle
in the first edge. Indeed, apply $\delta a=0$ to the three tetrahedra $112,121,211$
over a triangle times the fixed edge. Interior faces cancel and the two ends agree,
since both endpoints are $o$. The remaining faces give the asserted cocycle identity.
As $H_1(L;\mathbb F_2)=0$, the one-cocycle vanishes on each edge from $o$ to $o$.
Thus the $B,C$ terms cancel and $[a\smile a]\ne0$.

*The square on the suspension.* For cochains $u,v$ of positive degrees $p,q$, their *cup product*
uses the first $p+1$ and last $q+1$ vertices. Their *cup-one product* on a simplex of
dimension $p+q-1$ is
$$
\sum_{j=0}^{p-1} u[0,\dots,j,j+q,\dots,p+q-1]\,v[j,\dots,j+q],
$$
where brackets select faces. Summing over omitted vertices gives
$$
\delta(u\smile_1 v)=\delta u\smile_1 v+u\smile_1\delta v+u\smile v+v\smile u.
$$
Omissions outside and inside the interval for $v$ give the first two terms apart from
endpoint omissions. These pair by extending the interval one place left or right, leaving
the two ordinary products at the extremes.

For a three-cocycle $c$ put $Q(c)=c\smile_1 c$. This is a cocycle and commutes with
pullback. For a two-cochain $b$ put $D(b)=b\smile_1\delta b+b\smile b$. The formula
and the ordinary product rule give $\delta D(b)=Q(\delta b)$.

Suppose $[c]\ne0$. Choose $b,d$ on the two open cones with coboundary $c$ there.
On the overlap $b+d$ represents a nonzero class. Indeed, subdivide a cycle detecting
$c$ into two chains, one in each cone. On their common boundary $b+d$ takes the
value of $c$ on the cycle. Since $\delta b=\delta d$ on the overlap,
$$
D(b)+D(d)+(b+d)\smile(b+d)=\delta((b+d)\smile_1 d).
$$
Hence $D(b)+D(d)$ represents the nonzero square just computed on the plane.
If $Q(c)$ were a coboundary, adding a global primitive to $D(b),D(d)$ on their
respective cones would give two cocycles. Each would be a coboundary by contractibility,
contradicting the nonzero class of their sum on the overlap.

*Parity.* In degrees $3,5$ every mod-two cycle lifts to an integral cycle. An integral
lift $t$ of its chain has $\partial t=2u$ for a cycle $u$. The preceding homology
group vanishes, so $u=\partial v$ and $t-2v$ works. Thus $f^*$ acts on mod-two
cohomology by the reductions of $r,s$. For $[c]\ne0$ the class of
$f^*Q(c)=Q(f^*c)$ vanishes exactly when $s$ is even, and also exactly when $r$ is
even. Hence $1-r-s$ is odd. The Lefschetz fixed-point theorem on the
[finite CW-complex](cw-complex.md) $X$ gives a fixed point. $\blacksquare$
