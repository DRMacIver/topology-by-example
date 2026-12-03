---
name: Open supersets of decreasing closed sets in countably metacompact spaces
kind: general
status: lean
lean: TopologyByExample.exists_open_supersets_of_countablyMetacompactSpace
concerns:
  properties: [countably-metacompact]
---
## Statement

In a [countably metacompact](../properties/countably-metacompact.md) space $X$, every decreasing sequence $(F_n)_{n \in \mathbb{N}}$ of closed subsets with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$ admits open supersets $G_n \supseteq F_n$ ($n \in \mathbb{N}$) with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$.

## Proof

Because $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, the open complements $X \setminus F_n$ ($n \in \mathbb{N}$) form a countable open cover of $X$. By countable metacompactness, this cover has a point-finite open refinement $\mathcal{V}$. For each $V \in \mathcal{V}$, choose an index $i(V) \in \mathbb{N}$ such that $V \subseteq X \setminus F_{i(V)}$, and define
$$G_n = \bigcup \{V \in \mathcal{V} : i(V) > n\}.$$
Each $G_n$ is open.

Given $x \in F_n$, pick $V \in \mathcal{V}$ with $x \in V$. Then $x \notin F_{i(V)}$. If $i(V) \le n$, then $F_n \subseteq F_{i(V)}$ because the sequence $(F_k)$ is decreasing, contradicting $x \in F_n$; thus $i(V) > n$, giving $x \in V \subseteq G_n$. Hence $F_n \subseteq G_n$ for every $n \in \mathbb{N}$.

For any $x \in X$, only finitely many members $V \in \mathcal{V}$ contain $x$. Let $N$ be the maximum of $i(V)$ over those finitely many sets (or $0$ if none, though $\mathcal{V}$ covers $X$). Then no $V \in \mathcal{V}$ containing $x$ satisfies $i(V) > N$, so $x \notin G_N$. Hence $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. $\blacksquare$
