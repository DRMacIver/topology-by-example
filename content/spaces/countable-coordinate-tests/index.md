---
name: Isolated tests of countable coordinate assignments
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CoordinateTests.Space
  module: TopologyByExample.Spaces.CoordinateTestCovers
forms:
  subject: the space of isolated tests of countable coordinate assignments
---
## Definition

Let $I=\mathcal P(\mathcal P(\mathbb N))$, $R=\mathcal P(I)$ and
$C=\mathbb N^R$. Take a point $x_r$ for each $r\in R$ and a point
$t(p,h)$ for each $p\in C$ and $h:C\to\mathbb N$. Call the $x_r$
feet and the $t(p,h)$ tests. The function $h$ records values for
all coordinates, including $p$. The coordinate $p$ determines
which neighbourhoods can contain this test.

Isolate all tests. For $F\subseteq C$ countable put
$$
U(r,F)=\{x_r\}\cup
 \{t(p,h):p\notin F,\ h(f)=f(r)\text{ for every } f\in F\}.
$$
Use these sets as a neighbourhood base at $x_r$.

## Description

This [completely normal](completely-normal.md) [$T_1$](t1.md)
[$P$-space](p-space.md) is [submaximal](submaximal.md), has
[finite Cantor–Bendixson rank](finite-cantor-bendixson-rank.md) and
[satisfies the $\Delta$ property](delta-set-space.md).
The cover by the $U(r,\varnothing)$ witnesses failure of both
[submetacompactness](submetacompact.md) and
[meta-Lindelöfness](meta-lindelof.md).
