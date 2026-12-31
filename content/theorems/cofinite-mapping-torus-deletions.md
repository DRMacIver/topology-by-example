---
name: 'Deleting a nonempty finite set from a cofinite mapping torus destroys countable paracompactness'
kind: general
concerns:
  properties: [countable-closed-pseudocharacter, countably-paracompact, nowhere-locally-compact, strongly-connected]
status: lean
lean: TopologyByExample.CofiniteTorus.finite_deletion

---
## Statement

In the [cofinite mapping torus](cofinite-mapping-torus.md)
$T(g,C)$ suppose $X$ is
[nowhere locally compact](../properties/nowhere-locally-compact.md)
and has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).
Then the complement of any nonempty finite subset is nowhere locally
compact but not
[countably paracompact](../properties/countably-paracompact.md), and every
continuous map from it to a [Hausdorff](../properties/t2.md) space extends
uniquely to a continuous map on $T(g,C)$.

## Proof

Let $K$ be a compact subset of $T(g,C)$. The projection of $q^{-1}K$
onto $X$ is compact since $q$ is closed with finite fibres. Thus
this projection has empty interior. Away from it, every vertical
section survives in full.

For a nonempty finite $K$, some section loses a point but each
section retains infinitely many. Hence the
[paracompactness test](cofinite-mapping-torus-paracompact-subspaces.md)
rules out countable paracompactness. The
[extension criterion](cofinite-mapping-torus-extension.md) applies
since $q(x,a)$ survives for a dense set of $x$.

Finally, $q^{-1}(T(g,C)\setminus K)$ has dense vertical sections,
so [projects openly](dense-vertical-sections-hyperconnected.md)
onto $X$. First this preimage and then its closed finite-to-one
image are [nowhere locally compact](proper-image-nowhere-locally-compact.md). $\blacksquare$
