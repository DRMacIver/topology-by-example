---
name: The product of a Menger space and a compact space is Menger
kind: transfer
operator: product
clauses:
  - [~arg1.menger, ~arg2.compact, result.menger]
status: lean
lean: TopologyByExample.SatX3.wins_prod_compact
lean_proof: "fun h1 h2 ↦ @TopologyByExample.SatX3.wins_prod_compact X Y _ _ h2 h1"
---
## Statement

If $X$ is [Menger](../properties/menger.md) and $Y$ is [compact](../properties/compact.md), then
$X \times Y$ is Menger.

## Proof

Let $\mathcal{U}_0, \mathcal{U}_1, \dots$ be open covers of $X \times Y$. For each $n$ let $\mathcal{V}_n$
be the family of open sets $W \subseteq X$ such that $W \times Y$ lies in the union of finitely many
members of $\mathcal{U}_n$. This is an open cover of $X$: given $x$, the compact set $\{x\} \times Y$
lies in the union of finitely many members of $\mathcal{U}_n$, an open set, and by the tube lemma it
contains $W \times Y$ for some open $W \ni x$. Since $X$ is Menger, choose finite $\mathcal{W}_n \subseteq
\mathcal{V}_n$ with $\bigcup_n \mathcal{W}_n$ covering $X$. For each $W \in \mathcal{W}_n$ choose finitely
many members of $\mathcal{U}_n$ whose union contains $W \times Y$. Altogether these finitely many members
for each $n$ cover $X \times Y$, since each point $(x,y)$ has $x \in W$ for some $W \in \mathcal{W}_n$ and
some $n$. $\blacksquare$
