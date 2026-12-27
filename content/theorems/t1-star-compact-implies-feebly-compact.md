---
name: 'T₁ star-compact spaces are feebly compact'
kind: implication
hypotheses: [t1, star-compact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.feeblyCompact
---
## Statement

Every [T₁](../properties/t1.md), [star-compact](../properties/star-compact.md)
space is [feebly compact](../properties/feebly-compact.md).

## Proof

Suppose $(U_n)$ is a locally finite sequence of nonempty open sets
and choose $u_n\in U_n$. Take the family of open sets $W$ that meet
only finitely many terms and satisfy
$$
u_n\in W \ \Longrightarrow\ W\subseteq U_n
$$
for every $n$. These sets cover the space. Indeed, at $x$ start with
an open neighbourhood meeting only finitely many terms. For each such
index $n$ intersect the neighbourhood with $U_n$ if $u_n=x$, and
otherwise remove $u_n$. The resulting neighbourhood is open by T₁.

Choose finitely many members whose union has full star. For all large
$n$ this union misses $U_n$. Yet every cover member containing $u_n$
lies inside $U_n$, so $u_n$ lies outside the star. This contradiction
proves feeble compactness. $\blacksquare$
