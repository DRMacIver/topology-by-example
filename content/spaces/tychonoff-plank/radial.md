---
value: false
status: lean
lean: TopologyByExample.CompactHausdorff.tychonoffPlank_not_radial
---
Let $A = \{(\alpha, n) : \alpha < \omega_1,\; n < \omega\}$ be the open dense subset of the [Tychonoff plank](index.md) consisting of points with both coordinates below their respective limits. The corner point $(\omega_1, \omega)$ lies in $\overline{A}$, since every basic open neighbourhood $(\alpha, \omega_1] \times (n, \omega]$ meets $A$. Suppose $(x_\xi)_{\xi < \kappa}$ is a well-ordered transfinite sequence in $A$ converging to $(\omega_1, \omega)$, where $\kappa$ is a regular infinite cardinal. Because the first coordinates converge to $\omega_1$ in $[0, \omega_1]$, the cofinality of $\kappa$ must be $\omega_1$. On the other hand, the second coordinates take values in the countable set $\omega$, so by regularity of $\kappa \ge \omega_1$ some single $m < \omega$ must occur cofinally often, contradicting convergence of the second coordinates to $\omega$. Hence no transfinite sequence in $A$ converges to $(\omega_1, \omega)$, so the Tychonoff plank is not radial. $\blacksquare$
