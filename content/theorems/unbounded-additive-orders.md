---
name: "Unbounded finite additive orders yield a ring with no final finite level"
kind: general
status: lean
lean: TopologyByExample.Miller.ordinalSum_counterexample_of_unbounded
---
## Statement

For each $n\in\mathbb N$ let $D_n$ be a field of sets on $X_n$.
Suppose some [additive level](alternating-additive-levels.md)
$L_{m_n}(D_n)$ is a field closed under countable unions and contains
a set outside $L_n(D_n)$.

On $\coprod_n X_n$ take the [ordinal sum](ordinal-sum-families.md)
$D$ of the $D_n$ in increasing order. This family is closed under
finite unions and finite intersections. The union $A_{<\omega}(D)$ of
the [alternating levels](ordinal-sum-alternating-levels.md) is
closed under countable unions and intersections, yet differs from
every $A_n(D)$.

## Proof

*Exhaustion on each component.* For any field $F$ the additive
levels increase. The first inclusion follows by taking a constant
sequence of complements, and each subsequent one follows by applying
the same operation to both sides of the previous inclusion.
Writing $H=L_{m_n}(D_n)$ gives $D_n\subseteq H$.
By [the parity formula](alternating-additive-levels.md),
$A_{m_n}(D_n)=H$ since $H$ is closed under complements.
De Morgan's law gives countable intersections in $H$, so every
alternating level lies in $H$ by induction.

*No uniform level.* The sum is closed under [binary unions](ordinal-sum-unions.md) and
[binary intersections](ordinal-sum-intersections.md) and contains
both extreme sets. The union of the levels is
[countably closed](ordinal-sum-countable-closure.md). If it equalled
$A_k(D)$ then [component $k+1$ would also be exhausted at that level](ordinal-sum-stabilization.md).
But $A_k(D_{k+1})\subseteq L_{k+1}(D_{k+1})$ by the parity formula,
monotonicity and the use of a constant sequence to take a complement.
This contradicts the omitted set on that component. $\blacksquare$
