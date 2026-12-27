---
name: 'Counting branches over countable alphabets'
order: 4
status: lean
lean: TopologyByExample.ThinBranch.degree
---
## Statement

For each infinite cardinal $\kappa$, the Lindelöf degree of $G$ is
at most $\kappa$ if and only if $|B\cap S^{\mathbb N}|\le\kappa$
for every countable $S\subseteq I$.

## Proof

*From the branch bound to the degree bound.* We show that in any
open cover of $G$ the sums of $n$ generators can be covered by at
most $\kappa$ members. The case $n=0$ needs just one member.

For the step from $n$ to $n+1$, choose a basic neighbourhood inside
one cover member at each sum of $n+1$ finite chains. Construct a
countable alphabet $S$ closed under the letters of the chosen tests
as in the [argument for generators](covers.md), using tuples of
$n+1$ finite nodes at each stage.

Any sum with no infinite summand entirely over $S$ agrees on $T_S$
with a sum of $n+1$ finite chains over $S$. Thus countably many
chosen members suffice for all these sums. Each remaining sum
belongs to a translate of the preceding level by some $P(b)$ with
$b\in B\cap S^{\mathbb N}$. Apply induction to the translated
cover for each of these at most $\kappa$ possibilities. This proves
the step. Take the union over $n$.

*From the degree bound to the branch bound.* Partition $G$ by
agreement on $T_S$. Each cell is open and distinct branches over $S$
give points in different cells. Thus there are at most $\kappa$
such branches. $\blacksquare$
