---
name: Rigid cardinal-labelled tree
aliases: []
construction: base
lean:
  type: TopologyByExample.Spaces.RigidTree.Tree
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the rigid cardinal-labelled tree
---
## Definition

Fix an infinite set $I$ whose cardinality $\lambda$ is a fixed point of the aleph function
($\aleph_\lambda = \lambda$) greater than $2^{\mathfrak c}$, and label every finite word $x$
over $I$ by an uncountable successor cardinal $\kappa(x) \le \lambda$, distinct words receiving
distinct labels. The points of the space $T$ are the finite words; the children of $x$ are the
words $ix$ with $i \in I$. For a word $x$ and a set $S \subseteq I$, let $B(x, S)$ consist of $x$
together with every word extending some child $ix$ with $i \notin S$. A set $U$ is open if every
$x \in U$ has some $B(x, S) \subseteq U$ with $|S| < \kappa(x)$.

## Description

Each set $B(x, S)$ with $|S| < \kappa(x)$ is clopen, so $T$ is
[zero-dimensional](zero-dimensional.md) and [$T_1$](t1.md). Every countable set is closed and
there are no isolated points. The least size of a set accumulating at $x$ without containing it
is $\kappa(x)$; since a homeomorphism preserves this number and the labels are distinct, $T$ is
[rigid](rigid.md).
