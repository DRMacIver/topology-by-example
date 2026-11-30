---
name: The closure of every neighbourhood of $\infty$ contains a final segment of the indices
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.exists_forall_some_index_mem_closure
order: 4
---
## Statement

For every neighbourhood $S$ of $\infty$ there is an index $\alpha$ such that every
index $\beta > \alpha$ lies in $\overline{S}$.

## Proof

The set $S$ contains some $N(\alpha, F)$. Let $\beta > \alpha$, and let $V$ be a
neighbourhood of $\beta$; it contains a basic set $B(\gamma, \beta, G)$. Let
$\gamma'$ be the larger of $\gamma$ and $\alpha$, so that $\gamma' < \beta$. The set
$C_\beta \setminus C_{\gamma'}$ is infinite, by property 3 of the sets $C_\alpha$. By
property 2, the sets $C_\gamma \setminus C_{\gamma'}$ and $C_\alpha \setminus C_{\gamma'}$
are finite, since $\gamma \le \gamma'$ and $\alpha \le \gamma'$. So some natural number
$n \in C_\beta \setminus C_{\gamma'}$ lies outside $C_\gamma$, $C_\alpha$, $F$ and $G$.
Then $n \in B(\gamma, \beta, G) \subseteq V$ and $n \in N(\alpha, F) \subseteq S$. So every
neighbourhood of $\beta$ meets $S$, and $\beta \in \overline{S}$. $\blacksquare$
