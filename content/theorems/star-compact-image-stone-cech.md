---
name: Every nonempty compact Hausdorff space is a factor of the Stone–Čech compactification of a star-compact weak P-space
kind: general
concerns: {properties: [countable-sets-closed, star-compact, tychonoff-space, strongly-zero-dimensional, zero-dimensional]}
status: lean
lean: TopologyByExample.StarUltrafilters.compact_image_with_beta
---
## Statement

Let $K$ be a nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space and let $\kappa\ge |K|$
be uncountable and regular. Put $\lambda=2^{2^\kappa}$ and $\mu=2^\lambda$.
There is a [Tychonoff](../properties/tychonoff-space.md)
[star-compact](../properties/star-compact.md) space $X$ with
[all countable sets closed](../properties/countable-sets-closed.md)
and a continuous open surjection $f:X\to K$ such that

* there is a homeomorphism from the
  [Stone–Čech compactification](../glossary/stone-cech-compactification.md)
  $\beta X$ onto $K\times 2^\mu$ whose first coordinate extends $f$,
* the inverse image of each closed subset of $K$ is star-compact,
* $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
  exactly when $K$ is [zero-dimensional](../properties/zero-dimensional.md),
* $|X|=\mu$, and every nonempty intersection of at most $\lambda$ open
  sets has size $\mu$.

## Proof

Take the [open map from the space of good ultrafilters](compact-open-image-star-compact-weak-p.md)
at this choice of $\kappa$. Its inducing map has codomain $K\times 2^J$,
where $|J|=\mu^\kappa\cdot\mu=\mu$. It has
[full projections up to $\lambda$](boolean-full-projection-extension.md),
and $|K|\le\lambda$.
The [compactification theorem](boolean-full-projection-stone-cech.md)
therefore identifies the inducing map with the Stone–Čech map, and
[dimension reflection](boolean-full-projection-dimension.md) gives
the stated equivalence. Finally apply the [intersection bound](good-ultrafilter-large-intersections.md). $\blacksquare$
