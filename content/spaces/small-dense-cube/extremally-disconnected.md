---
value: false
status: lean
lean: TopologyByExample.SmallDenseCube.not_extremallyDisconnected
---
Choose distinct $a_0,a_1,\ldots\in C$. For $n\in\mathbb N$ let $W_n$ be the open set of the $g\in D$ with $g(a_i)=0$ for all $i<n$ and $g(a_n)=1$. These sets are pairwise disjoint. Let $z\in D$ be the constant function with value $0$.

Let $S\subseteq C$ be finite, and let $n$ be so large that $a_n\notin S$. By the result on [finite patterns](results/finite-patterns.md) there is $g\in D$ with the value $0$ on $S\cup\{a_0,\ldots,a_{n-1}\}$ and $g(a_n)=1$. It lies in $W_n$ and agrees with $z$ on $S$. As we may take $n$ even or odd, $z$ lies in the closure of each of the disjoint open sets $\bigcup_nW_{2n}$ and $\bigcup_nW_{2n+1}$. In an [extremally disconnected](../../properties/extremally-disconnected.md) space disjoint open sets have disjoint closures. $\blacksquare$
