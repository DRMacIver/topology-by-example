---
name: The product of a paracompact space and a compact space is paracompact
kind: transfer
operator: product
clauses:
  - [~arg1.paracompact, ~arg2.compact, result.paracompact]
status: lean
lean: TopologyByExample.paracompactSpace_prod_of_compactSpace
lean_proof: fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace
---
## Statement

If $X$ is [paracompact](../properties/paracompact.md) and $Y$ is compact, then $X \times Y$ is paracompact.

## Proof

Let $\mathcal{W}$ be an open cover of $X \times Y$.

*Step 1: every $x \in X$ has an open neighbourhood $U_x$ such that $U_x \times Y$ is covered by finitely many open boxes, each contained in a member of $\mathcal{W}$.* For each $y \in Y$ choose a member of $\mathcal{W}$ containing $(x, y)$ and an open box $A_y \times B_y$ inside it containing $(x, y)$. The open sets $B_y$ cover the compact space $Y$, so finitely many of them, $B_{y_1}, \dots, B_{y_k}$, cover $Y$. Let $U_x = A_{y_1} \cap \dots \cap A_{y_k}$ (all of $X$ if $k = 0$, which happens only when $Y$ is empty). It is open and contains $x$, and $U_x \times Y$ is covered by the boxes $U_x \times B_{y_i}$, each of which lies in $A_{y_i} \times B_{y_i}$ and so in a member of $\mathcal{W}$.

*Step 2: a locally finite refinement.* The sets $U_x$, $x \in X$, cover $X$. Let $\mathcal{O}$ be a locally finite family of open subsets of $X$ that covers $X$ and refines this cover, and for each $O \in \mathcal{O}$ choose $x(O)$ with $O \subseteq U_{x(O)}$ and boxes $U_{x(O)} \times B_1, \dots, U_{x(O)} \times B_k$ as in Step 1. Let $\mathcal{V}$ be the family of the sets $O \times B_i$ for $O \in \mathcal{O}$ and $i \le k$ (with $k$ depending on $O$). Each is open and lies in $U_{x(O)} \times B_i$, hence in a member of $\mathcal{W}$. They cover $X \times Y$: if $(a, b) \in X \times Y$, then $a \in O$ for some $O \in \mathcal{O}$, and $b \in B_i$ for some $i$, since the sets $B_i$ cover $Y$. The family is locally finite: for $(a, b) \in X \times Y$, the point $a$ has a neighbourhood $N$ in $X$ meeting only finitely many members of $\mathcal{O}$, and the neighbourhood $N \times Y$ of $(a, b)$ meets only the sets $O \times B_i$ coming from those members, of which there are finitely many. $\blacksquare$
