---
value: false
status: lean
lean: TopologyByExample.ClubFan.not_radialSpace
---
The apex $a_0$ lies in the closure of the set of ordinals, since every neighbourhood of $a_0$ contains the ordinals of a closed unbounded set. Suppose a family $(x_s)_{s \in S}$ of ordinals, indexed by a well-ordered set $S$, converges to $a_0$. For each $\beta < \omega_1$ the set $\{a_0\} \cup (\beta, \omega_1)$ is a neighbourhood of $a_0$, so there is $\sigma(\beta) \in S$ with $x_t > \beta$ for all $t \ge \sigma(\beta)$. The diagonal intersection
$$D = \{\gamma < \omega_1 : x_{\sigma(\beta)} < \gamma \text{ for all } \beta < \gamma\}$$
of the closed unbounded sets $(x_{\sigma(\beta)}, \omega_1)$ is closed and unbounded, so $\{a_0\} \cup D$ is a neighbourhood of $a_0$ and there is $s_0 \in S$ with $x_t \in D$ for all $t \ge s_0$. Put $\gamma = x_{s_0}$. If $\sigma(\gamma) \le s_0$, then $\gamma = x_{s_0} > \gamma$. Otherwise $s_0 \le \sigma(\gamma)$, so $x_{\sigma(\gamma)} \in D$; as $\gamma < x_{\sigma(\gamma)}$, the definition of $D$ with $\beta = \gamma$ gives $x_{\sigma(\gamma)} < x_{\sigma(\gamma)}$. Either way we reach a contradiction, so no well-ordered family of ordinals converges to $a_0$. $\blacksquare$
