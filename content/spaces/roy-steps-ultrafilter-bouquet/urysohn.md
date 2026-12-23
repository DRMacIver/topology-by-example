---
value: true
status: lean
lean: instance
---
For $n\in\mathbb N$ let $r_n\colon Y\to X$ be the map with $r_n(c_n(x))=x$ for $x\in X$ that maps all other copies to $b$. We show that $r_n$ is continuous. Let $O\subseteq X$ be open. Then $c_n^{-1}(r_n^{-1}(O))=O$, and for $m\ne n$ the set $c_m^{-1}(r_n^{-1}(O))$ is $X$ if $b\in O$ and empty otherwise. If $p\in r_n^{-1}(O)$, then $b\in O$, so $r_n^{-1}(O)$ contains all copies except perhaps the $n$-th. The set $\mathbb N\setminus\{n\}$ belongs to $\mathcal U$. So $r_n^{-1}(O)$ is open.

Let $y$ and $z$ be distinct points of $Y$. One of them is not $p$, say $y=c_n(x)$ with $x\ne b$. Then $r_n(y)\ne r_n(z)$. The space $X$ is [Urysohn](../dyadic-steps-roy-lattice-upper/index.md), so $r_n(y)$ and $r_n(z)$ have open neighbourhoods with disjoint closures. Their preimages under $r_n$ are open neighbourhoods of $y$ and $z$ with disjoint closures. $\blacksquare$
