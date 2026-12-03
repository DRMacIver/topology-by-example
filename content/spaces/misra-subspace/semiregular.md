---
value: false
status: lean
lean: TopologyByExample.MisraSubspace.not_semiregularSpace
---
## Proof

Consider the open neighbourhood $U = \{a\} \cup \{a_{\alpha\beta} : \alpha, \beta < \omega_1\}$ of $a$ in $M$, which contains no row points. We show that no regular open neighbourhood of $a$ is contained in $U$.

Let $V \subseteq U$ be any open neighbourhood of $a$ in $M$. By definition of the subspace topology from $E_0$, there is $\delta < \omega_1$ such that for every $\alpha > \delta$, $V$ contains all but countably many cells $a_{\alpha\beta}$ ($\beta < \omega_1$). Fix any $\alpha > \delta$. Every open neighbourhood of $c_\alpha$ in $M$ omits only countably many cells $a_{\alpha\beta}$ and therefore meets $V$, so $c_\alpha \in \overline{V}$. Moreover, the set
$$W = \{c_\alpha\} \cup \bigl(V \cap \{a_{\alpha\beta} : \beta < \omega_1\}\bigr)$$
is an open neighbourhood of $c_\alpha$ in $M$ contained in $\overline{V}$. Hence $c_\alpha \in \operatorname{int}(\overline{V})$. Since $c_\alpha \notin U \supseteq V$, we have $V \ne \operatorname{int}(\overline{V})$, so $V$ is not regular open. Thus $M$ is not semiregular. $\blacksquare$
