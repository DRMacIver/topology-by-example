---
name: Regular spaces with a σ-locally finite base are countably paracompact
kind: implication
hypotheses: [regular, sigma-locally-finite-base]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Write the $\sigma$-locally finite base as $\bigcup_{j \in \mathbb{N}} \mathcal{B}_j$,
where each family $\mathcal{B}_j$ is locally finite. By
[Ishikawa's closed-sequence criterion for countable paracompactness](countably-paracompact-closed-sequence-criterion.md),
it suffices, given any decreasing sequence $(F_n)_{n \in \mathbb{N}}$ of closed
subsets of $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, to find open
sets $G_n \supseteq F_n$ with $\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$.

For each $n \in \mathbb{N}$, define
$$
G_n = X \setminus \bigcup_{j \le n} \bigcup \bigl\{\overline{B} : B \in \mathcal{B}_j,\ \overline{B} \cap F_n = \emptyset\bigr\}.
$$
For each $j \le n$, the family of closures $\{\overline{B} : B \in \mathcal{B}_j\}$
is locally finite, so the inner union is closed; taking the finite union over
$j \le n$ therefore leaves an open set $G_n$, and by definition
$F_n \subseteq G_n$.

Given $x \in X$, choose $n \in \mathbb{N}$ with $x \notin F_n$. By regularity,
$x$ has an open neighbourhood $U$ with $\overline{U} \cap F_n = \emptyset$.
Choose a basic open set $B \in \mathcal{B}_j$ with $x \in B \subseteq U$, and
set $m = \max\{n, j\}$. Because $F_m \subseteq F_n$, we have
$\overline{B} \cap F_m = \emptyset$; since $j \le m$, it follows that
$\overline{B}$ is removed in forming $G_m$, so $B \cap G_m = \emptyset$. As $B$
is an open neighbourhood of $x$, we obtain $x \notin \overline{G_m}$. Thus
$\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$. $\blacksquare$
