---
name: A prescribed compact factor of a star-compact space’s Stone–Čech compactification
kind: general
concerns: {properties: [countable-sets-closed, star-compact, tychonoff-space, strongly-zero-dimensional, zero-dimensional]}
status: lean
lean: TopologyByExample.StarUltrafilters.compact_image_with_beta
---
## Statement

Let $K$ be nonempty compact Hausdorff and let $\kappa\ge |K|$
be uncountable and regular. Put $\lambda=2^{2^\kappa}$ and $\mu=2^\lambda$.
There is a Tychonoff star-compact space $X$ with all countable sets closed
and a continuous open surjection $f:X\to K$ such that

* $\beta X\cong K\times 2^\mu$ with $f$ extending to the first projection,
* the inverse image of each closed subset of $K$ is star-compact,
* $X$ is strongly zero-dimensional exactly when $K$ is zero-dimensional,
* $|X|=\mu$, and every nonempty intersection of at most $\lambda$ open
  sets has size $\mu$.

## Proof

Take the [open map from the space of good ultrafilters](compact-open-image-star-compact-weak-p.md)
at this choice of $\kappa$. Its inducing map has codomain $K\times 2^J$,
where $|J|=\mu^\kappa\cdot\mu=\mu$. Every projection retaining $K$ and
at most $\lambda$ Boolean coordinates is onto, and $|K|\le\lambda$.
The [compactification theorem](boolean-full-projection-stone-cech.md)
therefore identifies the inducing map with the Stone–Čech map, and
[dimension reflection](boolean-full-projection-dimension.md) gives
the stated equivalence. Finally apply the [intersection bound](good-ultrafilter-large-intersections.md). $\blacksquare$
