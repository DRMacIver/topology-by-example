---
name: Separable proximal spaces are second countable
kind: implication
hypotheses:
- proximal
- separable
conclusion: second-countable
status: lean
lean: TopologyByExample.ProximalSpace.second_countable
---
## Statement

Separable proximal spaces are second countable.

## Proof

Fix a countable dense set $A$ and a winning strategy. For each finite history $h$ of points of $A$, choose a symmetric entourage $E_h$ whose square lies in the strategy's move $D_h$. For each pair $h,k$ choose a symmetric open entourage $F$ with $F^2\subseteq E_h\cap E_k$. Use all balls $F[d]$ for these countably many choices and $d\in A$.

Suppose none of these balls containing $x$ is contained in the open set $U\ni x$. Choose closed neighbourhoods $L\subseteq\operatorname{int}K\subseteq K\subseteq U$ of $x$. At each round use the pair consisting of the current history and the preceding history, repeating the empty history initially. Choose $d\in A$ with $x\in F[d]$. This open ball meets both $\operatorname{int} L$ and $X\setminus K$, so reply in $A$ inside the ball, alternating between these two sets.

Each reply is related to $x$ by both corresponding $E$'s, so successive replies satisfy the move constraint and $x$ lies in all the balls of the play. The sequence must converge, but its limit would belong both to $L$ and to the complement of $\operatorname{int}K$. Thus the proposed countable family is a base. $\blacksquare$
