---
value: false
status: lean
lean: TopologyByExample.EventuallyConstantGraph.not_normalSpace'
---
[There are $u\ne v$ in $\Gamma$ with $f(u)=f(v)$](results/surjection-not-injective.md). Choose $w\in\Gamma$ with $f(w)\ne f(u)$. Let $A$ be the set of all $(x,f(u))\in Y$ such that $x$ takes only values in $\{w,u\}$, and let $B$ be the set of all $(x,f(v))\in Y$ such that $x$ takes only values in $\{w,v\}$. Both sets are closed. For a point $(x,f(u))$ of $A\cap B$ the function $x$ would be constant with value $w$, so its second coordinate would be $f(w)\ne f(u)$. So $A$ and $B$ are disjoint.

Suppose that $Y$ is normal. Then there are open sets $P\supseteq A$ and $O\supseteq B$ with disjoint closures. For $\gamma<\omega_1$ the function with the value $w$ up to $\gamma$ and $u$ afterwards gives a point of $A$, and the function with the value $w$ up to $\gamma$ and $v$ afterwards gives a point of $B$. By the result on [open sets that contain points with different tails](results/closures-meet.md), the closures of $P$ and $O$ meet, a contradiction. $\blacksquare$
