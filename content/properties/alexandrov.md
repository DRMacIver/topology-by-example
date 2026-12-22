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

Alexandrov spaces provide a direct correspondence between topology and order theory: the specialisation preorder on an Alexandrov space completely determines its topology, and conversely every preorder defines an Alexandrov topology whose open sets are the upward-closed sets. In particular, [$T_0$](t0.md) Alexandrov spaces correspond bijectively to partially ordered sets, while every [$T_1$](t1.md) Alexandrov space is [discrete](discrete.md). Because arbitrary intersections of open sets remain open, Alexandrov spaces are a rich source of finite and infinite non-Hausdorff examples in general topology and domain theory.
