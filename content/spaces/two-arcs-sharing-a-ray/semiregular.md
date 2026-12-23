---
value: true
status: lean
lean: instance
---
It is enough to find, for every point $x$ and every open set $O$ containing $x$, an open set $U$ with $x\in U$ and
$\operatorname{int}\overline U\subseteq O$, because $\operatorname{int}\overline U$ is regular open.

A compact subset of $Y$ is closed in the whole space, because it is bounded and so misses a neighbourhood of each point
of the arcs. If $x\in Y$, take a compact neighbourhood $C\subseteq O$ of $x$ in $Y$ and let $U$ be its interior. Then
$\overline U\subseteq C\subseteq O$.

Let $x=j_i$. Choose $n$ and a closed neighbourhood $C$ of $j$ in $[-1,1]$ such that $|k-j|<1$ for all $k\in C$ and
$$
Q=\{k_i:k\in C\}\cup\{t\in Y:t\ge n,\ f_i(t)\in C\}\subseteq O.
$$
Let $V$ be the interior of $C$ in $[-1,1]$ and let $U=P_i(n,V)$. Since $C$ is closed and $f_i$ is continuous,
$\overline U\cap K_i\subseteq Q\subseteq O$. It remains to see that no point $k_{1-i}$ is in $\operatorname{int}\overline U$.
Every neighbourhood of $k_{1-i}$ contains, by (∗) in the description, points $t,t'\in Y$ with $f_{1-i}(t)=f_{1-i}(t')=k$,
$f_i(t)=1$ and $f_i(t')=-1$. If both were in $\overline U$, then $1$ and $-1$ would be in $C$, so both would be at distance less
than $1$ from $j$. This is impossible. $\blacksquare$
