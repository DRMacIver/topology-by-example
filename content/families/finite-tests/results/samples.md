---
name: 'Choosing countably many tests'
order: 8
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.SmallColumns.hull
---
## Statement

Suppose each test has countable range. Fix a subset $A$ of the tips
and finite test sets $J_y$. There is a countable $L\subseteq I$
with the following property for every finite $H\subseteq L$ and tip
$z$.

If some $x\in A$ agrees with $z$ on $H\cap J_x$, then some $t\in A$
with $J_t\subseteq L$ agrees with $z$ on $H\cap J_t$.

## Proof

Start with no tests. At each stage consider every finite $H$ in the
current countable set of tests. There are countably many possibilities
for the tuple $(p_i(z))_{i\in H}$ since it uses finitely many
countable ranges. For each tuple admitting such an $x$, choose one
witness $t$ and add all of $J_t$. Each stage remains countable.
Take $L$ to be the union after countably many steps. Every finite
$H\subseteq L$ is present at some finite stage. $\blacksquare$
