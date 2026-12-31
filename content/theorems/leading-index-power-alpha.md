---
name: 'Powers of leading-index groups have the $\alpha$-properties of the label powers'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.power_alpha_iff
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$. Suppose all
points of $X$ except possibly the root are isolated.
For any index set $I$ and $k\in\{1,2,3,4\}$, the power $G^I$ has
$\alpha_k$ if and only if $X^I$ has $\alpha_k$.
The properties in question are
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

By the [section theorem](leading-index-dense-sections.md), $X$
embeds in $G$. Taking products embeds $X^I$ in $G^I$, so the forward
implication follows from [heredity](alpha-properties-hereditary.md).

Conversely suppose $X^I$ has $\alpha_k$. At each $a\in G^I$ there
is a [continuous map to $X^I$](leading-index-power-coordinates.md)
whose inverse images of neighbourhoods form a local base at $a$.
Apply the [local coordinate theorem](alpha-local-coordinate.md)
with all auxiliary neighbourhoods equal to $G^I$.
$\blacksquare$

It follows also that $G^I$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) exactly when $X^I$
has [$\alpha_1$](../properties/alpha-1.md). For at least two
coordinates use the [general power equivalence](alpha-1-5-powers.md)
on $G^I$, and for a singleton use the
[single group result](../families/leading-index-groups/results/half.md).
Both empty products are singletons.
