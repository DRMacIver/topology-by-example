---
value: false
status: lean
lean: TopologyByExample.EventuallyConstantGraph.not_countablyTightSpace
---
[There are $u\ne v$ in $\Gamma$ with $f(u)=f(v)$](results/surjection-not-injective.md). Let $p=(x,f(u))$ with $x$ constant with value $u$. For $\gamma<\omega_1$ let $p_\gamma=(x_\gamma,f(v))$, where $x_\gamma(\xi)=u$ for $\xi\le\gamma$ and $x_\gamma(\xi)=v$ for $\xi>\gamma$. A basic neighbourhood of $p$ restricts the values of the function at finitely many ordinals and the second coordinate, which is the same for $p$ and all $p_\gamma$. So it contains $p_\gamma$ for all large $\gamma$, and $p$ lies in the closure of the set of all $p_\gamma$.

Let $A$ be a countable set of the points $p_\gamma$. There is $\delta<\omega_1$ that is larger than all $\gamma$ with $p_\gamma\in A$. All points of $A$ lie in the closed set of the points of $Y$ whose first coordinate has the value $v$ at $\delta$. The point $p$ does not lie in this set, so $p\notin\overline A$. $\blacksquare$
