---
value: true
status: lean
lean: TopologyByExample.BetaReflectionTree.homogeneousSpace
---
For $v\in X$ and a word $w=x_1\cdots x_n$ in $X$ put
$\sigma_v(w)=x_1\cdot(x_2\cdot(\cdots(x_n\cdot v)))$. Then $\sigma_v(\varnothing)=v$, and
$\sigma_v(x\cdot w)=x\cdot\sigma_v(w)$ because $x$ acts as an involution. Hence
$\{x:x\cdot w\in\sigma_v^{-1}(U)\}=\{x:x\cdot\sigma_v(w)\in U\}$, so $\sigma_v$ is continuous.

The letters move every word to every other word. So there is $u$ with $\sigma_v(u)=\varnothing$.
The map $\sigma_v\circ\sigma_u$ commutes with all letters and fixes $\varnothing$, so it is the
identity. Likewise $\sigma_u$ has a right inverse of this form, which must be $\sigma_v$. Thus
$\sigma_v$ is a homeomorphism taking $\varnothing$ to $v$. $\blacksquare$
