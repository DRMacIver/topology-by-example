---
value: true
status: lean
lean: TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
---
## Proof

The topology of $D$ is the order topology of the lexicographic order, so it
suffices to show that this order is complete. Let $L = [0, 1] \times \{0, 1\}$
with the lexicographic order. The orders on $[0, 1]$ and on $\{0, 1\}$ are
complete: a subset of $[0, 1]$ is bounded in $\mathbb{R}$, so if it is nonempty
it has a least upper bound and a greatest lower bound in $\mathbb{R}$, and these
lie in $[0, 1]$, while the empty set has least upper bound $0$ and greatest
lower bound $1$; and $\{0, 1\}$ is finite. So $L$ is a complete linear order, by
the theorem that
[a lexicographic product of two complete linear orders is complete](../../theorems/lexicographic-product-complete.md).

The set $D$ is the interval $\{s \in L : a \le s \le b\}$ of $L$, with
$a = (0, 1)$ and $b = (1, 0)$, and its order is the restriction of that of $L$.
Let $S \subseteq D$, and let $u$ be the least upper bound in $L$ of
$S \cup \{a\}$. Then $a \le u$, and $u \le b$ since $b$ is an upper bound of
$S \cup \{a\}$, so $u \in D$. It is an upper bound of $S$, and every upper bound
of $S$ in $D$ is at least $a$, so it is an upper bound of $S \cup \{a\}$ and
hence at least $u$. So $u$ is the least upper bound of $S$ in $D$. In the same
way the greatest lower bound in $L$ of $S \cup \{b\}$ is the greatest lower bound
of $S$ in $D$. $\blacksquare$
