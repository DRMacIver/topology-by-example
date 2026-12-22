---
value: true
status: lean
lean: TopologyByExample.hfpp_sum_omegaToOmega
lean_proof: 'TopologyByExample.hfpp_sum_omegaToOmega TopologyByExample.RationalsWithIsolatedPoints.not_locallyCompact'
---
Let $X$ be the space of rational numbers with a dense set of isolated points. The set $\mathbb Q \times \{0\}$ of its points that are
not isolated is closed in $X$ and homeomorphic to $\mathbb Q$. No point of $\mathbb Q$ has a compact neighbourhood in $\mathbb Q$, so no point of
$\mathbb Q \times \{0\}$ has a compact neighbourhood in $X$. The space $Y = [0, \omega^\omega]$ is
[compact](../../families/countable-ordinal-spaces/values/compact.md). Let $Y^{(0)} = Y$ and let $Y^{(n+1)}$ be the set of points of $Y^{(n)}$
that are not isolated in $Y^{(n)}$. Then $Y^{(n)}$ consists of $0$, if $n = 0$, and of the nonzero multiples $\omega^n \cdot \alpha \le \omega^\omega$ of $\omega^n$. For $n = 0$ this holds because $\omega^0 \cdot \alpha = \alpha$. Suppose that it holds for $n$. The point $0$ is isolated in $Y$.
If $\alpha = \beta + 1$, then the interval $(\omega^n \cdot \beta, \omega^n \cdot \alpha]$ is open in $Y$ and contains no other point of $Y^{(n)}$. If $\alpha$ is a limit
ordinal, then $\omega^n \cdot \alpha$ is the supremum of the smaller ordinals $\omega^n \cdot \beta$ with $1 \le \beta < \alpha$, so it is not isolated in $Y^{(n)}$. So the points of
$Y^{(n+1)}$ are the ordinals $\omega^n \cdot \alpha$ where $\alpha$ is a limit ordinal, that is, $\alpha = \omega \cdot \gamma$ with $\gamma \ge 1$, and then $\omega^n \cdot \alpha = \omega^{n+1} \cdot \gamma$. Since $\omega^n \cdot \omega^\omega = \omega^{n + \omega} = \omega^\omega$, the point $\omega^\omega$ lies in every $Y^{(n)}$. The point $0$ is not in $Y^{(1)}$, and an ordinal $\beta$ with $0 < \beta < \omega^\omega$ is less than $\omega^n$ for some $n$, so
$\bigcap_n Y^{(n)} = \{\omega^\omega\}$. By the [theorem on derived sets and local compactness](../../theorems/sum-derived-sets-homeomorphism-fixed-point.md), applied with $S = \mathbb N$, every homeomorphism of the sum fixes $\omega^\omega$. $\blacksquare$
