---
value: false
status: lean
lean: TopologyByExample.SmallCrownCantor.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.SmallCrownCantor.isMeagre_univ"
---
(1) For each $i$ the set $r^{-1}(a_i)$ is nowhere dense. Its complement is the union of the open sets $\{z:r(z)\geq p\}$ with $p\not\leq a_i$, because $a_i$ is minimal, so
it is closed. By density every nonempty open set $\{(y,k):y\in U,\ r(y,k)\geq p\}$ contains a point $z$ for which $r(z)$ is maximal, so
$r^{-1}(a_i)$ has empty interior.

(2) For $n\in\mathbb N$ let $F_n$ be the set of $x\in C$ for which there is $y\in\{0,1\}^{\mathbb N}$ with $x_k=\hat y_k$
for all $k\geq n$. It consists of the $x$ with $x_k\in\{0,1\}$ for $k\geq n$ and
$x_{\langle i,j\rangle}=x_{\langle i,j'\rangle}$ whenever $\langle i,j\rangle,\langle i,j'\rangle\geq n$. So $F_n$ is closed in $C$. Then $F_n\times\{0,1\}$ is
closed. It has empty interior. Indeed, let $U\subseteq C$ be open and nonempty and let $p\in P$. There is $x\in U$ that eventually agrees with $\hat y^p$
but not with any sequence $\hat z$ from the index $n$ on: change one term of $\hat y^p$ at a large index $\langle i,j\rangle\geq n$ from $0$ to $1$ or from $1$ to $0$, and prescribe the first terms
according to $U$. The changed term then differs from the terms at the indices $\langle i,j'\rangle\geq n$ with $j'\neq j$, whereas $\hat z$ takes the same value at all of these. Then $r(x,0)=p$ and $x\notin F_n$. So $F_n\times\{0,1\}$ is nowhere dense.

If $x$ eventually agrees with no $\hat y^p$, then $s(x)=a_0$, so $r(x,j)\in\{a_0,a_2\}$. So the space is the union of $r^{-1}(a_0)$, $r^{-1}(a_2)$ and the sets
$F_n\times\{0,1\}$. $\blacksquare$
