---
value: false
status: lean
lean: TopologyByExample.EventuallyConstantGraph.not_separableSpace'
---
For $\alpha<\omega_1$ let $Y_\alpha$ be the set of all $(x,f(u))$ with $x(\xi)=u$ for all $\xi>\alpha$. It is the image of $\Gamma^{[0,\alpha]}\times\Gamma$ under the continuous map that takes $(z,u)$ to $(x,f(u))$, where $x$ agrees with $z$ on $[0,\alpha]$ and has the value $u$ afterwards. Since $[0,\alpha]$ is countable, the space $\Gamma^{[0,\alpha]}\times\Gamma$ is compact and metrizable. So $Y_\alpha$ is compact and sequentially compact.

Every countable subset of $Y$ lies in some $Y_\alpha$, since [countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md). If $Y$ had a countable dense subset, then $Y$ would be equal to some $Y_\alpha$ and so compact. But $Y$ is Hausdorff and [not normal](normal.md). $\blacksquare$
