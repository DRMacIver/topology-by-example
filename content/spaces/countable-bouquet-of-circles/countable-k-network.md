---
value: true
status: lean
lean: TopologyByExample.CountableBouquet.countableKNetwork
---
Let $q$ be the quotient map. Every compact set $K$ lies in $q([-n,n])$ for some positive integer $n$. Otherwise choose $x_n \notin \mathbb{Z}$ with $|x_n| > n$ and $q(x_n) \in K$. Every tail of $(x_n)$ has closed range in $\mathbb{R}$ and misses the integers, so its image under $q$ is closed in the quotient. The images of the tails are nested nonempty closed subsets of $K$ with empty intersection, contradicting compactness.

Take all images under $q$ of finite unions of rational-endpoint open intervals. For $K$ compact inside an open set $U$, choose $n$ as above. The bouquet is Hausdorff, so $[-n,n] \cap q^{-1}(K)$ is compact. Finitely many rational-endpoint intervals inside $q^{-1}(U)$ cover this set. The image of their union contains $K$ and lies in $U$. $\blacksquare$
