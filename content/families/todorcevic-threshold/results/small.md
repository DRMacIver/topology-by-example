---
name: 'Weakly separated subspaces of the lower power'
order: 3
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.small
---
## Statement

Let $n\geq0$. Every weakly separated subspace $S$ of $X_n^n$ has cardinality less than $\mathfrak b$. Here *weak separation* means that there are relative open neighbourhoods $V_x$ of the points $x\in S$ such that for distinct $x,y$ at least one of $x\notin V_y$ and $y\notin V_x$ holds.

## Proof

If $|S|\geq\mathfrak b$, choose distinct points $x(a)\in S$ for $a<\Gamma$. Write $V_{x(a)}=S\cap U_a$ for $U_a$ open in $X_n^n$. By [mutual membership](mutual-pair.md) some distinct $a,b$ satisfy $x(a)\in U_b$ and $x(b)\in U_a$. Both points lie in $S$, so each lies in the other's assigned relative neighbourhood, a contradiction. $\blacksquare$
