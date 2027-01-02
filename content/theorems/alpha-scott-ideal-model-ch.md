---
name: 'Under CH all local $\alpha$-profiles occur in noncoherent sober $B$-spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, b-space, scott, t0, compact, coherent, has-focal-point, d-space, well-filtered, sober]
axioms: [ch]
status: lean
lean: TopologyByExample.Alpha.ScottLadder.local_model_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Fix a point $x$ of any space $X$. There is a family of subsets of
$\mathbb N$ indexed by $\omega_1$ for which the
[space of ideals with isolated points](alpha-scott-ideal-model.md)
is a [compact](../properties/compact.md)
[T₀](../properties/t0.md) [$B$-space](../properties/b-space.md)
with a [focal point](../properties/has-focal-point.md) and the
[Scott topology](../properties/scott.md).
It is a [$d$-space](../properties/d-space.md),
[well-filtered](../properties/well-filtered.md) and
[sober](../properties/sober.md), and fails
[coherence](../properties/coherent.md).
The principal ideals of $(\emptyset,1)$ and $(\{0\},1)$ have no
least upper bound in the
[specialisation order](../glossary/specialisation-preorder.md).
Every point except possibly the ideal of all stages has a countable
neighbourhood base.

The global properties among [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md) are exactly the ones whose
selection condition holds at $x$.

## Proof

The [countable representation](alpha-countable-profile.md) gives
a topology on $\mathbb N$ with a point $a$ such that all other points
are isolated and the global properties are precisely the required
ones. Thus the local conditions at $a$ are the required ones too.

By CH enumerate all subsets of $\mathbb N$ as $(U_i)_{i<\omega_1}$.
Set $V_i=U_i$ when $U_i$ is a neighbourhood of $a$, and
$V_i=\mathbb N$ otherwise. The $V_i$ form a neighbourhood base at $a$,
so the [ideal construction](alpha-scott-ideal-model.md) applies.
$\blacksquare$

The [spectral version](alpha-spectral-model-ch.md) gives coherence
with the same five properties.
