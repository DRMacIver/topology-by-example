---
value: false
status: lean
lean: TopologyByExample.DoubledEventuallyConstantGraph.not_normalSpace
---
[There are $u\ne v$ in $\Gamma$ with $f(u)=f(v)$](../eventually-constant-graph/results/surjection-not-injective.md). Choose $w\in\Gamma$ with $f(w)\ne f(u)$ and $f(w)\ne0$. Then $w\ne a$. Let $A$ be the set of all points $(x,f(u))$ of the space such that $x$ takes only values in $\{w,u\}$, and let $B$ be the set of all points $(x,f(v))$ of the space such that $x$ takes only values in $\{w,v\}$. Both sets are closed. For a point of $A\cap B$ the function $x$ would be constant with value $w$. The only point with this function is $(x,f(w))$, because $w\ne a$. But $f(w)\ne f(u)$. So $A$ and $B$ are disjoint.

Suppose that the space is normal. Then there are open sets $P\supseteq A$ and $O\supseteq B$ with disjoint closures. For $\gamma<\omega_1$ the function with the value $w$ up to $\gamma$ and $u$ afterwards gives a point of $A\cap Y$, and the function with the value $w$ up to $\gamma$ and $v$ afterwards gives a point of $B\cap Y$. By the result on [open sets that contain points with different tails](../eventually-constant-graph/results/closures-meet.md), the closures of $P\cap Y$ and $O\cap Y$ in $Y$ meet, a contradiction. $\blacksquare$
