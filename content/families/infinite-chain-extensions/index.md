---
name: Infinite-chain extensions
parameters: 'a compact hyperconnected $T_1$ space $Z$ with at least two points and a point $o\in Z$'
conditions:
  - id: countable
    statement: '$Z$ is countable'
    lean: 'Countable Z'
    property: countable
  - id: uncountable
    statement: '$Z$ is uncountable'
    lean: 'Uncountable Z'
    property: '~countable'
  - id: large
    statement: '$|Z|\geq\mathfrak c$'
    lean: '𝔠 ≤ #Z'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_large'
  - id: closed
    statement: 'compact residuals of nonempty open sets in $Z$ are closed'
    lean: '(TopologyByExample.InfiniteChain.ClosedResiduals o)'
  - id: cofinite
    statement: '$Z$ carries the cofinite topology'
    lean: 'TopologyByExample.HasCofiniteTopology Z'
    implies: [closed]
    implies_proof: 'TopologyByExample.InfiniteChain.closedResiduals_of_cofinite o'
  - id: kc
    statement: 'every compact subset of $Z$ is closed'
    lean: 'TopologyByExample.KCSpace Z'
    implies: [closed]
    implies_proof: 'TopologyByExample.InfiniteChain.closedResiduals_of_kc o'
  - id: frechet
    statement: '$Z$ is Fréchet–Urysohn'
    lean: 'FrechetUrysohnSpace Z'
  - id: singletons
    statement: 'every compact $k$-irreducible subset of $Z$ missing $o$ is a singleton'
    lean: '(TopologyByExample.InfiniteChain.SingletonsAway o)'
lean:
  binders: '(Z : Type u) [TopologicalSpace Z] [T1Space Z] [PreirreducibleSpace Z] [CompactSpace Z] [Nontrivial Z] (o : Z)'
  space: TopologyByExample.InfiniteChain.Space o
  module: TopologyByExample.Spaces.InfiniteChainExamples
references:
  - source: xu-xu-ji-qiu-2026-kernel-retracts
    locator: '§§4–8, pp. 4–7 of the preprint'
    note: 'The extension, its order and the continuous kernel are given there for van Douwen’s space. Here the starting space varies.'
forms:
  subject: an infinite-chain extension
---
## Definition

Let $Z$ be a compact [hyperconnected](../../properties/hyperconnected.md)
$T_1$ space with at least two points, and fix $o\in Z$. Adjoin points
$p_n$ for $n\in\mathbb N$ to form the **infinite-chain extension** $E$.
Write $T_n=\{p_m:m\geq n\}$. The *residual* of $U\subseteq Z$ is
$R(U)=Z\setminus(U\cup\{o\})$.

An open set in $E$ has the form $U\cup A$, where $U$ is open in $Z$
and $A$ is empty or a tail $T_n$, subject to two requirements.

* If $o\in U$, then $A=T_0$.
* If $A\ne\varnothing$, then $U\ne\varnothing$ and $R(U)$ is compact.

These sets form a topology. When two opens meet the chain, their
traces on $Z$ intersect by hyperconnectedness, and the residual of
the intersection is the union of the two residuals. For a union
meeting the chain, its residual is a relatively closed subset of the
compact residual of any member meeting the chain.

Write $\pi:E\to Z$ for the projection fixing $Z$ and sending every
$p_n$ to $o$. Say that *compact residuals are closed* if $R(U)$ is
closed whenever $U$ is nonempty open and $R(U)$ is compact. This
holds for [KC](../../properties/kc-space.md) spaces and for
[cofinite spaces](../cofinite-topology/index.md), where the
residuals of nonempty open sets are finite.

## Description

The extension is [compact](values/compact.md) and
[hyperconnected](values/hyperconnected.md). In its
[specialisation order](results/order.md) the added points form an
increasing chain above $o$. The copy of $Z$ is a
[dense](results/density.md) [retract](results/kernel.md).

When compact residuals are closed, [compactness](results/compact-subsets.md)
and [path connectedness](results/paths.md) of any subset can be read
off from its projection. Under the same hypothesis the extension is
[co-sober](results/co-sobriety.md) precisely when each compact
$k$-irreducible subset of $Z$ missing $o$ is a singleton.
This holds for [cofinite spaces](results/cofinite.md).
For [van Douwen’s space](../../spaces/van-douwen-space/index.md)
it gives a co-sober space with a
[non-co-sober kernel image](results/kernel-example.md).
