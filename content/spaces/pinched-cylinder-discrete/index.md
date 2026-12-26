---
name: Pinched cylinder over an enumerated discrete space
aliases: ['pinched cylinder over $\mathbb N$']
family: pinched-cylinders
hypothesis: [zero-dimensional, countably-paracompact, isolated-point, enumeration, totally-separated, second-countable, perfectly-normal, locally-path-connected, weakly-locally-compact, sigma-compact]
hypothesis_phrase: '$d$ enumerates a discrete space $X$'
order: 1
witness: {X: 'ℕ', d: '(id : ℕ → ℕ)'}
witness_proofs:
  isolated-point: '⟨0, isOpen_discrete _⟩'
  enumeration: 'Function.surjective_id'
  sigma-compact: 'TopologyByExample.sigmaCompactSpace_of_countable'
example: 'the discrete space $\mathbb N$ with $d_n=n$'
example_name: 'the pinched cylinder over $\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.PinchedCylinderExamples
forms:
  subject: a pinched cylinder over an enumerated discrete space
---
## Definition

Take the [pinched cylinder](../../families/pinched-cylinders/index.md) over a discrete space $X$ with a sequence enumerating $X$. For example, take the [natural numbers](../discrete-naturals/index.md) with $d_n=n$. The line over $n$ meets the line over $n+1$ at height $n$.

A discrete space is zero-dimensional and countably paracompact.

## Description

The space is [path connected](../../families/pinched-cylinders/values/path-connected.md) and [locally path connected](../../families/pinched-cylinders/values/locally-path-connected.md). It is [second countable](../../families/pinched-cylinders/values/second-countable.md) and [weakly locally compact](../../families/pinched-cylinders/values/weakly-locally-compact.md). Deleting [the rational levels](../../families/pinched-cylinders/values/has-countable-dispersion-set.md) leaves a totally disconnected space.

Deleting $[d_0,-1]$ [disconnects the space](../../families/pinched-cylinders/values/has-cut-point.md).

The pinched cylinder has [covering dimension at most one](../../families/pinched-cylinders/values/dim-at-most-one.md).
