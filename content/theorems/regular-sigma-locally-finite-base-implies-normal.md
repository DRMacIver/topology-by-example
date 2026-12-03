---
name: Regular spaces with sigma-locally finite bases are normal
kind: implication
hypotheses: [regular, sigma-locally-finite-base]
conclusion: normal
status: lean
lean: TopologyByExample.normalSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[normal](../properties/normal.md).

## Proof

Write the base as $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$, with each family
$\mathcal{B}_n$ locally finite. For any open set $U \subseteq X$ and each
$n \in \mathbb{N}$, put
$$
W_n(U) = \bigcup \{B \in \mathcal{B}_n : \overline{B} \subseteq U\}.
$$
Each $W_n(U)$ is open. Because $\mathcal{B}_n$ is locally finite, the closure
of a union of members of $\mathcal{B}_n$ is the union of their closures, so
$\overline{W_n(U)} = \bigcup \{\overline{B} : B \in \mathcal{B}_n,\ \overline{B} \subseteq U\} \subseteq U$.
By regularity, every point $x \in U$ has a basic open neighbourhood
$B \in \mathcal{B}_n$ with $\overline{B} \subseteq U$, so
$U = \bigcup_{n \in \mathbb{N}} W_n(U)$.

Now let $A$ and $C$ be disjoint closed subsets of $X$. Set
$P_n = W_n(X \setminus C)$ and $Q_n = W_n(X \setminus A)$ for each
$n \in \mathbb{N}$, and define
$$
P = \bigcup_{n \in \mathbb{N}} \left(P_n \setminus \bigcup_{j \le n} \overline{Q_j}\right),
\qquad
Q = \bigcup_{n \in \mathbb{N}} \left(Q_n \setminus \bigcup_{j \le n} \overline{P_j}\right).
$$
Each term is open because it is an open set minus a finite union of closed
sets, so $P$ and $Q$ are open. Since $A \subseteq X \setminus C = \bigcup_n P_n$
and $\overline{Q_j} \subseteq X \setminus A$ for every $j$, we have
$A \subseteq P$; similarly $C \subseteq Q$.

Finally, $P$ and $Q$ are disjoint. Suppose $x \in P_n \setminus \bigcup_{j \le n} \overline{Q_j}$
and $x \in Q_m \setminus \bigcup_{j \le m} \overline{P_j}$ for some
$n, m \in \mathbb{N}$. If $m \le n$, then $x \in Q_m \subseteq \overline{Q_m} \subseteq \bigcup_{j \le n} \overline{Q_j}$,
contradicting the first membership; if $n \le m$, then
$x \in P_n \subseteq \overline{P_n} \subseteq \bigcup_{j \le m} \overline{P_j}$,
contradicting the second. Thus $X$ is normal. $\blacksquare$
