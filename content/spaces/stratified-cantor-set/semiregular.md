---
value: true
status: lean
lean: instance
---
The space $C$ is regular, [hence semiregular](../../theorems/regular-implies-semiregular.md). We
verify the condition on $P$ in the theorem that
[refining by a separative dense stratification preserves semiregularity](../../theorems/dense-stratification-semiregular.md).
Let $p,q\in P$ be such that every $s\geq q$ has an upper bound in common with $p$. We must show
that $p\leq q$. The elements $m$ and $b_u$ are maximal. So $p\leq s$ for every maximal $s\geq q$.

- If $q$ is maximal, then $p\leq q$.
- If $q=a_u$, then $p\leq m$ and $p\leq b_u$. The only common lower bounds of $m$ and $b_u$ are
  $0$ and $a_u$. Hence $p\leq a_u$.
- If $q=0$, then $p\leq b_u$ for all $u\in Q$. Since $Q$ has at least two elements, $p=0$.
  $\blacksquare$
