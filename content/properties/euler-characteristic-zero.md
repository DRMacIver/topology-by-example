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

The Euler characteristic is one of the oldest and most robust homotopy invariants, extending the alternating sum of vertices, edges, and faces of a polyhedron to arbitrary spaces with finite-dimensional rational homology. Its vanishing is a primary obstruction in algebraic and differential topology: for instance, a closed smooth [manifold](topological-manifold.md) admits a nowhere-vanishing vector field if and only if its Euler characteristic is zero, and spaces such as the circle and the torus share this property. It sits naturally alongside finiteness conditions on homology such as [finitely generated homology](finitely-generated-homology.md).
