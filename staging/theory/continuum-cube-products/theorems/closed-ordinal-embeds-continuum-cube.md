---
name: The closed first uncountable ordinal embeds in the continuum cube
kind: general
status: lean
lean: TopologyByExample.ContinuumCubeProducts.exists_isClosedEmbedding_ordinal
concerns:
  spaces: [omega-one-plus-one, continuum-cube]
---
## Statement

The ordinal interval $[0,\omega_1]$ embeds as a closed subspace of the continuum cube $I^I$.

## Proof

Every initial interval $[0,\alpha]$ in $[0,\omega_1]$ is clopen. For
$\alpha<\omega_1$ it equals $[0,\alpha+1)$, which is open, and the case
$\alpha=\omega_1$ is the whole space. All these intervals are closed.
Their indicator functions are therefore continuous maps to $I$, and they
separate points: if $x<y$, the indicator of $[0,x]$ takes different values at
$x$ and $y$.

There are $\aleph_1\leq\mathfrak c$ ordinal bounds. Choose a surjection from
$I$ onto this set of bounds and repeat coordinates accordingly. The combined
indicator map is a continuous injection into $I^I$. Its domain is compact and
its codomain Hausdorff, so it is a closed embedding. $\blacksquare$
