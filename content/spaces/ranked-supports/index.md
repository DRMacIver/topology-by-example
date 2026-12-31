---
name: The space of ranked supports
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RankedSupports.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RankedSupports.nontrivial}
lean:
  type: TopologyByExample.RankedSupports.Space
  module: TopologyByExample.Spaces.RankedSupports
forms:
  subject: the space of ranked supports
references:
  - source: tsaban-2026-d-space-v4
    locator: 'Theorem 1.1, Sections 2–3'
    note: 'The existence theorem in ZFC, with a closely related construction. Tsaban recursively adds countable closed discrete sets as points, using hereditarily countable sets in place of labelled trees.'
---
## Definition

A label is a well-founded rooted tree whose nodes carry countable
ordinals and whose children at each node are indexed by a subset of
$\mathbb N$. Write $I$ for the set of labels. The rank $r(a)$ of a
label $a$ is the ordinal written at its root. The support $S(a)$ is
the set of labels given by the subtrees rooted at its immediate
children. Write $x_a\in 2^I$ for the characteristic function of $S(a)$.

Admit labels by recursion on their rank. Admit $a$ precisely when
both of the following hold.

1. Each $d\in S(a)$ has already been admitted and $r(d)<r(a)$.
2. At each admitted $b$ of rank less than $r(a)$, some neighbourhood
   of $x_b$ in the cube contains $x_d$ for only finitely many
   $d\in S(a)$.

The space $X$ consists of the points $x_a$ for admitted labels $a$,
with the subspace topology from the cube. Several labels can give
the same point. In the second condition one counts labels, including
those giving the same point.

For any countable set of labels one can attach its members to a
new root of any prescribed rank. In particular, if $a$ is admitted,
every subset of $S(a)$ occurs as the support of an admitted label
of the same rank, since both conditions persist on passing to subsets.

## Description

This [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md)
space is [Lindelöf](lindelof.md), hence
[ultraparacompact](../../theorems/zero-dimensional-lindelof-implies-ultraparacompact.md).
It is [not a D-space](van-douwen-d-space.md). Choosing one label for
each point of a closed discrete set gives the support of a point
that escapes all the assigned neighbourhoods.
