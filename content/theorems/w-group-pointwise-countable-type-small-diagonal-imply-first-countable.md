---
name: Subspaces of W-groups with pointwise countable type and a small diagonal are first countable
kind: implication
hypotheses: [embeds-in-w-group, pointwise-countable-type, small-diagonal]
conclusion: first-countable
status: lean
lean: TopologyByExample.Independence.wgroup_firstCountable_diagonal
---
## Statement

Every space of [pointwise countable type](../properties/pointwise-countable-type.md)
with a [small diagonal](../properties/small-diagonal.md) that
[embeds in a W-group](../properties/embeds-in-w-group.md) is
[first countable](../properties/first-countable.md).

## Proof

As in the [countable character argument](w-group-pointwise-countable-type-countable-character.md),
we may pass to the Kolmogorov quotient. It embeds into the original space
by choosing representatives, so it inherits the small diagonal too.

In this Hausdorff quotient let $x$ be arbitrary. Choose a compact set $K$
of countable character containing $x$. Then $K$
[is Corson compact](t2-compact-embeds-in-w-group-implies-corson-compact.md).
It inherits the small diagonal and is therefore
[metrizable](corson-compact-small-diagonal-imply-metrizable.md).
Thus $x$ is a $G_\delta$ point of $K$. The countable outer base of $K$
makes $K$ a $G_\delta$ in the quotient, so $x$ is a $G_\delta$ point there
too. This gives
[first countability](pointwise-countable-type-gdelta-points-first-countable.md)
in the quotient and hence in the original space. $\blacksquare$
