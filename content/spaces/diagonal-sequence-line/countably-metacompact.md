---
value: false
status: lean
lean: TopologyByExample.DiagonalSequenceLine.not_countablyMetacompactSpace
---
Let $F_k$ be the set of labels $r(n, s)$ with $n > k$. Each $F_k$ is closed: an assigned sequence has all its terms other than its limit among the ground points, which are labels of level $0$, so the complement of $F_k$ contains a tail of the sequence of each of its points. The sets $F_k$ decrease, and their intersection is empty since the labels are distinct.

Let $G_k \supseteq F_k$ be open. Then $G_k$ contains all but countably many ground points. Otherwise let $M$ be the uncountable set of ground points missing from $G_k$, and enumerate a countable dense subset of $M$ as a sequence $s$. The closure of the range of $s$ contains $M$ and is uncountable, so the point $x = r(k + 1, s)$ of $F_k \subseteq G_k$ was assigned a sequence of terms of $s$, all outside $G_k$. Since $G_k$ is open and contains $x$, it contains a tail of this sequence, a contradiction.

The ground set is uncountable, since it contains the distinct labels $r(0, s)$ of the constant sequences $s$. So some ground point lies in every $G_k$, and no open sets containing the $F_k$ have empty intersection. By the [characterisation through decreasing closed sets](../../theorems/countably-metacompact-decreasing-closed-sets.md), the space is not countably metacompact. $\blacksquare$
