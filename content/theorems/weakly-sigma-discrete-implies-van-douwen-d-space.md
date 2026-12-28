---
name: Weakly σ-discrete spaces are D-spaces
kind: implication
hypotheses: [weakly-sigma-discrete]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.vanDouwen
---
## Statement

Every [weakly σ-discrete](../properties/weakly-sigma-discrete.md) space is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Fix an open neighbourhood assignment $N$ and put $U(A)=\bigcup_{x\in A}N(x)$.
Write $X=\bigcup_{n\in\mathbb N}D_n$ with each $D_n$ discrete and each
$F_n=\bigcup_{i<n}D_i$ closed. Starting with $S_0=\varnothing$, set
$$
S_{n+1}=S_n\cup(F_{n+1}\setminus U(S_n)).
$$
Then $F_n\subseteq U(S_n)$ at every stage, since each point missed at
the preceding stage was itself selected. Thus $F_{n+1}\setminus U(S_n)$
is a closed subset of $X$ contained in $D_n$, so it is closed and discrete.
Each $S_n$ is a finite union of closed discrete sets and hence closed and discrete.

Put $K=\bigcup_n S_n$. The open sets $U(S_n)$ cover $X$, and
$K\cap U(S_n)=S_n$ because no later stage adds points of $U(S_n)$.
Thus $K$ is closed and discrete and $U(K)=X$. $\blacksquare$
