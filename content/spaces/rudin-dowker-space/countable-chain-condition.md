---
value: false
status: lean
lean: TopologyByExample.RudinDowker.not_countableChainCondition
---
For each ordinal $\alpha < \omega_1$, let
$$
U_\alpha = \{x \in X : \omega_1 \alpha < x(2) \le \omega_1 (\alpha + 1)\}.
$$
For any ordinal $\gamma \le \omega_2$, both $\{x \in X : x(2) \le \gamma\}$ and $\{x \in X : x(2) > \gamma\}$ are open: if $x(2) \le \gamma$, then $x \in (0, x]$ lies in the first set, while if $x(2) > \gamma$, then the box $(a, x]$ with $a(2) = \gamma$ and $a(n) = 0$ for $n \ne 2$ contains $x$ and lies in the second. Hence each $U_\alpha$ is open.

Each $U_\alpha$ is nonempty: since $\alpha < \omega_1$, we have $\omega_1 (\alpha + 1) < \omega_2$ and $\operatorname{cf}(\omega_1 (\alpha + 1)) = \aleph_1$, so the point $x$ with $x(2) = \omega_1 (\alpha + 1)$ and $x(n) = \omega_1$ for all $n \ne 2$ belongs to $U_\alpha$.

The sets $U_\alpha$ are pairwise disjoint: if $\alpha < \beta < \omega_1$, then $\omega_1 (\alpha + 1) \le \omega_1 \beta$, so the conditions on $x(2)$ for $U_\alpha$ and $U_\beta$ are incompatible. Thus $\{U_\alpha : \alpha < \omega_1\}$ is an uncountable family of pairwise disjoint nonempty open sets. $\blacksquare$
