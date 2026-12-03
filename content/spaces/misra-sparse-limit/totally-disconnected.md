---
value: true
status: lean
lean: instance
---
## Proof

We show that every connected subset of $X_\omega$ has at most one point (the empty set counts as connected).

*Each finite stage $X_n$ is totally disconnected.* We argue by induction on $n$. The initial stage $X_0 = E_0$ is [Hausdorff](../misra-e0/t2.md) and [scattered](../misra-e0/scattered.md), and [every scattered T₁ space is totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md). Assume $X_n$ is totally disconnected, and let $S \subseteq X_{n+1}$ be connected (not the union of two disjoint nonempty relatively open subsets). If $S$ contains a point $u \notin i_n(X_n)$, then $u$ is the image of a non-apex point in a newly attached copy of $E_0$; as shown in the proof that [$X_{n+1}$ is Hausdorff](t2.md), for any other point $v \in X_{n+1}$ there is a clopen subset of $X_{n+1}$ containing $u$ and omitting $v$. Thus no point $v \ne u$ can lie in $S$, so $S = \{u\}$. Otherwise $S \subseteq i_n(X_n)$; since $i_n$ is an [embedding](results/closed-stages.md) and $X_n$ is totally disconnected, $S$ has at most one point.

*The limit $X_\omega$ is totally disconnected.* Let $C \subseteq X_\omega$ be connected. If $C = \emptyset$, there is nothing to show. Otherwise choose $z \in C$ and represent $z = j_n(x)$ for some $n \in \mathbb{N}$ and $x \in X_n$. Then [$C \subseteq j_n(X_n)$](results/preconnected-stages.md). Because [$j_n : X_n \to X_\omega$ is an embedding](results/closed-stages.md) and $X_n$ is totally disconnected, $C$ has at most one point. $\blacksquare$
