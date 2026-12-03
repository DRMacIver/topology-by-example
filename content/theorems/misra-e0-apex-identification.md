---
name: Continuous maps identify the apices of Misra's two-sheet space
kind: general
status: lean
lean: TopologyByExample.MisraE0.apply_apex_eq
concerns:
  spaces: [misra-e0]
---
## Statement

Every continuous map from [Misra's two-sheet space](../spaces/misra-e0/index.md) $E_0$ to a first-countable [T₁](../properties/t1.md) space takes the same value at the two apices of $E_0$.

## Proof

Let $f : E_0 \to Y$ be continuous, where $Y$ is first countable and T₁, and let $a$ and $b$ be the two apices of $E_0$. Because $E_0$ is a [P-space](../spaces/misra-e0/p-space.md), [point fibres of a continuous map from a P-space to a first-countable T₁ space are open](p-space-open-fibres.md); they are also closed because singletons in $Y$ are closed. Thus $U = f^{-1}(\{f(a)\})$ and $V = f^{-1}(\{f(b)\})$ are clopen subsets of $E_0$ containing $a$ and $b$ respectively.

By definition of the topology on $E_0$, there are countable ordinals $\delta_1, \delta_2 < \omega_1$ such that for every $\alpha > \delta_1$, the open set $U$ contains all but countably many cells $a_{\alpha\beta}$ ($\beta < \omega_1$), and for every $\alpha > \delta_2$, the open set $V$ contains all but countably many cells $b_{\alpha\beta}$ ($\beta < \omega_1$). Pick $\alpha < \omega_1$ with $\alpha > \max(\delta_1, \delta_2)$. Every open neighbourhood of the row point $c_\alpha$ contains all but countably many cells $a_{\alpha\beta}$ and all but countably many cells $b_{\alpha\beta}$, so it meets both $U$ and $V$. Hence $c_\alpha \in \overline{U} \cap \overline{V} = U \cap V$, which gives $f(a) = f(c_\alpha) = f(b)$. $\blacksquare$
