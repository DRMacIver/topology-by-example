---
name: Noncompact linear orders with the Scott topology and finitely many orbits have homeomorphisms without fixed points
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, finitely-many-orbits, scott, ~compact]
conclusion: ~homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ChainSpace.not_homeomorphismFixedPointProperty_of_scott
---
## Statement

If a [hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space has [finitely many
homeomorphism orbits](../properties/finitely-many-orbits.md) and the [Scott
topology](../properties/scott.md) and is not [compact](../properties/compact.md), then it does
not have the [homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). If it had a least element, every open set containing
that element would be $X$, and $X$ would be compact. So there is no least element, and since
[every element other than a least one has an immediate
predecessor](alexandrov-chain-scott-iff-predecessors.md), every $x$ has an immediate
predecessor $p(x)$. The map $p$ is strictly increasing and commutes with every automorphism.

*The map $p$ is surjective.* Let $x\in X$. As there are finitely many orbits, there are $i<j$
and an automorphism $g$ with $g(p^i(x))=p^j(x)$. Then $p^i(g(x))=p^j(x)$, so $g(x)=p^{j-i}(x)$,
as $p$ is injective. Hence $x=g^{-1}(p^{j-i}(x))=p^{j-i}(g^{-1}(x))$ is in the image of $p$.

So $p$ is an automorphism, that is, a homeomorphism, and it has no fixed points. $\blacksquare$
