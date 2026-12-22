---
value: true
status: lean
lean: TopologyByExample.SharedRay.closedRetracts
---
Let $r\colon X\to X$ be a retraction onto $R$, and suppose that $x\in\overline R\setminus R$. Let $U$ and $W$ be open
neighbourhoods of $x$ and $r(x)$. Then $U\cap r^{-1}(W)$ is a neighbourhood of $x$, so it contains a point $y\in R$, and
$y=r(y)\in U\cap W$. So $U\cap W\cap R\ne\varnothing$, and $x$ and $r(x)$ have no disjoint neighbourhoods. They are distinct,
because $r(x)\in R$.

The [subspaces $K_0$ and $K_1$ are open and Hausdorff](locally-hausdorff.md), so $x$ and $r(x)$ do not lie in a common $K_i$.
Hence $x=j_i$ and $r(x)=k_{1-i}$ for some $i$, $j$ and $k$. Taking $U=K_i$ and $W=K_{1-i}$ gives a point $a\in R\cap Y$.

Every $t>a$ in $Y$ is in $R$. Otherwise $R$ is contained in the union of the disjoint open sets $[0,t)$ and
$X\setminus[0,t]$. The first contains $a$, and the second is a neighbourhood of $x$, so both meet $R$. This contradicts
the connectedness of $R$, which is a continuous image of the [connected](connected.md) space $X$.

Choose $\varepsilon\in\{-1,1\}$ with $\varepsilon\ne k$. The set $W=P_{1-i}(0,[-1,1]\setminus\{\varepsilon\})$ is a
neighbourhood of $r(x)$, so $r^{-1}(W)$ contains a basic neighbourhood $P_i(n,V)$ of $x=j_i$. By (∗) in the description there is $t>\max(a,n)$
with $f_i(t)=j$ and $f_{1-i}(t)=\varepsilon$. Then $t\in P_i(n,V)$ and $t\in R$, so $t=r(t)\in W$. But
$f_{1-i}(t)=\varepsilon$, so $t\notin W$. This is a contradiction. $\blacksquare$
