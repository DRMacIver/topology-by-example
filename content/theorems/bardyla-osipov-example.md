---
name: 'A regular $\kappa$-bounded space admitting only constant maps to all T₁ targets of bounded pseudocharacter'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.exists_infinite_regular_kappaBounded_constant
concerns:
  properties: [regular, t1, finite, omega-bounded, strongly-connected]
  spaces: [bardyla-osipov]
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 3", note: 'For infinite $\kappa$.'}
---
## Statement

For every cardinal $\kappa$ there is an infinite [regular](../properties/regular.md) [T₁](../properties/t1.md) [$\kappa$-bounded](bardyla-osipov-bounded.md) space $X$ such that for every T₁ space $R$ of [pseudocharacter](bardyla-osipov-eventual.md) at most $\max\{\kappa,\aleph_0\}$, every continuous map $X\to R$ is constant.

## Proof

Use the space $B_\kappa$ given by the [deleted plank, Jones chain, finite lists and Wallman extension](bardyla-osipov-constant-maps.md). That theorem proves constancy for all the indicated targets. We verify the remaining properties, writing $\lambda=\max\{\kappa,\aleph_0\}$ and retaining the notation $P,J,a,b,H$ of the construction.

*The plank and the chain.* In both ordinal intervals every set of at most $\lambda$ points below the greatest element is bounded strictly below it, by regularity of the successor cardinals. Hence [the plank is $\lambda$-bounded](bardyla-osipov-plank-bounded.md). Both intervals are [compact](complete-linearly-orderable-implies-compact.md) and [Hausdorff](linearly-orderable-implies-t2.md), so their product is [compact](product-compact.md) and [Hausdorff](product-t2.md). It is [normal](compact-t2-implies-normal.md) and therefore regular, since points are closed. Its subspace $P$ is [regular](subspace-regular.md) and T₁. Thus $J$ is [regular](jones-chain-regular.md), [T₁](../glossary/jones-chain.md) and [$\lambda$-bounded](bardyla-osipov-jones-bounded.md).

*Lists and the extension.* The list space $H=L(J,a,b)$ has closed singletons since their preimages under each $\phi_w$ are finite. It is [totally $\lambda$-normal](bardyla-osipov-list-normality.md) by the properties just proved for $J$. Hence $B_\kappa=W_\lambda(H)$ is [regular](bardyla-osipov-wallman-regular.md), [T₁](bardyla-osipov-wallman-t1.md) and [$\lambda$-bounded](bardyla-osipov-wallman-bounded.md). Since $\kappa\le\lambda$, it is also $\kappa$-bounded.

Finally, the point over $(0,0)$ in level $0$ of $J$ differs from both ends. Repeating it gives lists of every finite length, so $H$ is infinite. As $H$ [embeds](bardyla-osipov-wallman-embedding.md) in $B_\kappa$, this establishes infinitude as well. $\blacksquare$
