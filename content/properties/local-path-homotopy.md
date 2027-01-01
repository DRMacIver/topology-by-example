---
name: Local homotopy of parallel paths
role: secondary
counted: false
lean: TopologyByExample.CWComplexes.SemilocallySimple (X)
lean_invariant: TopologyByExample.CWComplexes.SemilocallySimple.congr
forms:
  noun: local homotopy of parallel paths
  predicate: has local homotopy of parallel paths
  negation: does not have local homotopy of parallel paths
  plural: have local homotopy of parallel paths
  plural_negation: do not have local homotopy of parallel paths
---
## Definition

Two paths are *parallel* if they have the same initial point and the same
final point. A space $X$ has **local homotopy of parallel paths** if
every $x\in X$ has an open neighbourhood $U$ such that any two parallel
paths in $U$ are homotopic in $X$ with both endpoints fixed.

## Motivation

The endpoints can lie anywhere in $U$. Taking one path to be the constant
path at $x$ gives [semilocal simple connectivity](../theorems/local-path-homotopy-semilocally-simply-connected.md).
In a [locally path connected](locally-path-connected.md)
space one can [reduce the comparison to loops based at $x$](../theorems/locally-path-connected-semilocal-path-homotopy.md).
The condition also follows from [a contraction of a neighbourhood in the ambient space](../theorems/semilocally-contractible-local-path-homotopy.md).
It lets one [assign group elements to small path segments](../theorems/order-two-partial-lifts.md)
using just their endpoints within a given neighbourhood.
