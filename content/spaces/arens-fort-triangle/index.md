---
name: Arens–Fort triangle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨TopologyByExample.FilterExtension.pt none⟩"}
lean:
  type: TopologyByExample.ArensFortTriangle.Space
  module: TopologyByExample.Spaces.ArensFortTriangle
forms:
  subject: the Arens–Fort triangle
---
## Definition

Let $E_0,E_1,E_2$ be disjoint copies of $\mathbb N\times\mathbb N$, with indices taken modulo $3$. Write $(i,n,m)$ for the
point $(n,m)$ of $E_i$. The *$n$th column* of $E_i$ is $\{(i,n,m):m\in\mathbb N\}$. The underlying set is
$$
X=E_0\cup E_1\cup E_2\cup\{q_0,q_1,q_2,p\}.
$$
A set $U\subseteq X$ is open if the following hold.

- If $q_i\in U$, then $U$ contains all but finitely many points of each column of $E_i$, and all points of all but
  finitely many columns of $E_{i-1}$.
- If $p\in U$, then for each $i$ the set $U$ contains all but finitely many points of all but finitely many columns
  of $E_i$.

These sets are closed under finite intersections and arbitrary unions. The points of $E=E_0\cup E_1\cup E_2$ are
isolated. The neighbourhoods of $p$ in $E_i\cup\{p\}$ are those of the special point of the
[Arens–Fort space](../arens-fort-space/index.md).

Say that a set $T\subseteq E$ *converges* to a point $x$ if every open set containing $x$ contains all but finitely
many points of $T$. Two kinds of sets are used throughout.

- An infinite subset $T$ of a column of $E_i$ converges to $q_i$. The set $T\cup\{q_i\}$ is closed.
- An infinite set $T\subseteq E_i$ that meets every column in a finite set converges to $q_{i+1}$. The set
  $T\cup\{q_{i+1}\}$ is closed.

The convergence follows from the definition. In the second case note that only finitely many points of $T$ lie in any
finite number of columns. The complement of $T\cup\{q_i\}$ in the first case omits points of only one column, and the
complement of $T\cup\{q_{i+1}\}$ in the second case omits only finitely many points of each column. So both are open.
Every infinite subset of $E$ contains a set of one of these two kinds.

## Description

The space is [countable](countable.md), [compact](compact.md), [coherent](coherent.md),
[semiregular](semiregular.md) and [scattered](scattered.md). The set $X\setminus\{p\}$ is compact and
[not closed](kc-space.md), and still [every retract of $X$ is closed](closed-retracts.md). The space is
[not compactly generated](k2-space.md) and [not locally compact](locally-compact.md).
