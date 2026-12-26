---
name: The continuum hypothesis and compact first countable extensions
kind: general
status: lean
lean: TopologyByExample.Nyikos.compact_tfae
concerns:
  properties: [compact, first-countable, t2, tychonoff-space, normal-hausdorff, locally-compact, separable]
  spaces: [franklin-rajagopalan-initial, omega-one]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Theorem 3.1"}
---
## Statement

The following are equivalent.

1. The [continuum hypothesis](../axioms/ch.md) holds.
2. Every [first countable](../properties/first-countable.md)
   [Tychonoff](../properties/tychonoff-space.md) space of
   [weight](nyikos-weight.md) less than $\mathfrak c$ embeds in a
   compact first countable Hausdorff space.
3. Every [separable](../properties/separable.md), first countable,
   [locally compact](../properties/locally-compact.md)
   [normal Hausdorff](../properties/normal-hausdorff.md) space of
   cardinality less than $\mathfrak c$ embeds in a compact first
   countable Hausdorff space.

## Proof

*From the continuum hypothesis to the weight assertion.* The weight
bound gives a countable base $\mathcal B$ for $X$. For each pair
$U,V$ in $\mathcal B$ choose a continuous function $f:X\to[0,1]$
equal to $1$ on $U$ and to $0$ off $V$, whenever such a function
exists. Given $x\in V$, [complete regularity](../properties/completely-regular.md)
gives a continuous $g:X\to[0,1]$ with $g(x)=1$ and $g=0$ off $V$.
Then $\min(1,2g)$ works for $V$ and any basic neighbourhood $U$
of $x$ inside $\{g>1/2\}$.

The evaluation map into the product of one copy of $[0,1]$ per
chosen function is an embedding. The sets $\{f>0\}$ refine all
neighbourhoods, hence recover the topology and separate points.
The countable product is compact, first countable and Hausdorff.
This also covers the empty space.

*From weight to cardinality.* A first countable space of cardinality
below $\mathfrak c$ has [weight below $\mathfrak c$](nyikos-weight.md)
by taking $\kappa=\max\{\aleph_0,|X|\}$. Hausdorff spaces have
[closed singletons](t2-implies-t1.md), so they satisfy the
[R₀ axiom](t1-implies-r0.md). Normality then gives
[complete regularity](normal-r0-implies-completely-regular.md)
and the space is Tychonoff.

*From the cardinality assertion to the continuum hypothesis.* Suppose
$\aleph_1<\mathfrak c$. The [initial part of the Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md)
has [cardinality $\aleph_1$](../spaces/franklin-rajagopalan-initial/results/cardinality.md).
It is [separable](../spaces/franklin-rajagopalan-initial/separable.md),
[first countable](../spaces/franklin-rajagopalan-initial/first-countable.md),
[normal](../spaces/franklin-rajagopalan-initial/normal.md) and
[Hausdorff](../spaces/franklin-rajagopalan-initial/t2.md). Each point has
[a compact neighbourhood](../spaces/franklin-rajagopalan-initial/weakly-locally-compact.md),
which gives [regularity](t2-weakly-locally-compact-implies-regular.md)
and then [local compactness](regular-weakly-locally-compact-implies-locally-compact.md).

An embedding as in the third assertion would embed its
[copy of $\omega_1$](../spaces/franklin-rajagopalan-initial/results/indices-closed-copy-of-omega-one.md)
in a compact first countable Hausdorff space. Every sequence of
countable ordinals has a convergent subsequence. Indeed, repeatedly
choose the least ordinal in the remaining tail, then pass beyond
a term attaining it. The resulting nondecreasing subsequence tends
to its supremum, still a countable ordinal. The embedded copy must
be closed. Every point in its closure is the limit of a sequence in
it by first countability, and the convergent subsequence has that
same limit by Hausdorffness. This would make $\omega_1$ compact,
contrary to [its noncompactness](../spaces/omega-one/compact.md).
$\blacksquare$
