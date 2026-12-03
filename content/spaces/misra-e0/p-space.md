---
value: true
status: lean
lean: instance
---
## Proof

Let $(U_n)_{n \in \mathbb{N}}$ be a sequence of open subsets of $E_0$, and put $W = \bigcap_{n \in \mathbb{N}} U_n$. We check the defining open-set conditions for $W$.

If $c_\alpha \in W$, then $c_\alpha \in U_n$ for every $n$; for each sheet, the set of indices $\beta < \omega_1$ with the corresponding cell omitted from $W$ is the countable union of the countable exception sets for the $U_n$, hence is countable.

If $a \in W$, then for each $n$ there is $\delta_n < \omega_1$ such that $U_n$ contains all but countably many cells $a_{\alpha\beta}$ for every $\alpha > \delta_n$. Since a countable subset of $\omega_1$ is bounded above in $\omega_1$, there is $\delta < \omega_1$ with $\delta_n \le \delta$ for every $n$. For every $\alpha > \delta$, each $U_n$ omits only countably many cells $a_{\alpha\beta}$, so $W$ omits only countably many cells $a_{\alpha\beta}$. The same argument applies when $b \in W$. Thus $W$ is open. $\blacksquare$
