---
name: 'Sets containing all but finitely many points of every $B_\alpha$ accumulate at a point $e_\beta$'
status: lean
lean: TopologyByExample.GapSheets.exists_edge_mem_closure
order: 2
---
## Statement

Let $S\subseteq\mathbb N$ meet every $B_\alpha$ in a finite set. Then there is an ordinal $\alpha>0$ such that $e_\alpha$ lies in the closure of $(\mathbb N\setminus S)\times\{l\}$ for both $l=0$ and $l=1$.

## Proof

Let $L=S\cup A_0$. The set $A_0$ meets every $B_\alpha$ in a finite set: both $A_0\setminus A_\alpha$ and $A_\alpha\cap B_\alpha=\emptyset$ are finite. So $L$ meets every $B_\alpha$ in a finite set. By the defining property of the gap, $A_\alpha\setminus L$ is infinite for some $\alpha$. Let $\alpha$ be the least such ordinal. Then $\alpha>0$, since $A_0\subseteq L$.

Let $N(\beta,\alpha,F)$ be a basic neighbourhood of $e_\alpha$. The set $A_\beta\setminus L$ is finite, since $\beta<\alpha$. So $(A_\alpha\setminus A_\beta)\setminus L$ is infinite, and it is contained in $(A_\alpha\setminus A_\beta)\setminus S$. As $F$ is finite, for each $l$ there is a number $n\in(A_\alpha\setminus A_\beta)\setminus S$ with $(n,l)\notin F$. Then $(n,l)$ is a point of $N(\beta,\alpha,F)$ and of $(\mathbb N\setminus S)\times\{l\}$. $\blacksquare$
