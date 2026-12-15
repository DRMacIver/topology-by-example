---
name: A space that has countably many continuous self-maps and is not finite is T₀
kind: implication
hypotheses:
- countable-endomorphisms
- ~finite
conclusion: t0
status: lean
lean: TopologyByExample.ForbiddenTriples.s2_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is not finite](../properties/finite.md), then $X$ [is T₀](../properties/t0.md).

## Proof

If $X$ failed to be T₀, distinct points $p,q$ would belong to exactly
the same open sets. For each $A\subseteq X$ define $f_A$ to be $p$
on $A$ and $q$ elsewhere. The inverse image of every open set is either
$X$ or $\emptyset$, so $f_A$ is continuous. Different subsets give
different maps. Since $X$ is infinite, its power set is uncountable
by Cantor's theorem, contradicting countability of the continuous
self-maps. $\blacksquare$

## Examples

* [The Kannan–Rajagopalan–Hart space](../spaces/kannan-rajagopalan-hart/index.md) has countably many continuous self-maps and is not finite.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has countably many continuous self-maps and is not T₀.
* [The odd–even topology](../spaces/odd-even/index.md) is not finite and is not T₀.
