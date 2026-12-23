---
name: Path connected
aliases: [pathwise connected]
cross_ids:
  steen-seebach: path-connected
  pi-base: P000037
lean: TopologyByExample.PathPreconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.pathPreconnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding
    (TopologyByExample.pathPreconnectedSpace_iff). There is no Mathlib cross-id: Mathlib's
    PathConnectedSpace additionally requires the space to be nonempty, and the Mathlib crosswalk
    records the book's property as IsEmpty X ∨ PathConnectedSpace X, which is equivalent to this
    class by TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.
  lean: [TopologyByExample.pathPreconnectedSpace_iff, TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace]
references:
  - {source: willard, locator: "27.1", note: "definition, as pathwise connected spaces"}
  - {source: steen-seebach-2e, locator: "p. 29", note: "calls one-to-one paths arcs, and defines injective path connectedness by them"}
forms:
  adjective: path connected
  predicate: is path connected
  negation: is not path connected
  plural: are path connected
  plural_negation: are not path connected
---
## Definition

A *path* in a space $X$ from $x$ to $y$ is a continuous map
$\gamma : [0, 1] \to X$ with $\gamma(0) = x$ and $\gamma(1) = y$; the points $x$
and $y$ are then *joined* by $\gamma$. A space $X$ is **path connected** if any two
points of $X$ are joined by a path. In particular the empty space is path
connected.

A subset $A \subseteq X$ is *path connected* if any two points of $A$ are joined
by a path in $X$ whose values all lie in $A$.

If $X$ is nonempty, equivalently, some point $x_0$ is joined by a path to every
point of $X$. Indeed, if $\gamma$ is a path from $x_0$ to $x$ and $\delta$ is a
path from $x_0$ to $y$, then the map that sends $t \le 1/2$ to $\gamma(1 - 2t)$
and $t \ge 1/2$ to $\delta(2t - 1)$ is continuous, since its two pieces are
continuous on the closed sets $[0, 1/2]$ and $[1/2, 1]$ and agree at $1/2$, where
both take the value $x_0$; it is a path from $x$ to $y$.

## Motivation

Path connectedness is the geometric strengthening of [connectedness](connected.md) that underlies algebraic topology: in a path connected space, the fundamental group is independent of the choice of basepoint up to isomorphism. Every path connected space is connected, but the converse fails for spaces such as the [topologist's sine curve](../spaces/topologists-sine-curve/index.md). In spaces with [open path components](open-path-components.md)—in particular, in [locally path connected](locally-path-connected.md) spaces such as manifolds—connectedness and path connectedness coincide.

## Conventions

- A space is [injectively path connected](injectively-path-connected.md) when any two distinct points are
  joined by an injective path; some authors additionally require the path to be
  a homeomorphism onto its image. Either property implies path connectedness
  (see [injectively path connected spaces are path connected](../theorems/injectively-path-connected-implies-path-connected.md)),
  but not conversely: in the two-point space $\{0, 1\}$ whose open sets are
  $\emptyset$, $\{1\}$ and $\{0, 1\}$, the map sending $t < 1$ to $1$ and $1$ to
  $0$ is a path from $1$ to $0$ (the preimages of the open sets are $\emptyset$,
  $[0, 1)$ and $[0, 1]$), so $1$ is joined by a path to every point and the
  space is path connected, but no map from the infinite set $[0, 1]$ to a
  two-point set is injective.
