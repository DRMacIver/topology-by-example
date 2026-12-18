---
name: 'Ordinal spaces are shrinking'
kind: implication
hypotheses: [ordinal-space]
conclusion: shrinking
status: lean
lean: TopologyByExample.OrdinalTopologySpace.shrinking
---
## Statement

Ordinal spaces are shrinking.

## Proof

In the Lindelöf case use [normality and paracompactness](normal-paracompact-implies-shrinking.md).
Otherwise we construct a clopen shrinking.

*The initial segment.* Given an open cover $\mathcal U$, the
[tail lemma](ordinal-space-tail-cover.md)
gives $c$ such that each $(c,y]$ lies in some cover member. Cover the
compact initial segment $[0,c]$ by finitely many clopen sets subordinate
to $\mathcal U$. Assign each of these sets to a member containing it.

*The tail.* If some member contains the whole clopen tail above $c$, assign it that
tail. Otherwise for each $U\in\mathcal U$ let $m(U)$ be the least
point above $c$ missed by $U$. The set $B$ of these first omissions
is unbounded, since for any $y$ some $U$ contains $(c,y]$ and then
$m(U)>y$. For each $b\in B$, choose a member $U$ whose $m(U)$ is the
next point of $B$ after $b$. Assign $(c,b]$ to this $U$. The interval
is clopen and lies in $U$. Distinct $b$ have distinct successors in
$B$, so each member receives at most one interval this way. The
intervals cover the tail by unboundedness.

Replace each member by the union of its assigned sets, taking the empty
union when necessary. These finite unions are clopen, lie in their
respective members and cover the space. $\blacksquare$
