---
name: Michael modifications
aliases: [Michael topologies]
parameters: 'a topological space $X$ and subsets $D,L\subseteq X$'
conditions:
  - id: nonempty
    statement: '$X$ is nonempty'
    lean: Nonempty X
  - id: t1
    statement: '$X$ is $T_1$'
    lean: T1Space X
  - id: hausdorff
    statement: '$X$ is Hausdorff'
    lean: T2Space X
    implies: [t1]
  - id: first-countable
    statement: '$X$ is first countable'
    lean: FirstCountableTopology X
  - id: monotonically-normal
    statement: '$X$ is monotonically normal'
    lean: TopologyByExample.MonotonicallyNormalSpace X
  - id: hereditarily-paracompact
    statement: '$X$ is hereditarily paracompact'
    lean: TopologyByExample.HereditarilyParacompactSpace X
  - id: metrizable
    statement: '$X$ is metrizable'
    lean: TopologicalSpace.MetrizableSpace X
    implies: [first-countable, hausdorff, monotonically-normal, hereditarily-paracompact]
    implies_proof: 'by first | infer_instance | exact TopologyByExample.monotoneNormal_of_metrizable | exact TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact'
  - id: second-countable
    statement: '$X$ is second countable'
    lean: SecondCountableTopology X
    implies: [first-countable]
  - id: perfect
    statement: '$X$ has no isolated points'
    lean: PerfectSpace X
  - id: zero-dimensional
    statement: '$X$ is zero-dimensional'
    lean: ZeroDimensionalSpace X
  - id: dense-retained
    statement: '$D$ is dense in $X$'
    lean: '(Dense D)'
  - id: dense-isolated
    statement: '$L\setminus D$ is dense in $X$'
    lean: '(Dense (L \ D))'
  - id: large
    statement: '$|L\setminus D|=\mathfrak c$'
    lean: '(TopologyByExample.MichaelModification.Large D L)'
  - id: small-compacts
    statement: 'every compact subset of $D$ is countable'
    lean: '(TopologyByExample.MichaelModification.SmallCompacts D)'
  - id: countable-retained
    statement: '$D$ is countable'
    lean: '(D.Countable)'
    implies: [small-compacts]
    implies_proof: TopologyByExample.MichaelModification.small_of_countable h_countable_retained
  - id: concentrated
    statement: '$L$ is concentrated on $D$'
    lean: '(TopologyByExample.MichaelModification.Concentrated D L)'
  - id: generic
    statement: '$L$ admits a sequence satisfying the tail condition in every finite power'
    lean: '(TopologyByExample.MichaelModification.Generic L)'
  - id: full-pair
    statement: 'some continuous $f:X\to\mathbb Z^{\mathbb N}$ has $f[L]+f[L]=\mathbb Z^{\mathbb N}$'
    lean: '(TopologyByExample.MichaelModification.FullPair L)'
  - id: onto
    statement: 'some continuous $f:X\to\mathbb Z^{\mathbb N}$ maps $D\cup L$ onto $\mathbb Z^{\mathbb N}$'
    lean: '(TopologyByExample.MichaelModification.CoversPower D L)'
lean:
  binders: '(X : Type) [TopologicalSpace X] (D : Set X) (L : Set X)'
  space: TopologyByExample.MichaelModification.Space D L
  module: TopologyByExample.Spaces.MichaelProfiles
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: '§2, p. 2, before Lemma 2.2'
    note: 'The Michael topology for subsets of Cantor space with the finite subsets as the retained part.'
---
## Definition

Let $D,L$ be subsets of a space $X$. In the **Michael modification**
$M(D,L)$ of $D\cup L$, points of $D$ retain their ordinary relative
neighbourhoods and each point of $L\setminus D$ is isolated. Thus a
set $U\subseteq D\cup L$ is open if for every $x\in U\cap D$ there is
an open set $V$ in $X$ with $x\in V$ and $V\cap(D\cup L)\subseteq U$.
The [Michael line](../../spaces/michael-line/index.md) takes
$X=L=\mathbb R$ and $D=\mathbb Q$.

The set $L$ is *concentrated on* $D$ if $L\setminus V$ is countable
for every open set $V$ in $X$ containing $D$.

A sequence $(x_\alpha)_{\alpha<\omega_1}$ in $X$ satisfies the *tail
condition* if for every $m\in\mathbb N$ and every comeagre
$G\subseteq X^m$ there is a countable ordinal $\beta$ such that
$$
(x_{\alpha_1},\ldots,x_{\alpha_m})\in G
\quad\text{whenever}\quad
\beta\le\alpha_1<\cdots<\alpha_m<\omega_1.
$$
Here *comeagre* means that the complement is [meagre](../../properties/second-category.md).
The condition on $L$ asks for such a sequence with range $L$.

## Description

The retained part $D$ is a [closed copy](results/retained.md) of its
original subspace. The modification preserves
[monotone normality](values/monotonically-normal.md) and
[hereditary paracompactness](values/hereditarily-paracompact.md).
It is
[Lindelöf](results/lindelof.md) precisely when $D$ is Lindelöf and
$L$ is concentrated on it. For countable $D$ this is equivalent to
[the Rothberger property](results/rothberger.md). Yet the
[product](results/product.md) with $L\setminus D$ in its ordinary
topology fails to be Lindelöf whenever $X$ is Hausdorff and
$L\setminus D$ is uncountable.

The [Bernstein example](../../spaces/michael-bernstein/index.md) is
Lindelöf and fails the [Menger property](values/not-menger.md).
Under the [continuum hypothesis](../../axioms/ch.md) the
[special Luzin example](../../spaces/michael-special-luzin/index.md)
is Rothberger and fails the [$\omega$-Menger property](values/not-omega-menger.md).
With a countable dense $D$ the tail condition on $L$ gives the stronger
[$\omega$-Rothberger property](values/omega-rothberger.md).
Even two such modifications can have a
[non-Menger product](../../spaces/michael-generic-luzin/results/product.md).
