---
value: true
status: lean
lean: instance
---
The space is T₁, because its topology is finer than that of a subspace of $\beta\mathbb N$. [Limit point compact T₁ spaces are countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md), so it suffices to find an accumulation point for every infinite set $B\subseteq E$.

Let $B_\alpha\subseteq B$ be countably infinite. No element of $B_\alpha$ is principal, so $\ell(p_\alpha)=0$. Let $V$ be an open neighbourhood of $p_\alpha$ in $\beta\mathbb N$. Then $N(p_\alpha,V)=E\cap V$. Since $p_\alpha\in\overline{B_\alpha}\setminus B_\alpha$, this set contains a point of $B_\alpha$, which is different from $p_\alpha$. $\blacksquare$
