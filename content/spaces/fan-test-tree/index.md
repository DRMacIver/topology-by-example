---
name: Fan test tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "(isEmpty_or_nonempty _).resolve_left fun _ ↦ TopologyByExample.FanTests.Tree.not_lindelof inferInstance"}
lean:
  type: TopologyByExample.FanTests.Tree
  module: TopologyByExample.Spaces.FanTestTree
forms:
  subject: the fan test tree
---
## Definition

Use the cube $P$, centre $p$, marks $e_i$, defective points $B$ and
ultrafilter $\mathcal F$ of the [sequential bridge tree](../sequential-bridge-tree/index.md).
A *test* consists of $x\in B\cup\{p\}\cup\{e_i:i\in I\}$, a sequence
$u_n\in B$ converging to $x$ in $P$, and an index in
$\mathcal P(\mathcal P(\mathcal P(\mathbb R)))$ to allow repeated copies.

Begin with the apexes $a_i$. At each vertex $w$ introduce a child $c(w,z)$
for every $z\in B$. Write $r_w(z)=c(w,z)$, $r_w(p)=w$ and $r_w(e_i)=a_i$.
For each test and each term $n$ take a fresh
[punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md).
On a fixed leg over an endpoint of a deleted interval, identify the point
$q$ at height $1/4$ with $c(w,u_n)$. Call the point at height zero on
this leg the *foot*. All points other than $q$ are new vertices.
Repeat at each new vertex, including the children, through all finite stages.

A set is open if its inverse image on each fan is open and, for each test
at $w$, whenever it contains $r_w(x)$ it contains all but finitely many
of the corresponding feet.

## Description

This [perfectly normal](perfectly-normal.md), [paracompact](paracompact.md)
space is [sequential](sequential.md) and [biconnected](biconnected.md).
It has [no countable dispersion set](has-countable-dispersion-set.md).
The feet force convergence of the clopen labels at the children while
allowing the children themselves to form a closed discrete set.
