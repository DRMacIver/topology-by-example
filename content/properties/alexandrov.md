---
name: Alexandrov
aliases: [Alexandrov-discrete, finitely generated]
role: secondary
cross_ids:
  pi-base: P000090
lean: AlexandrovDiscrete X
lean_invariant: TopologyByExample.Homeomorph.alexandrovDiscrete_iff
forms:
  adjective: Alexandrov
  predicate: is Alexandrov
  negation: is not Alexandrov
  plural: are Alexandrov
  plural_negation: are not Alexandrov
---
## Definition

A space $X$ is **Alexandrov** if the intersection of every family of open subsets
of $X$ is open.

Equivalently, every point $x \in X$ has a smallest open neighbourhood, namely
the intersection $U_x$ of all open sets containing $x$. If $X$ is Alexandrov,
then $U_x$ is open; conversely, if each $U_x$ is open, then any intersection
$W$ of open sets satisfies $U_x \subseteq W$ for every $x \in W$, so
$W = \bigcup_{x \in W} U_x$ is open.

Equivalently, the union of every family of closed subsets of $X$ is closed, by
taking complements.

In particular every finite space and every discrete space is Alexandrov.

## Motivation

In an Alexandrov space each point has a smallest neighbourhood, and the topology is determined by the [specialisation preorder](../glossary/specialisation-preorder.md): the open sets are exactly the upper sets. Questions about these spaces become questions about preorders, and conversely every preorder gives such a space, with [T₀](t0.md) spaces corresponding to partial orders. Every [finite](../theorems/finite-implies-alexandrov.md) space is Alexandrov. The interesting examples have weak separation properties, since every [T₁ Alexandrov space is discrete](../theorems/alexandrov-t1-implies-discrete.md).
