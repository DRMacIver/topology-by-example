---
value: true
status: lean
lean: TopologyByExample.TestLayerColumns.countablyMetacompact
---
List a countable open cover as $(U_n)_{n\in\mathbb N}$, repeating
members if necessary. The cover is nonempty since $Q$ is nonempty.
Each $B_i$ is a copy of a closed subspace of the
[compact space](compact-open-basis.md) $Q$. Choose $c(i)$ such that
$U_0,\ldots,U_{c(i)}$ cover $B_i$. This gives a colouring $c\in D$.

Set
$$
W_i=A_{i,c}\cup B_i,\qquad
V_n=U_n\cap\bigcup_{c(i)\ge n}W_i .
$$
Each $W_i$ is open since $p(B_i)\subseteq A_{i,c}$. The $V_n$ are
open and cover $B$. If $W_i$ and $W_j$ meet then $c(i)=c(j)$.
For a common upper point $q$, some matching test must contain both
$(i,c)$ and $(j,c)$, by intersecting the corresponding two members
of $q$. For a common lower point $i=j$.

Thus at a point of $W_i$ only the $V_n$ with $n\le c(i)$ can occur.
Points outside all $W_i$ occur in none. Adjoin finitely many original
cover members covering $Q$ to obtain a point-finite open refinement.
$\blacksquare$
