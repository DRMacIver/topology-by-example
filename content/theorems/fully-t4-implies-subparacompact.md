---
name: 'Fully $T_4$ spaces are subparacompact'
kind: implication
hypotheses: [fully-t4]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Refinements.subpara_of_fully_t4
cross_ids:
  pi-base: [T000729]
---
## Statement

Every fully $T_4$ space is subparacompact.

## Proof

Well-order the given cover $(U_i)$ and call it $\mathcal V_0$.
Choose $\mathcal V_{n+1}$ successively so each point star at this
level lies in a member of $\mathcal V_n$. Write $B_n(x)$ for the
star of $x$ at level $n$. If $x\in B_{n+1}(y)$ then
$B_{n+1}(y)\subseteq B_n(x)$, since a member of $\mathcal V_n$
containing the former star also contains $x$.

At stage $n$ label each $y$ by the first index $i$ with
$B_{n+1}(y)\subseteq U_i$. Group the smaller open stars $B_{n+2}(y)$ by label, taking
the union within each group. This gives an open refinement of the
original cover.

Fix $x$. Take the least index $i$ for which $B_n(x)\subseteq U_i$
at some level $n$, and fix such an $n$. If $x\in B_{n+2}(y)$, then
$$
B_{n+2}(x)\subseteq B_{n+1}(y)\subseteq B_n(x)\subseteq U_i.
$$
Indeed $y\in B_{n+2}(x)$ by symmetry, while $x\in B_{n+1}(y)$
since the stars decrease with the level.
Thus the label of $y$ must be $i$, so $x$ is covered exactly once
at this stage. $\blacksquare$
