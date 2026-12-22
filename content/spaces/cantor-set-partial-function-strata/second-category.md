---
value: false
status: lean
lean: TopologyByExample.CohenCantor.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.CohenCantor.isMeagre_univ"
---
Let $R=r^{-1}(\emptyset)$. The complement of $R$ is the union of the open sets $\{x:r(x)\geq p\}$ with $p\neq\emptyset$, so $R$ is
closed. By density every nonempty open set contains a point outside $R$, so $R$ is nowhere dense.

For $n\in\mathbb N$ let $F_n$ be the set of $x\in C$ for which there is $y\in\{0,1\}^{\mathbb N}$ with $x_k=\hat y_k$
for all $k\geq n$. It consists of the $x$ with $x_k\in\{0,1\}$ for $k\geq n$ and
$x_{\langle i,j\rangle}=x_{\langle i,j'\rangle}$ whenever $\langle i,j\rangle,\langle i,j'\rangle\geq n$. So $F_n$ is closed in $C$. Every nonempty open set contains
$\{x\in U:r(x)\geq p\}$ for some $p\in P$ and some nonempty open $U\subseteq C$, and we may take $p=p_y$ with
$y\in\{0,1\}^{\mathbb N}$. There is $x\in U$ that eventually agrees with $\hat y$ but not with any sequence $\hat z$ from
the index $n$ on: change one term of $\hat y$ at a large index $\langle i,j\rangle\geq n$ from $0$ to $1$ or from $1$ to $0$, and prescribe the first terms
according to $U$. The changed term at $\langle i,j\rangle$ then differs from the terms at the indices $\langle i,j'\rangle\geq n$ with $j'\neq j$, whereas
$\hat z$ takes the same value at all of these. So $F_n$ is nowhere dense.

The space is the union of $R$ and the sets $F_n$. $\blacksquare$
