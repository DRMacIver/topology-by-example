---
value: false
status: lean
lean: TopologyByExample.UltrafilterFaces.not_sequential
---
Let $D$ be the set of faces. Every neighbourhood of $p$ meets $D$.
If a sequence of faces $s_n$ converged to $p$, choose $i_n \in s_n$.
For each $A \in \mathcal{U}$ we would eventually have $s_n \in B(A)$ and hence
$i_n \in A$. No value could occur infinitely often, since its complement
belongs to $\mathcal{U}$. Pass to a subsequence of distinct values and let $E$
consist of the even-indexed terms of that subsequence. One of $E$ and
its complement belongs to $\mathcal{U}$, but the subsequence visits both
infinitely often. Thus $D$ is sequentially closed and fails to be
closed. $\blacksquare$
