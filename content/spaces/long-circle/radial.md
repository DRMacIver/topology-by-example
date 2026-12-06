---
value: true
status: lean
lean: TopologyByExample.CompactHausdorff.longCircle_radial
---
Every point of the open subspace $L$ (the [open long ray](../open-long-ray/index.md)) has a countable neighbourhood base in the [long circle](index.md) $L \cup \{\infty\}$, so any closure point in $L$ is approached by an ordinary sequence. At the point at infinity $\infty$, suppose $\infty \in \overline{A}$ for some subset $A \subseteq L \cup \{\infty\}$. If $\infty \in A$, the constant sequence at $\infty$ suffices. Otherwise $A \subseteq L$, and for every ordinal $\alpha < \omega_1$ the open neighbourhood $\{(\beta, t) \in L : \beta > \alpha\} \cup \{\infty\}$ of $\infty$ meets $A$ at some point $x_\alpha \in A$. Because every neighbourhood of $\infty$ omits a compact subset of $L$ and hence contains $\{(\beta, t) \in L : \beta > \alpha_0\}$ for some $\alpha_0 < \omega_1$, the transfinite $\omega_1$-sequence $(x_\alpha)_{\alpha < \omega_1}$ in $A$ converges to $\infty$. Therefore the long circle is radial. $\blacksquare$
