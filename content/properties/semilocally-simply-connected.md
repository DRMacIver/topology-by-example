---
name: Semilocally simply connected
role: main
cross_ids:
  pi-base: P000229
lean: TopologyByExample.LocalHomotopy.SemiSimple (X)
lean_invariant: TopologyByExample.LocalHomotopy.SemiSimple.congr
forms:
  adjective: semilocally simply connected
  predicate: is semilocally simply connected
  negation: is not semilocally simply connected
  plural: are semilocally simply connected
  plural_negation: are not semilocally simply connected
---
## Definition

A space $X$ is **semilocally simply connected** if each point $x$ has a
neighbourhood $U$ such that every loop in $U$ based at $x$ contracts in
$X$ through loops based at $x$.

## Motivation

At $x$ the condition concerns only loops based at $x$. In a
[locally path connected](locally-path-connected.md) space this already gives
[local homotopy of parallel paths](../theorems/locally-path-connected-semilocal-path-homotopy.md).
The [antipodal sequence space with a cocountable point](../spaces/antipodal-sequences-with-cocountable-point/semilocally-simply-connected.md)
is semilocally simply connected but [fails the stronger condition](local-path-homotopy.md).

For a nonempty connected locally path connected space, semilocal simple
connectivity decides whether there is a [simply connected](simply-connected.md)
covering space. It holds in every space that is
[weakly locally simply connected](../theorems/weakly-locally-simply-connected-implies-semilocally-simply-connected.md)
or [$LC^1$](../theorems/lc-one-implies-semilocally-simply-connected.md).
The [Hawaiian earring](../spaces/hawaiian-earring/semilocally-simply-connected.md)
fails it because every neighbourhood of the common point contains an
essential loop based there.
