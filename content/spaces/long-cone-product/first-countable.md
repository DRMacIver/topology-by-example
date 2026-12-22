---
value: false
status: lean
lean: TopologyByExample.LongConeChain.not_firstCountableTopology_prod
---
The space $M$ is homeomorphic to a subspace, so it suffices to show that $M$ is not first countable. The point $\infty$ lies in the closure of $\{(x,1):x\in L\}$, because $W(\alpha,\varepsilon)$ contains $(x,1)$ for all $x>\alpha$. Let $x_0,x_1,\dots\in L$. [Countable subsets of $L$ are bounded above](../long-ray/results/countable-sets-bounded.md), so there is $\alpha\in L$ with $x_n\le\alpha$ for all $n$. The set $W(\alpha,\frac12)$ contains none of the points $(x_n,1)$. So no sequence in $\{(x,1):x\in L\}$ converges to $\infty$. $\blacksquare$
