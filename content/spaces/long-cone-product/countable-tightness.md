---
value: false
status: lean
lean: TopologyByExample.LongConeChain.not_countablyTightSpace_prod
---
Let $T$ be the set of all points $(0,((\alpha,0),1))$ of $L\times M$ with $\alpha<\omega_1$, and let $z=(0,\infty)$. Every set $W(\beta,\varepsilon)$ contains $(x,1)$ for all $x>\beta$, so $z$ lies in the closure of $T$.

Let $S\subseteq T$ be countable. [Countable subsets of $L$ are bounded above](../long-ray/results/countable-sets-bounded.md), so there is $\beta\in L$ with $x\le\beta$ for all points $(0,(x,1))$ of $S$. Then $L\times W(\beta,\frac12)$ is a neighbourhood of $z$ that misses $S$. So $z$ is not in the closure of any countable subset of $T$. $\blacksquare$
