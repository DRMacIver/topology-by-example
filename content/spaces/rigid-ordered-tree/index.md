---
name: Rigid ordered tree
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.OrderedTree.X
  module: TopologyByExample.Spaces.RigidTreeProperties
forms:
  subject: the rigid ordered tree
---
## Definition

Fix a large alphabet and label each finite word $x$ over it by a regular uncountable cardinal
$\kappa(x)$, distinct words receiving distinct labels. The children of $x$ lie on both sides of
$x$, each child having a rank below $\kappa(x)$, with many children of every rank. On the left the
children form a well-ordered set increasing towards $x$, ordered by rank first, so that children of
higher rank lie closer to $x$; the right side is the mirror image. Two words are compared at the
first place where they differ, using the order of the children there (with a word placed between
its left and its right children), so that the set of words extending a given word is an interval.
The space is this linearly ordered set with its order topology.

## Description

The space is [linearly orderable](linearly-orderable.md). For each word $y$ and each rank, the open
interval between the left and the right child of $y$ of that rank consists of words extending $y$;
so the set of words extending a given word is open. Every countable set is closed, and the least
size of a set accumulating at $x$ without containing it is $\kappa(x)$; since the labels are
distinct, the space is [rigid](rigid.md).
