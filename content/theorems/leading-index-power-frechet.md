---
name: 'Powers of leading-index groups are Fréchet–Urysohn exactly when the label powers are'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, frechet-urysohn]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.power_frechet_iff
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$. Suppose every
nonroot label is isolated. For any index set $I$, the power $G^I$
is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only
if $X^I$ is Fréchet–Urysohn.

## Proof

The label space [embeds in $G$](leading-index-dense-sections.md),
so $X^I$ embeds in $G^I$. The Fréchet property passes to subspaces.

Conversely suppose $X^I$ is Fréchet and $a\in\overline A$ in
$G^I$. Take the [continuous map](leading-index-power-coordinates.md)
$F_a:G^I\to X^I$ inducing the neighbourhoods at $a$.
Choose a sequence in $F_a[A]$ tending to $F_a(a)$. Lift each term
to a point of $A$. The resulting sequence converges to $a$, since
every neighbourhood of $a$ contains the inverse image of a
neighbourhood of $F_a(a)$.
$\blacksquare$
