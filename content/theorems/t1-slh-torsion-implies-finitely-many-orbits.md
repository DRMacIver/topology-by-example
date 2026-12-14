---
name: Strongly locally homogeneous T₁ spaces with a torsion homeomorphism group have finitely many orbits
kind: implication
hypotheses: [t1, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.finitelyManyOrbits_of_slh_torsion
---
## Statement

Every [T₁](../properties/t1.md) [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) has
[finitely many orbits](../properties/finitely-many-orbits.md) under its homeomorphism group.

## Proof

Strong local homogeneity makes every orbit open; the orbits partition the space, so each orbit is also closed.

*A non-isolated point $x$ and any $n$ admit a homeomorphism $f$ with $f^i(x) \ne x$ for $1 \le i \le n$.* By induction on $n$, starting from the identity. Given $f$ for $n$ with $f^{n+1}(x) = x$, the points $f(x), \dots, f^n(x)$ differ from $x$, and since the space is T₁ some open $W \ni x$ contains none of them. Strong local homogeneity gives an open $U$ with $x \in U \subseteq W$ such that any point of $U$ is carried to any other by a homeomorphism fixing every point outside $U$. As $x$ is not isolated, there are $y \in U$ with $y \ne x$ and such a homeomorphism $k$ with $k(x) = y$. Then $k \circ f$ agrees with $f$ at $f(x), \dots, f^n(x)$, which lie outside $U$, so its first $n$ iterates at $x$ are those of $f$, and $(k \circ f)^{n+1}(x) = k(x) = y \ne x$.

Suppose there are infinitely many orbits, and assign a different orbit $O_n$ with a representative $x_n$ to each positive integer $n$. Let $f_n$ be a homeomorphism with $f_n^i(x_n) \ne x_n$ for $1 \le i \le n$ if $x_n$ is not isolated, and the identity otherwise. Every homeomorphism maps each orbit onto itself, and the orbits are clopen, so the map equal to $f_n$ on $O_n$ for each $n$ and the identity on the other orbits is a homeomorphism. If it had period $m \ge 1$, then $x_m$ and $x_{m+1}$ would both have to be isolated. But in a T₁ space two isolated points are interchanged by the homeomorphism that swaps them and fixes everything else, so they would lie in the same orbit, a contradiction. $\blacksquare$
