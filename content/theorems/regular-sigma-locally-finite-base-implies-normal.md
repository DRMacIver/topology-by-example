---
name: Regular spaces with sigma-locally finite bases are normal
kind: implication
hypotheses: [regular, sigma-locally-finite-base]
conclusion: normal
status: lean
lean: TopologyByExample.normalSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every regular space with a sigma-locally finite basis is normal.

## Proof

Write the basis as $\bigcup_n\mathcal B_n$, with each $\mathcal B_n$
locally finite. For an open set $U$, put
$$W_n(U)=\bigcup\{B\in\mathcal B_n:\overline B\subseteq U\}.$$
Each $W_n(U)$ is open, and local finiteness gives
$\overline{W_n(U)}\subseteq U$. Regularity gives
$U=\bigcup_nW_n(U)$.

For disjoint closed sets $A$ and $C$, set
$P_n=W_n(X\setminus C)$ and $Q_n=W_n(X\setminus A)$.
The open sets
$$P=\bigcup_n\left(P_n\setminus\bigcup_{j\le n}\overline{Q_j}\right),
\qquad
Q=\bigcup_n\left(Q_n\setminus\bigcup_{j\le n}\overline{P_j}\right)$$
contain $A$ and $C$, respectively. They are disjoint: a point lying in
the $n$th part of $P$ and the $m$th part of $Q$ would be excluded from
$P_n$ if $n\le m$, and excluded from $Q_m$ if $m\le n$.
$\blacksquare$
