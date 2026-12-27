---
name: Split sequence fans
parameters: 'a set $X$ of row labels, a zero-dimensional $T_1$ space $F$ and clopen patches $P(d,n)$ in $F$'
conditions:
  - id: infinite
    statement: '$X$ is infinite'
    lean: '(Infinite X)'
  - id: countable
    statement: '$X$ is countable'
    lean: '(Countable X)'
  - id: uncountable
    statement: '$X$ is uncountable'
    lean: '(Uncountable X)'
    implies: [infinite]
    implies_proof: 'by infer_instance'
  - id: real-rows
    statement: '$|X|=\mathfrak c$'
    lean: '#X = 𝔠'
    implies: [uncountable]
    implies_proof: 'Cardinal.aleph0_lt_mk_iff.mp (Cardinal.aleph0_lt_continuum.trans_eq h_real_rows.symm)'
  - id: bounded
    statement: '$|X|,|F|\le\mathfrak c$'
    lean: '#X ≤ 𝔠 ∧ #F ≤ 𝔠'
  - id: large-fibre
    statement: '$F$ is uncountable'
    lean: '(Uncountable F)'
  - id: compact-fibre
    statement: '$F$ is compact'
    lean: '(CompactSpace F)'
  - id: separable-fibre
    statement: '$F$ is separable'
    lean: '(TopologicalSpace.SeparableSpace F)'
  - id: developable-fibre
    statement: '$F$ is developable'
    lean: '(TopologyByExample.Develop.Developable F)'
  - id: discrete-fibre
    statement: '$F$ is discrete'
    lean: '(DiscreteTopology F)'
    implies: [developable-fibre]
    implies_proof: 'TopologyByExample.Develop.metric'
  - id: separate
    statement: 'different directions have disjoint patches at every common cell'
    lean: '(M.SeparatePatches)'
lean:
  binders: '(X : Type) (F : Type) [TopologicalSpace F] [T1Space F] [ZeroDimensionalSpace F] (M : TopologyByExample.SplitSequences.Data X F)'
  space: TopologyByExample.SplitSequences.Data.Space M
  module: TopologyByExample.Spaces.SplitSequenceExamples
forms:
  subject: a split sequence fan
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Rudin’s Lecture Notes, Problem E4, p. 112'
    note: 'Van Douwen’s question asks for separable extensions of Moore spaces under three alternative hypotheses. The fans here give examples for testing those alternatives.'
---
## Definition

Start with a set $X$ and a [zero-dimensional](../../properties/zero-dimensional.md)
[$T_1$](../../properties/t1.md) space $F$. A *direction* is a set
$d\subseteq X\times\mathbb N$ with at most one pair in each row
$\{x\}\times\mathbb N$ and only finitely many pairs below each
level $k$. Include all directions, even the finite and empty ones.

For every direction $d$ and level $n$ choose a nonempty clopen
*patch* $P(d,n)\subseteq F$. For each pair of different directions
$d,e$ require $P(d,n)\cap P(e,n)=\varnothing$ for all sufficiently
large $n$.

Use one open *cell* $F_{x,n}$ homeomorphic to $F$ at each pair
$(x,n)$, all cells disjoint. Adjoin a *tip* $p_x$ for each row
and a *limit* $z_d$ for each direction. These are the *special points*.
Write $A_{x,n}$ for the copy of $A\subseteq F$ inside $F_{x,n}$.
The basic neighbourhoods at the special points are the tails
$$
 R(x,k)=\{p_x\}\cup\bigcup_{n\ge k}F_{x,n},\qquad
 L(d,k)=\{z_d\}\cup\bigcup_{\substack{(x,n)\in d\\ n\ge k}}P(d,n)_{x,n}.
$$
Call the patches *separate* when different directions use disjoint
patches at every common cell, even at the lowest levels.

## Description

Each tip sees whole cells, whereas each limit sees only its
assigned patches. With a [developable fibre](values/developable.md)
the result is a [Moore space](values/moore-space.md).
[Compact fibres](values/locally-compact.md) give local compactness.
With discrete fibres and separate patches the fan is
[metacompact](values/metacompact.md) and has a
[point-countable, weakly uniform basis](results/uniform.md).

With infinitely many rows the special points
[resist separation](results/contact.md). Every continuous map
to a metrizable space takes a
[single value at all but countably many tips](results/metric-image.md).
With continuum many rows there is also a
[compact test for each countable set of tips](results/tests.md),
giving a [conditional obstruction to separable extensions](../../theorems/transversal-fan-no-extension.md).
