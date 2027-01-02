---
name: 'Under CH all local $\alpha$-profiles occur in spectral $B$-spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, b-space, scott, t0, compact, coherent, has-focal-point, d-space, well-filtered, sober, spectral]
axioms: [ch]
status: lean
lean: TopologyByExample.Alpha.SpectralModel.local_model_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Fix a point $x$ of a space $X$. There are an almost disjoint
family $\mathcal A$ on $\mathbb N$ and a family of subsets
$(T_i)_{i<\omega_1}$ of the [one-point compactification](../operators/one-point-compactification.md)
$K$ of its [Ψ-space](../families/psi-spaces/index.md)
with the following properties.

The [spectral construction](alpha-spectral-model.md) for these
subsets gives a [spectral](../properties/spectral.md)
[T₀](../properties/t0.md) [$B$-space](../properties/b-space.md)
$Y$ with a [focal point](../properties/has-focal-point.md)
and the [Scott topology](../properties/scott.md).
It is [compact](../properties/compact.md),
[coherent](../properties/coherent.md), [sober](../properties/sober.md),
[well-filtered](../properties/well-filtered.md) and
a [$d$-space](../properties/d-space.md). The associated map embeds
$K$ as precisely the maximal points of $Y$ in the
[specialisation order](../glossary/specialisation-preorder.md).

For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), $Y$ has the property exactly
when its selection condition holds at $x$.

## Proof

Use the [countable representation](alpha-countable-profile.md) to
obtain a topology on $\mathbb N$ with all points other than $a$
isolated and the required global properties. At $a$ the local
selection conditions therefore give exactly those properties.

As in the [compactified Ψ-space test](alpha-compact-psi-test.md),
choose a maximal almost disjoint family $\mathcal A$ among the
infinite sets missing some neighbourhood of $a$. A set converges
to $a$ precisely when it meets every member of $\mathcal A$ in a
finite set. Indeed, an infinite part missing a neighbourhood and
meeting each member finitely would contradict maximality.
By [convergence to infinity](compact-psi-convergence.md) and the
[injection criterion](alpha-injection-test.md), the compactified
Ψ-space $K$ of $\mathcal A$ has the required global properties.
Here every point except infinity has a countable base.

Use as tests in $K$ all singletons of natural numbers and the
branches $A\cup\{p_A\}$, where $p_A$ is the point added for
$A\in\mathcal A$. The branches are open convergent sequences with
their limits. They are clopen in $K$ since they are compact and
the Ψ-space is Hausdorff by almost disjointness. The singletons
are clopen as well. These tests separate points, including infinity,
which lies in none of them.

There are at most continuum many tests, so by CH they can be
indexed by $\omega_1$ with repetitions. Apply the
[spectral representation](alpha-spectral-model.md) to $K$.
$\blacksquare$

By [choosing a point representing the global profile](alpha-profile-point.md),
one can therefore match the five global properties of any nonempty
space under the same hypothesis.
