---
name: Compactly generated P-spaces are Alexandrov
kind: implication
hypotheses: [k2-space, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.PSpace.alexandrovDiscrete
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[P-space](../properties/p-space.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $S$ be an intersection of a family $\mathcal U$ of open subsets of
$X$. It suffices to prove that $f^{-1}(S)$ is open for every continuous
map $f:K\to X$ from a compact Hausdorff space $K$.

Suppose $z\in f^{-1}(S)$ has no neighbourhood contained in $f^{-1}(S)$.
Starting with $V_0=K$, choose $U_n\in\mathcal U$ such that
$V_n\not\subseteq f^{-1}(U_n)$. By regularity choose an open neighbourhood
$V_{n+1}$ of $z$ with
$\overline{V_{n+1}}\subseteq V_n\cap f^{-1}(U_n)$.

The set $B=f^{-1}(\bigcap_n U_n)$ is open by the P-space property.
The sets $\overline{V_n}\setminus B$ are nonempty, closed and decreasing.
Compactness gives a common point. Yet each point common to all the
$\overline{V_n}$ belongs to $f^{-1}(U_n)$ for every $n$, hence to $B$.
This contradiction proves the claim. $\blacksquare$
