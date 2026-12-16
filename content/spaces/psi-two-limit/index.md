---
name: 'Two-limit $\Psi$-type space'
aliases: ['$\Psi_2$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SatW2PsiTwoLimit.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle07
forms:
  subject: 'the two-limit $\Psi$-type space'
---
## Definition

The underlying set $\Psi_2$ is the disjoint union of:

- isolated points $a_{m, k}$ (private to column $m$), $b_{n, k}$ (private to row $n$), and $d_{m, n}$ (shared by column $m$ and row $n$) for $m, n, k \in \mathbb{N}$;
- column limit points $p_m$ ($m \in \mathbb{N}$) and row limit points $q_n$ ($n \in \mathbb{N}$);
- two top limit points $c$ and $r$.

Write $A_m = \{p_m\} \cup \{a_{m, k} : k \in \mathbb{N}\} \cup \{d_{m, n} : n \in \mathbb{N}\}$ for the $m$-th column and $B_n = \{q_n\} \cup \{b_{n, k} : k \in \mathbb{N}\} \cup \{d_{m, n} : m \in \mathbb{N}\}$ for the $n$-th row. For $N \in \mathbb{N}$, set
$$
U_N = \{c\} \cup \bigcup_{m \ge N} A_m, \qquad V_N = \{r\} \cup \bigcup_{n \ge N} B_n.
$$
A subset $U \subseteq \Psi_2$ is open if:

- whenever $p_m \in U$, all but finitely many points of $A_m$ belong to $U$;
- whenever $q_n \in U$, all but finitely many points of $B_n$ belong to $U$;
- whenever $c \in U$, there is $N \in \mathbb{N}$ with $U_N \subseteq U$;
- whenever $r \in U$, there is $N \in \mathbb{N}$ with $V_N \subseteq U$.

These conditions are preserved under arbitrary unions and finite intersections, so they define a topology on $\Psi_2$.

## Description

Every point has a neighbourhood base of compact open sets, so the space is [locally compact](locally-compact.md) and hence [core-compact](../../theorems/locally-compact-implies-core-compact.md). The private points make the basic column, row, and tail neighbourhoods regular open, giving [semi-Hausdorff](semi-hausdorff.md) separation. The diagonal sequence $(d_{n, n})$ converges to both $c$ and $r$, so the space fails [unique sequential limits](unique-sequential-limits.md), [weak Hausdorffness](weak-hausdorff.md), and [closed retracts](closed-retracts.md).
