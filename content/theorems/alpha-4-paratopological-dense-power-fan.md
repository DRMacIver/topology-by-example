---
name: 'A Fréchet paratopological group whose square has countable strong fan tightness and no dense $k_1$-subspace'
kind: general
concerns:
  properties: [countable, t1, regular, zero-dimensional, homogeneous, frechet-urysohn, alpha-3, alpha-4, sequential, k1-space, countable-strong-fan-tightness]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Crossed.Labels.group_fan_choice
---
## Statement

There is a
[matrix space with incompatible diagonals](../families/paired-alpha-matrices/index.md)
$X$ for which the [leading-index group](../families/leading-index-groups/index.md)
$G$ labelled by $X$, with the corner of $X$ as root, has the following
properties.

* Every countable power of $G$, including the square, has
  [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).
* For countable $I$ with at least two elements, every dense subspace
  of $G^I$ has countable strong fan tightness but fails
  [$k_1$](../properties/k1-space.md),
  [sequentiality](../properties/sequential.md) and
  [$\alpha_4$](../properties/alpha-4.md).

## Proof

Use the [labelled family](alpha-4-incompatible-fan-zfc.md) giving
a matrix $X$ whose power $X^{\mathbb N}$ has countable strong fan
tightness. For any countable $I$, embed $X^I$ in this power using an
injection of $I$ into $\mathbb N$ and fixing all other coordinates
at the corner. The property is [hereditary](fan-tightness-hereditary.md),
so $X^I$ has it.

Now let $G$ be the leading-index group labelled by $X$.
The [power equivalence](leading-index-power-fan.md) gives countable
strong fan tightness of $G^I$, and heredity gives it on every dense
subspace. As soon as there are at least two coordinates, the
[retract of paired cells](leading-index-paired-cell-retraction.md)
rules out both [$\alpha_4$ and sequentiality](alpha-4-paratopological-dense-power-failure.md)
on every dense subspace. It also
[rules out the $k_1$ property](leading-index-dense-power-not-k.md).
$\blacksquare$

The group $G$ is one of the
[countable regular Fréchet–Urysohn paratopological groups](alpha-4-paratopological-dense-power-failure.md)
with $\alpha_4$ and without [$\alpha_3$](../properties/alpha-3.md).
