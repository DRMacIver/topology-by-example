---
name: Injective ordinal codes with countable levels
status: lean
lean: TopologyByExample.TodorcevicStrongS.ordinalCode_properties
order: 2
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For every $\beta < \omega_1$, the ordinal code $q_\beta$ is injective on $[0, \beta)$. Moreover, for every $\alpha < \omega_1$, the family of restrictions $\{q_\beta \mathbin{\upharpoonright} [0, \alpha) : \alpha \le \beta < \omega_1\}$ is countable.

## Proof

*Injectivity of $q_\beta$ on $[0, \beta)$.* Let $\alpha_1 < \alpha_2 < \beta$, and suppose $q_\beta(\alpha_1) = q_\beta(\alpha_2)$. Because the pairing map $\langle a, b \rangle$ is injective, $e_\beta(\alpha_1) = e_\beta(\alpha_2)$ and $r_\beta(\alpha_1) = r_\beta(\alpha_2)$. Since $e_\beta$ is finite-to-one on $[0, \beta)$, the set $F_2 = \{\gamma \le \alpha_2 : e_\beta(\gamma) = e_\beta(\alpha_2)\}$ is finite and strictly contains $F_1 = \{\gamma \le \alpha_1 : e_\beta(\gamma) = e_\beta(\alpha_1)\}$ (as $\alpha_2 \in F_2 \setminus F_1$). Hence $r_\beta(\alpha_1) = |F_1| < |F_2| = r_\beta(\alpha_2)$, a contradiction.

*Countability of restrictions at level $\alpha$.* Fix $\alpha < \omega_1$. By coherence of $(e_\beta)_{\beta < \omega_1}$, for every $\beta \ge \alpha$ the restriction $e_\beta \mathbin{\upharpoonright} [0, \alpha)$ agrees with $e_\alpha$ except on a finite subset of $[0, \alpha)$. Because $[0, \alpha)$ is countable, it has only countably many finite subsets, and for each finite subset $S \subseteq [0, \alpha)$ there are only countably many functions $S \to \mathbb{N}$. Hence $\{e_\beta \mathbin{\upharpoonright} [0, \alpha) : \alpha \le \beta < \omega_1\}$ is countable. For every $\gamma < \alpha$, the rank $r_\beta(\gamma)$ depends only on the values of $e_\beta$ on $[0, \gamma] \subseteq [0, \alpha)$, so $q_\beta \mathbin{\upharpoonright} [0, \alpha)$ is uniquely determined by $e_\beta \mathbin{\upharpoonright} [0, \alpha)$. Thus $\{q_\beta \mathbin{\upharpoonright} [0, \alpha) : \alpha \le \beta < \omega_1\}$ is countable. $\blacksquare$
