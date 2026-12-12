---
name: "$\\alpha_{1.5}$ implies $\\alpha_{2}$"
kind: implication
hypotheses: [alpha-1-5]
conclusion: alpha-2
status: lean
lean: TopologyByExample.Alpha.half_two
---
## Statement

$\alpha_{1.5}$ implies $\alpha_{2}$.

## Proof

Choose distinct points $p_{ink}\in S_i$ for all triples of natural numbers
$(i,n,k)$. Enumerate the triples and at each step avoid the finitely many
points already used. Write $B_{in}=\{p_{ink}:k\in\mathbb N\}$ and put
$T_n=\bigcup_{i\le n} B_{in}$. The $T_n$ are pairwise disjoint and each
converges to $x$, since only finitely many converging sets occur in this union.

Apply $\alpha_{1.5}$ to obtain a converging set $A$ containing all but
finitely many points of $T_n$ for infinitely many $n$. For each $i$,
choose such an $n\ge i$. Then $A$ contains all but finitely many points
of the infinite set $B_{in}\subseteq S_i$. $\blacksquare$
