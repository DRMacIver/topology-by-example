---
name: 'Finite and compact deletions in cofinite mapping tori'
kind: general
concerns:
  properties: [countable-closed-pseudocharacter, countably-paracompact, nowhere-locally-compact, strongly-connected]
status: lean
lean: TopologyByExample.CofiniteTorus.not_countablyParacompact_off_finite
---
## Statement

In the [cofinite mapping torus](cofinite-mapping-torus.md)
$T(g,C)$ suppose $X$ is
[nowhere locally compact](../properties/nowhere-locally-compact.md)
and has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).
Deleting any nonempty finite set destroys
[countable paracompactness](../properties/countably-paracompact.md).
After the deletion the space remains nowhere locally compact and
all continuous Hausdorff-valued maps extend uniquely.

## Proof

More generally, let $K$ be compact. The projection of $q^{-1}K$
onto $X$ is compact since $q$ is closed with finite fibres. Thus
this projection has empty interior. Away from it, every vertical
section survives in full.

For a nonempty finite $K$, some section loses a point but each
section retains infinitely many. Hence the
[paracompactness test](cofinite-mapping-torus-paracompact-subspaces.md)
rules out countable paracompactness. The
[extension criterion](cofinite-mapping-torus-extension.md) applies
since the surviving vertices have dense labels.

Finally, $q^{-1}(T(g,C)\setminus K)$ has dense vertical sections,
so [projects openly](dense-vertical-sections-hyperconnected.md)
onto $X$. First this preimage and then its closed finite-to-one
image are [nowhere locally compact](proper-image-nowhere-locally-compact.md). $\blacksquare$
