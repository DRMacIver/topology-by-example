---
value: false
status: lean
lean: TopologyByExample.EventuallyConstantGraph.not_firstCountableTopology
---
[There are $u\ne v$ in $\Gamma$ with $f(u)=f(v)$](results/surjection-not-injective.md). Let $p=(x,f(u))$ with $x$ constant with value $u$. For $\gamma<\omega_1$ let $p_\gamma=(x_\gamma,f(v))$, where $x_\gamma(\xi)=u$ for $\xi\le\gamma$ and $x_\gamma(\xi)=v$ for $\xi>\gamma$. A basic neighbourhood of $p$ restricts the values of the function at finitely many ordinals and the second coordinate, which is the same for $p$ and all $p_\gamma$. So it contains $p_\gamma$ for all large $\gamma$, and $p$ lies in the closure of the set of all $p_\gamma$.

Let $\gamma_0,\gamma_1,\dots<\omega_1$. There is $\delta<\omega_1$ with $\gamma_n<\delta$ for all $n$. Then $x_{\gamma_n}(\delta)=v$ for all $n$, and $x(\delta)=u$. So the points $p_{\gamma_n}$ do not converge to $p$. $\blacksquare$
