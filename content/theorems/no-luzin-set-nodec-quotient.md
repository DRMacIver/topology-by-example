---
name: 'Without Luzin sets, a subspace of countable extent in a nodec space of countable π-weight has countable Kolmogorov quotient'
kind: general
concerns:
  properties: [countable-pi-weight, nodec, countable-extent, t0]
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.quotient_subspace
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
Let $Y$ be a subspace of [countable extent](../properties/countable-extent.md)
inside a [nodec](../properties/nodec.md) space $X$ of
[countable π-weight](../properties/countable-pi-weight.md).
Then the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $Y$ is countable.

## Proof

Choose one representative of each class of indistinguishable points
of $Y$, obtaining a $T_0$ subspace $A\subseteq Y$. In $A$ there
are [only countably many](pi-base-somewhere-dense-singletons.md)
points whose singleton closures in $X$ have nonempty interior.
If uncountably many others remained, the
[π-base thinning theorem](no-luzin-set-pi-base.md) would give an
uncountable $D\subseteq A$ nowhere dense in $X$. All subsets of
$D$ would be closed in $X$ by the nodec hypothesis. Hence $D$
would be closed and discrete in $Y$, contradicting countable
extent. So $A$ is countable, and it has one point for each point of the
quotient. $\blacksquare$
