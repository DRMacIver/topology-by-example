---
name: Open orbits and an abelian compact-open topological homeomorphism group imply R₀
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, compact-open-homeo-group]
conclusion: r0
status: lean
lean: TopologyByExample.r0Space_of_openOrbits_abelian_compactOpenHomeoGroup
---
## Statement

If a space has [open orbits](../properties/open-orbits.md) and its
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md),
then the space is [R₀](../properties/r0.md).

## Proof

Write $x\le y$ when every open neighbourhood of $x$ contains $y$.
Suppose $x\le y$. The orbit $O$ of $x$ is open, so $y\in O$.
Choose a homeomorphism $g$ taking $x$ to $y$. For every $z\in O$
write $z=h(x)$ for a homeomorphism $h$. Then
$$
z=h(x)\le h(y)=h(g(x))=g(h(x))=g(z).
$$

Since the other orbits are open as well, $O$ is clopen. The map $f$
equal to $g$ on $O$ and the identity elsewhere is a homeomorphism,
and $z\le f(z)$ everywhere. Thus every compact-open neighbourhood of
the identity contains $f$. Indeed if an open set contains a compact
set $K$, it contains $f[K]$ as well.

Continuity of inversion gives the same conclusion for $f^{-1}$.
Applying it to the compact singleton $\{y\}$ shows that every open
neighbourhood of $y$ contains $f^{-1}(y)=x$. Hence $y\le x$,
as required. $\blacksquare$
