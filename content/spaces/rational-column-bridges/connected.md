---
value: true
status: lean
lean: instance
---
Let $H$ be clopen. For every $q$ the open set among $H,H^c$ that
contains $c(q,0)$ contains the whole column $C_q$. Partition
$\mathbb Q$ into the set $E$ of labels of columns in $H$ and the
set $F$ of labels of columns in $H^c$.

If $H$ and $H^c$ are both nonempty, they both meet the
[dense grid](separable.md). Hence $E$ and $F$ are nonempty. Their
closures in the usual real line cover it by density of $\mathbb Q$,
so they meet by [connectedness of the line](../real-line/results/connected-subsets.md).
Take sequences $s$ in $E$ and $t$ in $F$ converging to a common
point of the two closures.

Every neighbourhood of $b(s,t,0)$ contains points $d(s_n,n)$ of
$H$ and points $d(t_n,n)$ of $H^c$. This contradicts openness of
the side containing $b(s,t,0)$. Thus the only clopen sets are the
empty set and the whole space. $\blacksquare$
