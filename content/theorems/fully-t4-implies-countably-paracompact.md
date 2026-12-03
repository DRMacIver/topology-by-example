---
name: Fully T₄ spaces are countably paracompact
kind: implication
status: lean
lean: TopologyByExample.FullyT4Space.countablyParacompactSpace
hypotheses:
- fully-t4
conclusion: countably-paracompact
---
## Statement

Every [fully T₄](../properties/fully-t4.md) space is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $(F_n)_{n \in \mathbb{N}}$ be a decreasing sequence of closed subsets of
$X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$. Their complements
$X \setminus F_n$ form an open cover of $X$. By the
[point-star form of full T₄](../properties/fully-t4.md), choose an open
point-star refinement $\mathcal{V}$ of $\{X \setminus F_n : n \in \mathbb{N}\}$,
and for each $n$ let $U_n$ be the union of all $V \in \mathcal{V}$ meeting
$F_n$. Because $\mathcal{V}$ covers $X$, each $U_n$ is an open neighbourhood of
$F_n$.

For any $x \in X$, the union of all members of $\mathcal{V}$ containing $x$
lies in some $X \setminus F_k$. Hence no member of $\mathcal{V}$ containing $x$
meets $F_k$, so $x \notin U_k$. Thus $\bigcap_{n \in \mathbb{N}} U_n = \emptyset$.

Since every fully T₄ space is [normal](fully-t4-implies-normal.md), for each
$n$ we may choose an open set $G_n$ with
$F_n \subseteq G_n \subseteq \overline{G_n} \subseteq U_n$. Then
$\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$, and the
[closed-sequence criterion](countably-paracompact-closed-sequence-criterion.md)
gives countable paracompactness of $X$. $\blacksquare$
