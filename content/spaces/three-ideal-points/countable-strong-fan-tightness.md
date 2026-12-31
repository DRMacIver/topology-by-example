---
value: false
status: lean
lean: TopologyByExample.FiniteEnds.Three.not_strong
---
First $\mathbb N\notin\mathcal J$. Otherwise the complement of a
finite union of members of $\mathcal M$ would belong to $\mathcal R$.
Choose $E_k$ outside the finite family. It meets that union only
finitely, so $E_k\in\mathcal R$. This is impossible, since it contains
the entire block $D_{\pi(k,j)}$ for every $j$.

Put $A_i=\mathbb N\setminus\bigcup_{n<i}D_n$. These cofinite sets
have $y$ in their closures. For any $x_i\in A_i$ the set
$\{x_i:i\in\mathbb N\}$ meets $D_n$ only through the first $n+1$
choices. It belongs to $\mathcal R$, so its closure misses $y$.
$\blacksquare$
