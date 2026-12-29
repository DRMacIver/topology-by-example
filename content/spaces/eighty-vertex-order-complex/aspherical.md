---
value: true
status: lean
lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.aspherical
---
Let $\widetilde M$ be the universal cover. The
[fundamental group](finite-fundamental-group.md) $G$ has an infinite
central cyclic subgroup $\langle z\rangle$ of infinite index. We first
show that any function $f$ on $G$ for which
$$
\{g:f(g)\ne f(gh)\}
$$
is finite for every $h\in G$ is constant off a finite set.

For $h=z$ only finitely many cosets meet the exceptional set.
On every other coset $f$ is constant. Choose one such coset.
Right translation takes it to any prescribed coset since $z$ is
central. Comparing values under that translation shows that all
but finitely many points of the target coset have the chosen
constant value. Only the finitely many exceptional cosets could
contribute any exceptions at all. This proves the assertion.

The [link reductions](locally-n-euclidean.md) express each vertex
link as an iterated edge subdivision of an octahedral sphere.
Thus the lifted triangulation has a dual cell decomposition, with
a dual edge across each triangle and a dual polygon around each
edge. Orient the tetrahedra coherently, as is possible on a simply
connected manifold.

Take a finite integral two-cycle. Use its coefficients as differences
along the dual edges, orienting each crossing by the corresponding
incidence sign. Around a dual polygon the sum is zero by the cycle
condition at the edge. Since $\widetilde M$ is simply connected,
integration along dual paths gives an integer potential on tetrahedra
whose boundary differences are the prescribed coefficients.

The potential is constant off a finite set. Indeed, fix one tetrahedron
$T$ and let $f(g)$ be the value at $gT$. For any $h$ choose a dual
path from $T$ to $hT$. Only finitely many of its translates can
cross the finite support of the cycle. Apply the assertion above to
$f$, then use paths from $T$ to representatives of the finitely many
other orbits to obtain the same constant on each orbit up to finitely
many exceptions. Subtract the constant. The resulting potential is a
finite three-chain bounding the given cycle.

A three-cycle must have constant coefficients on all oriented
tetrahedra and hence vanish, since there are infinitely many of them.
The cover has no higher cells, and simple connectivity gives vanishing
first homology. It is therefore simply connected and acyclic. The
Hurewicz theorem gives vanishing of all higher homotopy groups, and
these agree with those of $M$. $\blacksquare$
