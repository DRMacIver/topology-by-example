---
name: 'Torsion-free homology of H-spaces in dimension at most one with compact point closures'
kind: implication
hypotheses: [compact-point-closures, dim-at-most-one, path-connected, h-space, semilocally-contractible, finitely-generated-homology]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CompactPointClosures.torsionFree_hSpace
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
its homology is [torsion-free](../properties/torsion-free-homology.md).

## Proof

The images of finite families of simplices in a fixed degree admit
[refinements of multiplicity at most two](compact-point-closures-simplex-refinement.md).
Thus over any field at most
[one positive degree](h-space-one-positive-degree.md) can contribute to homology.

The zeroth integral homology is free. If a higher group $H_n(X;\mathbb Z)$
has torsion, it contains an element of prime order $p$. Multiplication
by $p$ on this group cannot be surjective, since a surjective endomorphism
of a finitely generated abelian group is injective. Both the kernel
and cokernel are therefore nonzero. The
[coefficient formula](homology-modulo-integer-two-degrees.md) gives
nonzero homology over $\mathbb F_p$ in degrees $n+1$ and $n$,
a contradiction. $\blacksquare$
