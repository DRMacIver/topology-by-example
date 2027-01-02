---
name: 'The partial transversal dichotomy upgrades $\alpha_4$ to $\alpha_3$'
kind: implication
hypotheses: [alpha-4, partial-transversal-dichotomy]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_four_partial
lean_proof: TopologyByExample.Alpha.three_of_four_partial h1 h2
---
## Statement

Every [$\alpha_4$](../properties/alpha-4.md) space satisfying the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Let $(S_n)$ be countably infinite sets converging to $x$. First take
pairwise disjoint infinite subsets $R_n\subseteq S_n$. To do this,
enumerate $\mathbb N^2$ and at step $(n,k)$ choose a point of $S_n$
distinct from all earlier choices. Let $R_n$ consist of the points
chosen for index $n$.

For every thinning $(T_n)$ of $(R_n)$, property $\alpha_4$ gives a set
converging to $x$ that meets infinitely many $T_n$. Picking one point
in each nonempty intersection gives an infinite partial transversal
converging to $x$. Its domain can depend on the thinning.

The dichotomy now gives a set converging to $x$ that meets infinitely
many $R_n$ in infinite sets. Restrict it to $\bigcup_n R_n$ to obtain
a countably infinite witness for the original $(S_n)$. $\blacksquare$
