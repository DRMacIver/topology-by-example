---
name: Triangulating a quotient by order automorphisms
kind: general
concerns: {properties: [cw-complex, compact, t2]}
status: lean
lean: TopologyByExample.McCord.Realization.Face.Orbit.homeomorph
---
## Statement

Let $G$ be a subgroup of the order automorphism group of a finite
partially ordered set $P$. Take the $G$-orbits of nonempty chains in $P$,
ordering them by inclusion up to translation. Thus $[A]\le[B]$ if
$A\subseteq gB$ for some $g\in G$. Denote this order by $Q$.

If $f:|P|\to Y$ is a continuous surjection to a Hausdorff space whose
fibres are exactly the $G$-orbits, then $|Q|$ is homeomorphic to $Y$.

## Proof

Inclusions in both directions force equal cardinalities, hence equality
up to translation. Composition gives transitivity. Write $\pi:F(P)\to Q$
for the projection from the [face order](order-complex-subdivision.md).
On the principal lower set of a face $B$, $\pi$ maps bijectively onto
the principal lower set of $[B]$. Existence of a representative in $B$
follows from the definition. For uniqueness, two vertices in the same
orbit have equally many predecessors. If both lie in the chain $B$,
they must coincide. Thus two subfaces of $B$ in the same orbit agree
vertex by vertex. Applying existence again to each subface shows that
the inverse on the lower set preserves order.

Lift a point of $|Q|$ by choosing a representative of the greatest
vertex of its support. This determines the smaller vertices uniquely,
and the lifted weights are their original weights. All the possible
lifts therefore form one orbit. Consequently $|\pi|$ is onto and
its fibres are precisely the orbits in $|F(P)|$.

The subdivision homeomorphism commutes with the action, since
relabeling a face relabels its barycentre. The composite of inverse
subdivision with $|\pi|$ has the same fibres as $f$. Both are
quotient maps by compactness and Hausdorffness, giving the desired
homeomorphism. $\blacksquare$
