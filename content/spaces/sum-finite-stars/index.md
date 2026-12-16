---
name: Sum of finite stars of every positive size
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrbitArray.Point true
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle07
forms:
  subject: the sum of finite stars of every positive size
---
## Definition

Take $X=\{(n,k)\in\mathbb N^2:k\le n\}$.
Declare a set open when, for each $n$, it contains the whole row
$R_n=\{(n,k):0\le k\le n\}$ whenever it contains $(n,0)$. Thus the
points other than the centre of each star are isolated. The condition
is preserved by unions and intersections.

## Description

This space has [finite Cantor–Bendixson rank](finite-cantor-bendixson-rank.md).
It is [countable](countable.md) and has
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
