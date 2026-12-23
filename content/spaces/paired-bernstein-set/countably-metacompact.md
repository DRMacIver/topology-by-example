---
value: false
status: lean
lean: TopologyByExample.PairedBernstein.not_countablyMetacompactSpace
---
By the proof of the [existence of $\sigma$](results/pairing.md), $Z$ is dense in $\mathbb R$, and it is a Baire space without isolated points. Let $W=Z\cap(0,1)$. This set is not empty. Let $B_0,B_1,\dots$ be a sequence of nonempty open subsets of $W$ in which each nonempty member of some countable base of $W$ occurs infinitely often. For every $k$ the set $Z\cap(k,\infty)$ is open in $Z$ and not empty. So by the choice of $\sigma$ there are points $a_k\in B_k$ with $\sigma(a_k)>k$. Let $F_n$ be the set of all points $\{a_k,\sigma(a_k)\}$ of $X$ with $k\ge n$.

Since $\sigma(a_k)>k$, a bounded subset of $\mathbb R$ contains $\sigma(a_k)$ for only finitely many $k$. Hence the set $E_n=\{\sigma(a_k):k\ge n\}$ is closed in $Z$, and $F_n$ is the complement of $(Z\setminus E_n)^*$ in $X$. So $F_n$ is closed. Moreover $\bigcap_nF_n=\emptyset$, since each $z\in Z$ is equal to $\sigma(a_k)$ for only finitely many $k$.

Suppose that $X$ is countably metacompact. Then there are open sets $G_n\supseteq F_n$ with $\bigcap_nG_n=\emptyset$, by the theorem on [decreasing sequences of closed sets](../../theorems/countably-metacompact-decreasing-closed-sets.md). For $k\ge n$ choose an open $O_{n,k}\subseteq Z$ with $\{a_k,\sigma(a_k)\}\in O_{n,k}^*\subseteq G_n$. The open set $\bigcup_{k\ge n}O_{n,k}$ contains all $a_k$ with $k\ge n$, so its intersection with $W$ is dense in $W$, because every nonempty member of the base of $W$ contains some $a_k$ with $k\ge n$. The complement of a point of $W$ is also open and dense in $W$, and only countably many points are moved by $\sigma$. The open subspace $W$ of $Z$ is a Baire space. Hence there is a point $z\in W$ with $\sigma(z)=z$ that lies in $\bigcup_{k\ge n}O_{n,k}$ for every $n$. For every $n$ there is a $k\ge n$ with $z\in O_{n,k}$, and so $\{z\}\in O_{n,k}^*\subseteq G_n$. This contradicts $\bigcap_nG_n=\emptyset$. $\blacksquare$
