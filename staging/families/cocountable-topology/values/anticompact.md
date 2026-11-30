---
property: anticompact
value: true
status: lean
lean: TopologyByExample.CocountableTopology.anticompactSpace
---
Let $A \subseteq X$ be compact, and suppose that $A$ is infinite. Then $A$ contains a
countably infinite subset $T$. For $t \in T$ the set $T \setminus \{t\}$ is countable, so
it is closed and $U_t = X \setminus (T \setminus \{t\})$ is open. These sets cover
$X$, hence $A$: a point outside $T$ lies in every $U_t$, and a point $t \in T$ lies in
$U_t$. By compactness finitely many of them, $U_{t_1}, \dots, U_{t_k}$, cover $A$.
Since $T$ is infinite, it has a point $s$ other than $t_1, \dots, t_k$. Then
$s \in T \setminus \{t_i\}$ for every $i$, so $s$ lies in none of the $U_{t_i}$,
although $s \in T \subseteq A$. This contradiction shows that $A$ is finite.
$\blacksquare$

Since the space is also [T₁](t1.md), it is sequentially discrete, by the theorem that
[anticompact T₁ spaces are sequentially discrete](../../../theorems/anticompact-t1-implies-sequentially-discrete.md).
