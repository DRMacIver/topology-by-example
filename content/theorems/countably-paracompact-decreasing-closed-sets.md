---
name: Decreasing closed sets with empty intersection in a countably paracompact space
kind: general
status: lean
lean: TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
concerns:
  properties: [countably-paracompact]
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
space and let $F_0 \supseteq F_1 \supseteq F_2 \supseteq \cdots$ be closed subsets
of $X$ with $\bigcap_n F_n = \emptyset$. Then there are open sets
$G_0 \supseteq G_1 \supseteq G_2 \supseteq \cdots$ with $F_n \subseteq G_n$ for
every $n$ and $\bigcap_n \overline{G_n} = \emptyset$.

## Proof

The open sets $X \setminus F_n$ cover $X$, since $\bigcap_n F_n = \emptyset$.
They form a countable open cover, so it has a locally finite open refinement
$\mathcal{V}$ covering $X$. For each $V \in \mathcal{V}$ choose $m(V)$ with
$V \subseteq X \setminus F_{m(V)}$. Put
$$G_n = \bigcup \{V \in \mathcal{V} : V \cap F_n \ne \emptyset\}.$$

*Each $G_n$ is open and contains $F_n$.* It is a union of open sets. A point
$x \in F_n$ lies in some $V \in \mathcal{V}$, which then meets $F_n$, so
$x \in G_n$.

*The $G_n$ decrease.* If $a \le b$, then $F_b \subseteq F_a$, so every
$V \in \mathcal{V}$ that meets $F_b$ meets $F_a$, and $G_b \subseteq G_a$.

*The closures have empty intersection.* Suppose that
$x \in \overline{G_n}$ for every $n$. Choose a neighbourhood $T$ of $x$ meeting
only finitely many members of $\mathcal{V}$, and let $N$ be the largest of the
numbers $m(V)$ for these members ($N = 0$ if there are none). Since
$x \in \overline{G_N}$, the neighbourhood $T$ meets $G_N$, so there are
$V \in \mathcal{V}$ meeting $T$ and a point $z \in V \cap F_N$. As $V$ meets $T$,
$m(V) \le N$, hence $F_N \subseteq F_{m(V)}$ and $z \in F_{m(V)}$. But
$V \subseteq X \setminus F_{m(V)}$, a contradiction. $\blacksquare$
