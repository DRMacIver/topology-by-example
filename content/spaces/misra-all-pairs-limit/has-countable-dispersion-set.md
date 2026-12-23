---
value: false
status: lean
lean: TopologyByExample.MisraAllPairs.not_hasCountableDispersionSet
---
Let $D\subseteq X_\omega$ be countable. We show that $X_\omega\setminus D$ is connected. Let $f:X_\omega\setminus D\to\{0,1\}$ be continuous, and let $x,y\in X_\omega\setminus D$. There are $n\in\mathbb N$ and $u,v\in X_n$ with $x=j_n(u)$ and $y=j_n(v)$. The copy of $E_0$ attached along $(u,v)$ gives a continuous map $g:E_0\to X_\omega$ with $g(a)=x$ and $g(b)=y$. It is injective on the set of the points other than $a$ and $b$, since these points are not identified with others in $X_{n+1}$ and [$j_{n+1}$ is an embedding](results/closed-stages.md). So $D'=g^{-1}(D)$ is countable, and $a,b\notin D'$.

The space $E_0$ is a [Hausdorff](../misra-e0/t2.md) [P-space](../misra-e0/p-space.md), so the countable set $D'$ is closed, because [countable subsets of T₁ P-spaces are closed](../../theorems/p-space-countable-closed.md). Hence for $i\in\{0,1\}$ the set $U_i=\{z\in E_0\setminus D':f(g(z))=i\}$ is open. Let $a\in U_i$ and $b\in U_j$. There is $\delta<\omega_1$ such that for every $\alpha>\delta$ the set $U_i$ contains all but countably many of the cells $a_{\alpha\beta}$, and $U_j$ contains all but countably many of the cells $b_{\alpha\beta}$. Since $D'$ is countable, there is $\alpha>\delta$ with $c_\alpha\notin D'$. Let $c_\alpha\in U_k$. The set $U_k$ is open, so it contains all but countably many of the cells $a_{\alpha\beta}$ and $b_{\alpha\beta}$. Hence $U_k$ meets both $U_i$ and $U_j$, and so $i=k=j$. This shows that $f(x)=f(y)$.

So $f$ is constant, and $X_\omega\setminus D$ is connected. The space $X_\omega$ is [uncountable](results/cardinality.md), so $X_\omega\setminus D$ has more than one point. Hence it is not totally disconnected. $\blacksquare$
