---
name: Locally connected
aliases: []
cross_ids:
  steen-seebach: locally-connected
  pi-base: P000041
  mathlib: LocallyConnectedSpace
lean: LocallyConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyConnectedSpace_iff
definition_note:
  note: >-
    The prose definition (every neighbourhood of a point contains an open connected set containing
    the point) is the formal one, a neighbourhood basis of open connected sets at every point, in
    the form locallyConnectedSpace_iff_subsets_isOpen_isConnected. Connected here means nonempty
    and preconnected, and the sets contain the point, so nonemptiness is automatic. The
    equivalent forms on the page are locallyConnectedSpace_iff_connectedComponentIn_open
    (components of open sets are open) and locallyConnectedSpace_iff_connected_basis
    (neighbourhood bases of connected, not necessarily open, sets).
  lean: [locallyConnectedSpace_iff_subsets_isOpen_isConnected, locallyConnectedSpace_iff_connectedComponentIn_open, locallyConnectedSpace_iff_connected_basis]
references:
  - {source: willard, locator: "27.7, 27.9", note: "definition, and the characterisation by components of open sets"}
forms:
  adjective: locally connected
  predicate: is locally connected
  negation: is not locally connected
  plural: are locally connected
  plural_negation: are not locally connected
---
## Definition

A space $X$ is **locally connected** if every point has a neighbourhood base of
open [connected](connected.md) sets: for every point $x \in X$ and every
neighbourhood $N$ of $x$ there is an open connected set $U$ with
$x \in U \subseteq N$.

For a subset $W \subseteq X$ and a point $x \in W$, the *component* of $x$ in $W$
is the union of all connected subsets of $W$ that contain $x$. It is connected,
since a union of connected sets with a common point is connected, so it is the
largest connected subset of $W$ containing $x$.

Equivalently, for every open set $W \subseteq X$, the components of the points of
$W$ in $W$ are open.

- Suppose that $X$ is locally connected, and let $C$ be the component of $x$ in
  the open set $W$. For $y \in C$ there is an open connected set $U$ with
  $y \in U \subseteq W$. Then $C \cup U$ is connected, being the union of two
  connected sets with the common point $y$, and it lies in $W$ and contains $x$, so
  $U \subseteq C$. So $C$ contains an open set around each of its points, and it
  is open.
- Conversely, let $N$ be a neighbourhood of $x$, and let $W$ be its interior,
  an open set containing $x$. The component of $x$ in $W$ is open and connected,
  contains $x$, and lies in $N$.

Equivalently, every point has a neighbourhood base of connected sets: every
neighbourhood of a point $x$ contains a connected neighbourhood of $x$. An open
connected set containing $x$ is such a neighbourhood. Conversely, suppose
that every point has such a base. Let $W$ be open and let $C$ be the component
in $W$ of some point of $W$. For $y \in C$, some connected neighbourhood $M$ of $y$
lies in $W$; then $C \cup M$
is connected, so $M \subseteq C$. So $C$ is a neighbourhood of each of its
points, hence open, and the previous characterisation applies.

## Motivation

In a locally connected space every point has arbitrarily small connected neighbourhoods. It follows that the [components are open](../theorems/locally-connected-implies-open-components.md), so the space is the disjoint sum of its components. Every [locally path connected](../theorems/locally-path-connected-implies-locally-connected.md) space is locally connected. The property is independent of [connectedness](connected.md): the [topologist's sine curve](../spaces/topologists-sine-curve/index.md) is connected but not locally connected, and an infinite [discrete](../theorems/discrete-implies-locally-connected.md) space is locally connected but not connected.
