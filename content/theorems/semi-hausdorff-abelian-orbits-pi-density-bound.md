---
name: Counting translates of local $\pi$-bases in semi-Hausdorff spaces
kind: implication
hypotheses: [semi-hausdorff, abelian-homeomorphism-group, finitely-many-orbits, countable-pi-character, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.OrbitRestrictions.semi_pi
---
## Statement

Let $X$ be [semi-Hausdorff](../properties/semi-hausdorff.md) with
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
If the [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

If $X$ is empty the bound holds. Otherwise take a dense set $D$ of size
at most $\mathfrak c$ and choose one representative of each orbit.
List the members of countable local $\pi$-bases at the representatives
in one sequence $(B_n)$, repeating sets as needed. For every
homeomorphism $f$ choose $d_n(f)\in D\cap f[B_n]$.

Suppose $f$ and $g$ give equal sequences. For every nonempty open
$U$, some homeomorphism $t$ takes a representative into $U$.
Then $t^{-1}[U]$ contains some $B_n$. By commutativity, $t(d_n(f))$
belongs to both $f[U]$ and $g[U]$.

For any regular open set $V$ we have $g[f^{-1}[V]]\subseteq\overline V$.
Otherwise $f^{-1}[V]\cap g^{-1}[X\setminus\overline V]$ would be
a nonempty open set with disjoint images. Since $g[f^{-1}[V]]$ is
open it lies in $\operatorname{int}\overline V=V$. Thus every
regular open set containing $f(x)$ contains $g(x)$, which forces
$f(x)=g(x)$ by semi-Hausdorffness.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences,
hence at most that many homeomorphisms. Their images of the finitely
many representatives exhaust $X$. $\blacksquare$
