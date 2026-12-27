---
name: 'Continuous maps from the Bardyla–Osipov spaces into spaces of bounded pseudocharacter'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.apply_eq_apply
concerns:
  properties: [t1]
  spaces: [bardyla-osipov]
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 3 and its proof", note: 'The construction for infinite $\kappa$. Here the step joining all pairs uses finite lists.'}
---
## Statement

For a cardinal $\kappa$ put $\lambda=\max\{\kappa,\aleph_0\}$. Let $\mu=\lambda^{++}$ and $\nu=\lambda^{+++}$ be its second and third successor cardinals, identified with the least [ordinals](../glossary/ordinal-and-cofinality.md) of those cardinalities. Form the following spaces.

- Take the deleted plank $P=([0,\mu]\times[0,\nu])\setminus\{(\mu,\nu)\}$, using the [order topology](../glossary/order-topology.md) on the two intervals. Its top and right edges are $T=[0,\mu)\times\{\nu\}$ and $K=\{\mu\}\times[0,\nu)$. They are disjoint and closed in $P$.
- Form the [Jones chain](../glossary/jones-chain.md) $J=J(P,T,K)$, with ends $a=-\infty$ and $b=+\infty$.
- Take the [space of finite lists](bardyla-osipov-list-constant.md) $H=L(J,a,b)$ and its [Wallman extension](bardyla-osipov-wallman-pieces.md) $B_\kappa=W_\lambda(H)$.

If $R$ is [T₁](../properties/t1.md) with [pseudocharacter at most $\lambda$](bardyla-osipov-eventual.md), then every continuous $f:B_\kappa\to R$ satisfies $f(x)=f(y)$ for all $x,y\in B_\kappa$.

## Proof

We show first that continuous maps on $J$ identify its ends, next that continuous maps on $H$ are constant, and finally that constancy passes to $B_\kappa$.

*The ends of the chain.* Both $\mu$ and $\nu$ are limit ordinals and [regular cardinals](../glossary/ordinal-and-cofinality.md). In particular, the supremum of at most $\lambda^+$ ordinals below $\mu$ lies below $\mu$, and the supremum of at most $\mu$ ordinals below $\nu$ lies below $\nu$. This last bound covers both families of size at most $\lambda$ and families indexed by $[0,\mu)$. Thus every continuous map $P\to R$ has a [common eventual value on the two edges](bardyla-osipov-plank-edges.md). On each edge, the subsets of $P$ containing a tail of that edge form a proper filter, since finitely many tails have a common nonempty tail. Applying the [agreement theorem for Jones chains](bardyla-osipov-jones-ends.md) to these two filters gives $g(a)=g(b)$ for every continuous $g:J\to R$.

*Finite lists.* The plank is T₁ as a subspace of a product of [Hausdorff ordered spaces](linearly-orderable-implies-t2.md), so the [chain has closed singletons](../glossary/jones-chain.md). For each list $w$ the preimage of a singleton under $\phi_w$ is finite, since apart from $a,b$ at most one point can map to the specified list. Thus $H$ is T₁ by its final topology. By [agreement at the two ends](bardyla-osipov-list-constant.md) every continuous map $H\to R$ takes the same value at every list as at the empty list.

*The extension.* The [principal embedding](bardyla-osipov-wallman-embedding.md) $j:H\to B_\kappa$ has [dense image](bardyla-osipov-wallman-dense.md). The composite $f\circ j$ is constant, say with value $r$. The closed set $f^{-1}(\{r\})$ contains $j(H)$, so equals $B_\kappa$. $\blacksquare$
