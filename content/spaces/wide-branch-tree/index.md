---
name: Binary tree with the topology of branch complements
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WideBranchTree.Space
  module: TopologyByExample.Spaces.WideBranchTree
forms:
  subject: the binary tree with the topology of branch complements
---
## Definition

Let $\kappa$ be the least cardinal such that $2^\kappa>\mathfrak{c}$,
where $\mathfrak{c}=2^{\aleph_0}$. Such a cardinal exists by Cantor's
theorem. Regard $\kappa$ as the least ordinal of that cardinality, so
every proper initial segment has smaller cardinality.

For $\alpha<\kappa$, a *node at level $\alpha$* is a binary string on
$[0,\alpha]$, that is, a function from $[0,\alpha]$ to $\{0,1\}$.
Each function $b\colon\kappa\to\{0,1\}$ determines a *branch*
$$
B_b=\{b\!\restriction_{[0,\alpha]}:\alpha<\kappa\}.
$$
Let $X$ consist of all the nodes and two further points $p$ and $q$.
Take as a basis the singleton $\{q\}$ and the sets
$$
U_F=X\setminus\bigcup_{b\in F}B_b
$$
for finite families $F$ of functions $\kappa\to\{0,1\}$.
These sets cover $X$ since $U_\emptyset=X$. They are closed under
finite intersections since $U_F\cap U_G=U_{F\cup G}$ and $q\in U_F$.

## Description

The space is [Noetherian](noetherian.md) and has
[cardinality at most $\mathfrak{c}$](cardinality-at-most-c.md).
Every neighbourhood base at $p$ has
[more than $\mathfrak{c}$ members](weight-at-most-c.md).
The [isolated](has-isolated-point.md) [generic point](has-generic-point.md)
$q$ gives a [one-element $\pi$-base](../../theorems/hyperconnected-isolated-implies-countable-pi-weight.md).
