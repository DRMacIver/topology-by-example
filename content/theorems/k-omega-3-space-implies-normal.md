---
name: 'Every $k_{\omega,3}$-space is normal'
kind: implication
hypotheses: [k-omega-3-space]
conclusion: normal
status: lean
lean: TopologyByExample.SatA.omega_normal
---
## Statement

Every $k_{\omega,3}$-space is normal: if $X$ carries the weak topology of an increasing sequence
$K_1 \subseteq K_2 \subseteq \cdots$ of compact Hausdorff subspaces covering $X$, then any two disjoint
closed sets are contained in disjoint open sets. In fact they are separated by a continuous real function.

## Proof

Each $K_n$ is closed in $X$. For $m \ge n$, $K_n$ is a compact subset of the Hausdorff space $K_m$, hence
closed in it; for $m < n$, the trace of $K_n$ on $K_m$ is all of $K_m$.

Let $F$ and $G$ be disjoint closed subsets of $X$. We construct continuous functions
$f_n \colon K_n \to \mathbb R$ with $f_n = 0$ on $F \cap K_n$, $f_n = 1$ on $G \cap K_n$ and
$f_{n+1}|_{K_n} = f_n$. For $n = 1$, take the function that is $0$ on $F \cap K_1$ and $1$ on
$G \cap K_1$ and extend it to $K_1$ by Tietze's extension theorem, which applies since
$(F \cup G) \cap K_1$ is closed in the normal space $K_1$. Given $f_n$, the function on the set
$D = K_n \cup (F \cap K_{n+1}) \cup (G \cap K_{n+1})$ that equals $f_n$ on $K_n$, $0$ on $F \cap K_{n+1}$ and $1$
on $G \cap K_{n+1}$ is well defined, because $F \cap G = \varnothing$ and $f_n$ already has the correct
values on $F \cap K_n$ and $G \cap K_n$. It is continuous, since $D$ is the union of three closed sets
on each of which the function is continuous. As $D$ is closed in the compact Hausdorff, hence normal,
space $K_{n+1}$, Tietze's theorem extends it to a continuous function $f_{n+1}$ on $K_{n+1}$.

The functions $f_n$ fit together to a function $f \colon X \to \mathbb R$ with $f|_{K_n} = f_n$ for every $n$.
For each $n$ and each closed $A \subseteq \mathbb R$, the trace of $f^{-1}(A)$ on $K_n$ equals
$f_n^{-1}(A)$, which is closed in $K_n$; hence $f^{-1}(A)$ is closed in $X$, and $f$ is continuous.
Then $f^{-1}((-\infty, \tfrac12))$ and $f^{-1}((\tfrac12, \infty))$ are disjoint open sets containing $F$
and $G$ respectively. $\blacksquare$
