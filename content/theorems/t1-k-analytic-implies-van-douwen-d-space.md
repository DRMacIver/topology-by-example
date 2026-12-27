---
name: 'T₁ K-analytic spaces are D-spaces'
kind: implication
hypotheses: [t1, k-analytic]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.SparseCube.Greedy.of_analytic
---
## Statement

Every [$T_1$](../properties/t1.md) [K-analytic](../properties/k-analytic.md)
space is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Let $K_f$ be the compact sets in an upper semicontinuous cover
indexed by $\mathbb N^{\mathbb N}$. For each basic open cylinder $V$
form the set $\bigcup_{f\in V}K_f$. List these sets as $B_n$, repeating
each cylinder infinitely often.

Fix open neighbourhoods $N(x)$ and write
$N[E]=\bigcup_{x\in E}N(x)$. Start with $E_0=\varnothing$.
At step $n$ put $O_n=N[E_n]$. If some finite $F$ disjoint from $O_n$
satisfies $B_n\subseteq O_n\cup N[F]$, choose one and put
$E_{n+1}=E_n\cup F$. Otherwise keep $E_{n+1}=E_n$.

Write $O=\bigcup_n O_n$. Given $x$, choose $f$ with $x\in K_f$.
The sets $O_n$ and the neighbourhoods $N(y)$ for $y\notin O$
cover $K_f$. By compactness there are an $m$ and a finite $F$
disjoint from $O$ with $K_f\subseteq O_m\cup N[F]$. By upper
semicontinuity this inclusion holds throughout a basic cylinder
about $f$. Choose an occurrence $n\ge m$ of that cylinder.
Then $x\in B_n\subseteq O_n\cup N[F]$, so the choice at step
$n$ ensures $x\in O_{n+1}$.

Thus the neighbourhoods of $D=\bigcup_n E_n$ cover the space.
Each $O_n$ meets $D$ only in the finite set $E_n$. Since points
are closed, each $x\in O_n$ has a neighbourhood meeting $D$ at
most in $x$. Hence $D$ is closed and discrete. $\blacksquare$
