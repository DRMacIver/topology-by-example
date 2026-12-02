---
name: Dense sections of dense G-delta sets
kind: general
status: lean
lean: TopologyByExample.BaireSections.dense_setOf_dense_section
---
## Statement

Let $X$ and $Y$ be Baire spaces, with $Y$ second countable, and let
$S\subseteq X\times Y$ be a dense $G_\delta$ set. For $x\in X$, put
$S_x=\{y\in Y:(x,y)\in S\}$. Then
$\{x\in X:S_x\text{ is dense in }Y\}$ is dense in $X$.

## Proof

Write $S=\bigcap_{n\in\mathbb N}U_n$, where each $U_n$ is open.
Each $U_n$ is dense because it contains $S$. Take a countable base
$\mathcal B$ of nonempty open sets for $Y$. For $n\in\mathbb N$ and
$V\in\mathcal B$, define
$A_{n,V}=\pi_X(U_n\cap(X\times V))$.
The projection of an open set is open, so $A_{n,V}$ is open.
For every nonempty open $W\subseteq X$, density of $U_n$ gives a
point in $U_n\cap(W\times V)$. Thus $A_{n,V}$ is dense.

The Baire property of $X$ makes $A=\bigcap_{n,V}A_{n,V}$ dense.
For $x\in A$, every section $(U_n)_x$ meets every member of
$\mathcal B$, and hence is dense in $Y$. These sections are open.
The Baire property of $Y$ therefore makes
$S_x=\bigcap_n(U_n)_x$ dense in $Y$. Consequently the set of
coordinates with dense section contains the dense set $A$.
$\blacksquare$
