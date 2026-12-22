---
name: A product of two compact finite-dimensional spaces is finite-dimensional
kind: transfer
operator: product
clauses:
- - ~arg1.compact
  - ~arg2.compact
  - ~arg1.finite-dimensional
  - ~arg2.finite-dimensional
  - result.finite-dimensional
status: lean
lean: TopologyByExample.CWComplexes.coveringDimLe_prod_compact
lean_proof: 'fun h1 h2 h3 h4 ↦ by let := h1; let := h2; obtain ⟨a, ha⟩ := h3.out; obtain ⟨b, hb⟩ := h4.out; exact ⟨⟨_, TopologyByExample.CWComplexes.coveringDimLe_prod_compact ha hb⟩⟩'
---

## Statement

If $X$ and $Y$ are [compact](../properties/compact.md) and
[finite-dimensional](../properties/finite-dimensional.md), then $X \times Y$ is finite-dimensional.

## Proof

Suppose that $\dim X \le a$ and $\dim Y \le b$, and let $(U_i)_{i < m}$ be a
finite open cover of $X \times Y$.

Let $x \in X$. Finitely many open boxes $V \times W$, each contained in some
$U_i$ and with $x \in V$, cover the compact set $\{x\} \times Y$. So there are an
open neighbourhood $G$ of $x$ (the intersection of the sets $V$) and a finite
open cover $(W_k)$ of $Y$ (the sets $W$) such that each $G \times W_k$ lies in
some $U_i$. As $X$ is compact, finitely many such neighbourhoods
$G_1, \dots, G_s$ cover $X$; let $(W_{jk})_k$ be the cover of $Y$ that belongs to
$G_j$.

Take an open shrinking $(G'_j)$ of $(G_j)$ in which each point of $X$ lies in at
most $a + 1$ sets and, for each $j$, an open shrinking $(W'_{jk})_k$ of
$(W_{jk})_k$ in which each point of $Y$ lies in at most $b + 1$ sets. The boxes
$G'_j \times W'_{jk}$ are open, cover $X \times Y$, and each lies in some $U_i$.
Assign each box to one such $U_i$, and let $V_i$ be the union of the boxes
assigned to $U_i$. Then $(V_i)_{i < m}$ is an open shrinking of $(U_i)_{i < m}$.

A point $(x, y)$ has $x \in G'_j$ for at most $a + 1$ indices $j$, and for each of
these $y \in W'_{jk}$ for at most $b + 1$ indices $k$. So it lies in at most
$(a + 1)(b + 1)$ of the sets $V_i$. Hence $X \times Y$ is finite-dimensional.
$\blacksquare$
