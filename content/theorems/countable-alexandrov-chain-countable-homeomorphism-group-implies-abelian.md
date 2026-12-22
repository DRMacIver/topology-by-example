---
name: Countable homeomorphism groups of countable linear orders are abelian
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, countable-homeomorphism-group]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.ChainSpace.abelianHomeomorphismGroup_of_countable
---
## Statement

If a [countable](../properties/countable.md), [hereditarily
connected](../properties/hereditarily-connected.md), [Alexandrov](../properties/alexandrov.md),
[T₀](../properties/t0.md) space has a [countable homeomorphism
group](../properties/countable-homeomorphism-group.md), then its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). Its homeomorphisms are the automorphisms of the order.
Let $f$ and $g$ be automorphisms and let $x\in X$. If every automorphism fixes $x$, then
$f(g(x))=x=g(f(x))$.

Otherwise some automorphism $k$ moves $x$, and, replacing $k$ by $k^{-1}$ if necessary,
$k(x)>x$. A point $h(x)$ of the orbit $O$ of $x$ then lies strictly between $h(k^{-1}(x))$ and
$h(k(x))$, so $O$ has no greatest or least element. Since [finitely many points of an orbit lie
between any two of its points](countable-linear-order-orbit-intervals.md), $O$ is isomorphic to
$\mathbb{Z}$. The automorphisms of $\mathbb{Z}$ are the translations, which commute. So $f$ and
$g$ commute on $O$, and $f(g(x))=g(f(x))$. $\blacksquare$
