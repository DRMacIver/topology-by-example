---
name: 'Cut-point spaces are noncompact'
kind: implication
hypotheses: [cut-point-space]
conclusion: ~compact
status: lean
lean: TopologyByExample.ForbiddenTriples.not_compact_of_cutPointSpace
cross_ids:
  pi-base: [T000638]
---
## Statement

No cut-point space is compact.

## Proof

Suppose $X$ is compact, connected and nonempty and each point cuts
it. Every cut point is closed or isolated. Thus every nonempty proper
closed set contains a closed point, since otherwise it would also be
open. There is at least one closed point, as a connected space of
isolated points cannot have a cut point.

Fix a root $r$ distinct from some closed point. For each closed point
$p\ne r$ separate $X\setminus\{p\}$ into two disjoint nonempty open
sets $U_p,V_p$ with $r\in U_p$. Both $U_p\cup\{p\}$ and
$D_p=V_p\cup\{p\}$ are closed, and the former is connected. Indeed, a
separation into two closed parts would separate $X$ on adjoining $D_p$
to the part containing $p$. Hence if $q$ is a closed point in $V_p$,
then $U_p\cup\{p\}$ lies in $U_q$, so $D_q\subseteq V_p$.

In fact $V_p$ always contains a closed point. Take any $z\in V_p$.
If $z$ is not closed, it is isolated, so removing it leaves two
nonempty separated parts that are closed in $X$. The connected set
$U_p\cup\{p\}$ lies entirely in one part, so the other is a nonempty
proper closed subset of $V_p$ and contains a closed point.

Every nonempty chain of the $D_p$ has a nonempty closed intersection by
compactness. It misses $r$, so contains a closed point $q$. The nesting
argument gives $D_q$ inside each member of the chain. By Zorn’s lemma
there is a minimal $D_p$, contradicting the existence of a closed point
in $V_p$.
$\blacksquare$
