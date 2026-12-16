---
name: Rigid Dowker space with labelled trees
construction: base
lean:
  type: TopologyByExample.RigidDowker.Space
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the rigid Dowker space with labelled trees
---
## Definition

Let $D$ be [Balogh's Dowker space](../balogh-dowker/index.md). Use the
alphabet $I$ and labelling of the
[rigid cardinal tree](../rigid-cardinal-tree/index.md).
Choose an injection $c:D\to I$, possible since $|D|=\mathfrak c$.
A point $x=(d,w)$ consists of $d\in D$ and a finite word $w$ over $I$.
Give $x$ the label $\kappa(x)$ of the word $c(d)w$. Its children are
the points $(d,iw)$ for $i\in I$. The points with empty word are the
roots, identified with $D$.

A subset is open if its trace on the roots is open in $D$ and for each
of its points $x$ it omits fewer than $\kappa(x)$ of the immediate
children of $x$. These conditions pass to arbitrary unions and finite
intersections, since each label is infinite.

## Description

The [normal](normal.md) [$T_1$](t1.md) space contains a closed copy
of $D$, so it [fails countable metacompactness](countably-metacompact.md)
and is a Dowker space. The distinct labels on a dense open set force
[rigidity](rigid.md).
