---
name: Fixed closed points in semiregular Artinian spaces without isolated points
kind: implication
hypotheses: [artinian, semiregular, abelian-homeomorphism-group, has-closed-point, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.hfpp_semiregular
---
## Statement

A [semiregular](../properties/semiregular.md)
[Artinian](../properties/artinian.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
a [closed point](../properties/has-closed-point.md) and no
[isolated point](../properties/has-isolated-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $f$ be a homeomorphism. Every nonempty open set contains
a minimal nonempty open set. Such a set contains two distinct
points, since none is isolated, and they are indistinguishable
by minimality. Their transposition is a homeomorphism. By
commutativity $f$ preserves the pair.

For each open $U$ we have $f(U)\subseteq\overline U$.
Indeed, if an open $V$ meets $f(U)$, choose such a pair in
$U\cap f^{-1}(V)$. The pair is invariant under $f$ and thus
lies in $U\cap V$.

Since $f(U)$ is open, it lies in $\operatorname{int}\overline U$.
For regular open $U$ this gives $f(U)\subseteq U$. Applying
the same argument to the inverse gives equality. Regular open
sets form a base, so $f$ preserves every open set and therefore
fixes every closed point. $\blacksquare$
