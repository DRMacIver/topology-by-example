---
name: Compact-open groups and finite factors with distinct class sizes
kind: transfer
operator: product
conditions: [arg2.nonempty, arg2.distinct-class-sizes]
clauses:
  - [~arg1.t0, ~arg1.compact-open-homeo-group, ~arg2.finite, ~arg2.connected, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.ClassSize.compactOpen_prod
lean_proof: "fun _ _ _ _ ↦ by let : ConnectedSpace Y := ⟨inferInstance⟩; exact TopologyByExample.ClassSize.compactOpen_prod c2"
---
## Statement

Suppose $X$ is [T₀](../properties/t0.md) and has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).
Let $Y$ be a nonempty [finite](../properties/finite.md)
[connected](../properties/connected.md) space in which the equivalence
classes of points with identical open neighbourhoods have pairwise
distinct sizes. Then $X\times Y$ also has a compact-open topological
homeomorphism group.

## Proof

Write $y\sim z$ if the two points have identical open neighbourhoods.
The class of $(x,y)$ is $\{x\}\times[y]$. Since a homeomorphism $h$
permutes classes preserving their sizes, it takes $(x,y)$ to a point
equivalent to $(f_y(x),y)$ for some continuous map $f_y:X\to X$.
The same construction for $h^{-1}$ gives an inverse to $f_y$, as
equivalent points have equal first coordinates.

If $y$ specialises to $z$, then $f_y(x)$ specialises to $f_z(x)$.
Applying the same argument to the inverse at $f_z(x)$ shows that
$f_y^{-1}(f_z(x))$ specialises to $x$, giving the reverse specialisation
after applying $f_y$. Thus $f_y=f_z$. In a finite space each point has
a least neighbourhood, so a function constant along specialisations is
locally constant. By connectedness all $f_y$ agree with a single $f$.

The assignment $h\mapsto f$ is continuous in the compact-open topologies
by restriction to one layer and projection. The lift $f\mapsto f\times
\mathrm{id}_Y$ is also [continuous](product-compact-open-homeo-group-second-factor.md)
by the same result with the factors exchanged.
The assignment respects composition and inversion. For either operation
we may thus compute the answer continuously up to pointwise equivalence
by performing it on $X$ and lifting. Equivalent maps satisfy exactly the
same compact-open conditions, giving continuity of both operations. $\blacksquare$
