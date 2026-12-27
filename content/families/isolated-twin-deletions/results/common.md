---
name: 'Common limits of projections of closed sets'
order: 8
when: [selective]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.common
---
## Statement

In a selective $K$, if the closed sets $F_n$ have empty
intersection, then $\bigcap_n\overline{p[F_n]}$ is countable.

## Proof

Repeat each $F_n$ infinitely often in a sequence. If the common
projected closure were uncountable then selectivity would
give a convergent sequence in $K$ with one term from each set
of this repeated list. For each $n$ a subsequence lies in
$F_n$, so the limit belongs to every $F_n$. $\blacksquare$
