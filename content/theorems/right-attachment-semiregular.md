---
name: Semiregularity of the right attachment
kind: transfer
operator: right-attachment
conditions: [arg1.nonempty]
clauses:
  - [~arg1.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.RightAttachment.semiregular
lean_proof: 'fun h ↦ by let := h; exact TopologyByExample.RightAttachment.semiregular'
---
## Statement

The [right attachment](../operators/right-attachment.md) of a nonempty
semiregular space is semiregular.

## Proof

The open product $P=\mathbb Q\times X$ has a basis of regular open
rectangles. For any open set $U$ in the attachment, the trace of
$\operatorname{int}\overline U$ on $P$ is the interior in $P$ of the
closure in $P$ of $U\cap P$. A regular open subset of $P$ therefore
remains regular open in the attachment. The isolated point $p$ misses
its closure, and every neighbourhood of a shadow contains $p$.

The singleton $\{p\}$ is regular open since every shadow neighbourhood
meets $P$. Finally $W(q,r)$ has regular open trace $(q,r)\times X$.
If $s_t$ lies in the interior of its closure, some $W(t,u)$ lies in
that interior. Comparing traces gives $(t,u)\subseteq(q,r)$ since
$X$ is nonempty. Thus $q\le t<r$, so $s_t$ already belongs to $W(q,r)$.
This proves regular openness of the remaining basic sets. $\blacksquare$
