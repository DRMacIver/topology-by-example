---
name: 'Well-based spaces have property $\alpha_1$'
kind: implication
hypotheses: [well-based]
conclusion: alpha-1
status: lean
lean: TopologyByExample.alpha_one_of_wellBased
---
## Statement

Well-based spaces have property $\alpha_1$.

## Proof

Let $S_n$ be countably infinite sets converging to $x$, and put
$S=\bigcup_n S_n$.

*Countable local basis.* Choose a decreasing neighbourhood basis
$(U_n)$ at $x$, repeating terms if necessary. Take $A=\bigcup_n (S_n\cap U_n)$.
This omits only finitely many points of each $S_n$, and outside any
$U_k$ it has only finitely many points from each of the finitely many
terms with $n<k$.

*No countable local basis.* Any countable intersection of neighbourhoods of $x$ is a
neighbourhood. Indeed, choose a member of the decreasing well-ordered
basis in each neighbourhood. Their indices cannot be cofinal, since
that would give a countable basis. A common upper bound gives a basic
neighbourhood inside the intersection.

For each $y\in S$ omitted by some neighbourhood of $x$, choose one
omitting it. Their intersection $V$ is a neighbourhood and $V\cap S$
lies in every neighbourhood of $x$. Thus $A=V\cap S$ converges to $x$
and contains all but finitely many points of each $S_n$. $\blacksquare$
