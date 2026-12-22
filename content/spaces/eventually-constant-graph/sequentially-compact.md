---
value: true
status: lean
lean: instance
---
For $\alpha<\omega_1$ let $Y_\alpha$ be the set of all $(x,f(u))$ with $x(\xi)=u$ for all $\xi>\alpha$. It is the image of $\Gamma^{[0,\alpha]}\times\Gamma$ under the continuous map that takes $(z,u)$ to $(x,f(u))$, where $x$ agrees with $z$ on $[0,\alpha]$ and has the value $u$ afterwards. Since $[0,\alpha]$ is countable, the space $\Gamma^{[0,\alpha]}\times\Gamma$ is compact and metrizable. So $Y_\alpha$ is compact and sequentially compact.

We have $Y_\alpha\subseteq Y_\beta$ for $\alpha\le\beta$, and $Y$ is the union of the sets $Y_\alpha$. By the result that [countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md), every sequence in $Y$ lies in some $Y_\alpha$. So it has a subsequence that converges to a point of $Y_\alpha$. $\blacksquare$
