---
name: Countable first-countable Scott spaces are locally compact
kind: implication
hypotheses: [countable, first-countable, scott]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CountableScott.locallyCompactSpace_of_firstCountable
---
## Statement

Every [countable](../properties/countable.md)
[first-countable](../properties/first-countable.md) space with the
[Scott topology](../properties/scott.md) is
[locally compact](../properties/locally-compact.md).

## Proof

Fix a point $x$ in an open set $U$. Write $U$ as the union of increasing
finite sets $F_n$ each containing $x$. The upward closures $\uparrow F_n$
are compact and lie in $U$. If none is a neighbourhood of $x$, take a
decreasing neighbourhood base $B_n$ at $x$ and choose
$a_n\in B_n\setminus\uparrow F_n$.

Now $V=U\setminus\bigcup_n\downarrow a_n$ contains $x$ and is upward
closed. Suppose a directed set has supremum in $V$. Some member $d$ lies
in $U$, hence in some $F_k$. No member above $d$ lies below any $a_n$
with $n\ge k$. For each $n<k$ some member is outside $\downarrow a_n$,
since otherwise the supremum would lie there. A common upper bound in the
directed set of these finitely many members and $d$ lies in $V$.
Thus $V$ is Scott open, contradicting $a_n\to x$. $\blacksquare$
