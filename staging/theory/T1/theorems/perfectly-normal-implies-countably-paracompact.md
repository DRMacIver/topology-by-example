---
name: Perfectly normal spaces are countably paracompact
kind: implication
hypotheses: [perfectly-normal]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace
cross_ids:
  pi-base: [T000156, T000036, T000256, T000388, T000389]
references:
  - {source: willard, locator: "21A.1", note: "the statement, as an exercise, for perfectly normal T₁ spaces"}
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) space is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $X$ be perfectly normal: it is [normal](../properties/normal.md) and every closed subset is
the intersection of countably many open sets. We first show the following criterion.

*Claim. If for every sequence $F_0 \supseteq F_1 \supseteq \cdots$ of closed sets with
$\bigcap_n F_n = \emptyset$ there are open sets $G_n \supseteq F_n$ with
$\bigcap_n \overline{G_n} = \emptyset$, then $X$ is countably paracompact.* Let $\mathcal{U}$
be a countable open cover of $X$. If $\mathcal{U}$ is empty, then $X$ is empty and the empty
family is a locally finite open refinement covering $X$. Otherwise list
$\mathcal{U} = \{U_0, U_1, \dots\}$, with repetitions if $\mathcal{U}$ is finite. Put
$F_n = X \setminus (U_0 \cup \dots \cup U_n)$. These sets are closed and decrease, and their
intersection is empty since the $U_n$ cover $X$. Choose open sets $G_n \supseteq F_n$ with
$\bigcap_n \overline{G_n} = \emptyset$, and put $W_0 = U_0$ and
$$W_{k+1} = U_{k+1} \cap G_0 \cap \dots \cap G_k.$$
Each $W_n$ is open and contained in $U_n$. The $W_n$ cover $X$: given $x$, let $n$ be least
with $x \in U_n$. If $n = 0$, then $x \in W_0$. If $n = k + 1$, then $x \notin U_0 \cup \dots
\cup U_k$, so $x \in F_k \subseteq F_i \subseteq G_i$ for every $i \le k$, and $x \in W_{k+1}$.
The family $(W_n)$ is locally finite: given $x$, choose $m$ with $x \notin \overline{G_m}$. The
open neighbourhood $X \setminus \overline{G_m}$ of $x$ misses $W_{k+1}$ whenever $k \ge m$, since
then $W_{k+1} \subseteq G_m$; so it meets $W_n$ only for $n \le m$. Hence the sets $W_n$ form a
locally finite open cover of $X$ refining $\mathcal{U}$, which proves the claim.

*The criterion holds in $X$.* Let $F_0 \supseteq F_1 \supseteq \cdots$ be closed sets with
empty intersection. Write each $F_i = \bigcap_k W_{i,k}$ with every $W_{i,k}$ open, and fix a
bijection $m \mapsto (i(m), k(m))$ from $\mathbb{N}$ to $\mathbb{N} \times \mathbb{N}$ with
$i(m) \le m$ (the inverse of Cantor's pairing function, say). Put
$$H_n = \bigcap_{m \le n} W_{i(m), k(m)}.$$
It is a finite intersection of open sets, so it is open. It contains $F_n$: for $m \le n$ we
have $i(m) \le n$, so $F_n \subseteq F_{i(m)} \subseteq W_{i(m), k(m)}$. And
$\bigcap_n H_n = \emptyset$: a point in every $H_n$ lies in every $W_{i,k}$, taking $n$ to be the
index $m$ of $(i, k)$, hence in every $F_i$, and there is no such point. By normality there is an
open set $G_n$ with $F_n \subseteq G_n$ and $\overline{G_n} \subseteq H_n$: apply normality to the
disjoint closed sets $F_n$ and $X \setminus H_n$. Then
$\bigcap_n \overline{G_n} \subseteq \bigcap_n H_n = \emptyset$. By the claim, $X$ is countably
paracompact. $\blacksquare$

Conversely, a countably paracompact space satisfies the criterion of the claim, by the theorem on
[decreasing closed sets in a countably paracompact space](countably-paracompact-decreasing-closed-sets.md).
