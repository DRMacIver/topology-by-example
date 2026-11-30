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

Equivalently, every point $x$ of $X$ has a smallest open neighbourhood, the
intersection of all open sets containing $x$: if $X$ is Alexandrov this
intersection is open, and conversely, if every point has a smallest open
neighbourhood $U_x$, the intersection of a family of open sets is the union of
the sets $U_x$ over its points $x$, so it is open.

Equivalently, the union of every family of closed subsets of $X$ is closed, by
taking complements.

In particular every finite space and every discrete space is Alexandrov.
