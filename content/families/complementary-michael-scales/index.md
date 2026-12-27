---
name: Products of complementary Michael scales
aliases: [Michael spaces of complementary ultrafilter scales]
parameters: 'a pair of complementary families, a nonempty index set $I$ and a colouring $c:I\to\{0,1\}$'
conditions:
  - id: single
    statement: '$I$ has one element'
    lean: 'Subsingleton I'
    implies: [finite]
  - id: finite
    statement: '$I$ is finite'
    lean: 'Finite I'
    implies: [countable]
  - id: infinite
    statement: '$I$ is infinite'
    lean: 'Infinite I'
  - id: countable
    statement: '$I$ is countable'
    lean: 'Countable I'
  - id: pure
    statement: '$c$ is constant'
    lean: '∃ b, c = fun _ ↦ b'
  - id: mixed
    statement: 'both colours occur'
    lean: '∃ i j, c i = false ∧ c j = true'
lean:
  binders: '(p : TopologyByExample.MichaelScale.Pair) (I : Type) [Nonempty I] (c : I → Bool)'
  space: 'p.Product c'
  module: TopologyByExample.Spaces.UltrafilterScaleStudy
forms:
  subject: a product of complementary Michael scales
references:
  - source: kladz-duda-szewczak-zdomskyy-2026-scheepers
    locator: '§1, pp. 1–2, and §6, Theorem 6.1, pp. 10–11'
    note: 'Ultrafilter selection, the Scheepers property and implications for products of general spaces.'
  - source: szewczak-tsaban-2017-general-menger
    locator: '§§2–3, especially Proposition 3.12 and Theorem 3.13'
    note: 'Michael modifications of families of infinite subsets and product tests using selection principles.'
---
## Definition

View subsets of $\mathbb N$ as points of the Cantor cube $2^{\mathbb N}$.
For an infinite set $a$ write $a(n)$ for its increasing enumeration,
starting at $n=0$. Let $\mathrm{Fin}$ denote the finite subsets.

Take an uncountable family $A_0$ of infinite coinfinite subsets and put
$A_1=\{\mathbb N\setminus a:a\in A_0\}$. For each $i=0,1$ require a
free ultrafilter $U_i$ on $\mathbb N$ with the following property.
For each $g:\mathbb N\to\mathbb N$,
$$
  \{n:g(n)<a(n)\}\in U_i
$$
for all but countably many $a\in A_i$.

Let $M_i$ be the [Michael modification](../michael-modifications/index.md)
on $\mathrm{Fin}\cup A_i$. Each point of $A_i$ is isolated and a
neighbourhood base at a finite set consists of the usual cylinders
specifying a finite initial segment of the characteristic function.
For a colouring $c:I\to\{0,1\}$ of a nonempty set take
$\prod_{j\in I} M_{c(j)}$ with its product topology.

## Description

[Such pairs exist](results/existence.md) when the dominating number
is $\aleph_1$. Each factor and all its finite powers satisfy the
[Scheepers property](results/obstruction.md). Yet the product of
the two different factors [fails to be Lindelöf](results/mixed.md).
The obstruction is a closed graph of complementary pairs, whose
projection is uncountable and discrete. In fact, the
[Lindelöf products](results/criterion.md) are exactly the finite
products of a single colour.

The same selection argument gives [tests for the preservation of
covering properties](results/products.md) in arbitrary spaces.
