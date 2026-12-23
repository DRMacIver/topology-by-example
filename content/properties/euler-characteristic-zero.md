---
name: Vanishing Euler characteristic
aliases: [has vanishing Euler characteristic, Euler characteristic zero]
role: secondary
lean: TopologyByExample.EulerCharacteristicZeroSpace X
lean_invariant: TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff
forms:
  noun: vanishing Euler characteristic
  predicate: has vanishing Euler characteristic
  negation: does not have vanishing Euler characteristic
  plural: have vanishing Euler characteristic
  plural_negation: do not have vanishing Euler characteristic
---
## Definition

A space $X$ **has vanishing Euler characteristic** if there exists a degree
$N \ge 0$ such that $H_n(X; \mathbb{Q}) = 0$ for all $n \ge N$, each rational
singular homology group $H_n(X; \mathbb{Q})$ is finite-dimensional over
$\mathbb{Q}$, and the Euler characteristic
$$\chi(X) = \sum_{n=0}^{N-1} (-1)^n \dim_{\mathbb{Q}} H_n(X; \mathbb{Q})$$
is equal to $0$.

The empty space has vanishing Euler characteristic, whereas no
[rationally acyclic](rationally-acyclic.md) space does, since its Euler
characteristic is $1$.

## Motivation

The Euler characteristic of a space with finite-dimensional total rational homology is the alternating sum of its Betti numbers, and is one of the simplest homotopy invariants. Its vanishing is a natural case to single out: it holds for the [circle](../spaces/circle/index.md) and the [torus](../spaces/torus/index.md), and fails for the [sphere](../spaces/sphere/index.md). It also fails for every [rationally acyclic](../theorems/rationally-acyclic-implies-not-euler-characteristic-zero.md) space, whose Euler characteristic is 1.
