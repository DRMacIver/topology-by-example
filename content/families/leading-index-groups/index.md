---
name: Leading-index paratopological groups
parameters: 'a space $X$, a point $r\in X$ and a bijection $e:\mathbb N\to X\setminus\{r\}$'
conditions:
  - {id: t1-labels, statement: '$X$ is $T_1$', lean: 'T1Space X'}
  - {id: isolated, statement: 'every point of $X$ except possibly $r$ is isolated', lean: '∀ y : X, y ≠ r → IsOpen ({y} : Set X)'}
  - {id: frechet-labels, statement: '$X$ is Fréchet–Urysohn', lean: 'FrechetUrysohnSpace X'}
  - id: bisequential
    statement: '$X$ is bisequential'
    lean: '(TopologyByExample.Alpha.Bisequential X)'
    implies: [frechet-labels]
    implies_proof: 'TopologyByExample.Alpha.Bisequential.frechet h_bisequential'
  - {id: not-two, statement: '$X$ fails $\alpha_2$', lean: '¬ TopologyByExample.Alpha.Space .two X'}
  - {id: four, statement: '$X$ has $\alpha_4$', lean: '(TopologyByExample.Alpha.Space .four X)'}
  - {id: not-three, statement: '$X$ fails $\alpha_3$', lean: '¬ TopologyByExample.Alpha.Space .three X'}
lean:
  binders: '(X : Type u) [TopologicalSpace X] (r : X) (e : ℕ ≃ {x : X // x ≠ r})'
  space: TopologyByExample.Alpha.Leading.Group e
  module: TopologyByExample.Theorems.AlphaProductsLeadingResult
forms:
  subject: a leading-index paratopological group
---
## Definition

Fix a space $X$, a root $r\in X$ and a bijection
$e:\mathbb N\to X\setminus\{r\}$.
Let $G$ be the additive group of integer sequences of finite support.
For $a\ne b$ write $n(a,b)$ for the first index at which they differ.
Say that $b$ is *above* $a$ when $a_{n(a,b)}<b_{n(a,b)}$. In this
case the label of the step from $a$ to $b$ is $e(n(a,b))$.

For each neighbourhood $U$ of the root $r$ in $X$, put
$$
 N(a,U)=\{a\}\cup\{b:b\text{ is above }a,\ e(n(a,b))\in U\}.
$$
Use these sets as a neighbourhood base at $a$. Intersecting two of
them amounts to intersecting the permitted label sets. Also,
$b\in N(a,U)$ implies $N(b,U)\subseteq N(a,U)$. Indeed, in two
successive upward steps, the smaller of the two leading indices is
the leading index of the combined step. If the indices coincide, the
two positive increments add.

This is Deklan Webster's leading-term construction, with a space of
labels specifying the permitted steps.

## Description

These groups are [countable](values/countable.md) and
[homogeneous](values/homogeneous.md). Their
[addition is continuous](results/addition.md).
With $T_1$ labels they have a [clopen base](values/zero-dimensional.md),
so they are [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md)
and hence [regular](../../theorems/completely-regular-implies-regular.md).

If the labels are $T_1$ and every point except the root is isolated,
then [every dense subspace contains a copy of $X$](results/embedding.md).
Under the same assumptions, for $k=1,2,3,4$ the
[property $\alpha_k$](results/alpha.md) is the same on $X$, on $G$
and on every dense subspace of $G$.
For [$\alpha_{1.5}$](results/half.md) the corresponding condition
on $X$ is $\alpha_1$. Thus the group can be used to
[test implications](../../theorems/alpha-leading-index-test.md)
between the $\alpha$-properties.
