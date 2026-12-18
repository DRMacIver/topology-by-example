---
value: false
status: lean
lean: TopologyByExample.ThickFan.not_sequential
lean_proof: TopologyByExample.ThickFan.not_sequential Filter.hyperfilter_le_cofinite
---
Every neighbourhood of $p$ meets $L=\{x_n:n\in\mathbb N\}$, so $L$
is not closed. Suppose a sequence $(x_{n_k})$ converges to $p$.
For every $A\in\mathcal U$, the set consisting of $p$, all the isolated
points and precisely the row limits indexed by $A$ is open. Hence
$n_k$ eventually belongs to each $A\in\mathcal U$.

In particular the indices eventually avoid each finite set, so they
have a subsequence of distinct values. Let $B$ consist of the values
at even positions of this subsequence. Either $B$ or its complement
belongs to $\mathcal U$, but the subsequence visits both infinitely
often. This rules out convergence to $p$. No sequence in $L$ can
converge to an isolated point outside $L$, so $L$ is sequentially
closed. $\blacksquare$
