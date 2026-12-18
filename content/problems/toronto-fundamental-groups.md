---
name: Fundamental groups and small loops in Toronto spaces
origin: here
status: open
literature_search: 'Searches for Toronto spaces together with fundamental groups, homotopy and path connectedness found work on separation and cardinality, but no resolution of either question.'
properties: [toronto, finitely-generated-fundamental-group, semilocally-simply-connected]
combinations:
  - [toronto, ~finitely-generated-fundamental-group]
  - [toronto, ~semilocally-simply-connected]
references:
  - {source: van-mill-reed-1990-open-problems, locator: "Chapter 2, §1, Question 1.1, p. 15", note: "The classical Toronto problem"}
---
## Statement

Can a [Toronto space](../properties/toronto.md) have a
[fundamental group that is not finitely generated](../properties/finitely-generated-fundamental-group.md)
at some point?

Can a Toronto space fail to be
[semilocally simply connected](../properties/semilocally-simply-connected.md)?
Equivalently, can there be a point $x$ such that each neighbourhood
of $x$ contains a loop based at $x$ which is essential in the whole space?

## Discussion

The classical Toronto problem asks about discreteness for Hausdorff
spaces of cardinality $\aleph_1$. Here there is no separation axiom
or cardinality restriction.

Both questions require a nonconstant path. In a totally path
disconnected space the [fundamental groups](../theorems/totally-path-disconnected-implies-finite-fundamental-group.md)
are trivial and [semilocal simple connectedness](../theorems/totally-path-disconnected-implies-semilocally-simply-connected.md)
holds. This excludes [countable $T_1$ spaces](../theorems/countable-t1-paths-constant.md).

The [cofinite topology](../theorems/has-cofinite-topology-implies-toronto.md)
provides Toronto spaces in every cardinality. Even when these spaces
admit nonconstant paths, all their
[positive homotopy groups vanish](../theorems/cofinite-positive-homotopy-groups.md).
In particular every loop contracts in the whole space, so these spaces
answer neither question affirmatively.
