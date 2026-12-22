---
name: 'The compact-finite sets do not form a $P$-ideal'
order: 3
status: lean
lean: TopologyByExample.TraceFan.not_directed_of_ch
---
## Statement

Call a subset of $X$ *compact-finite* if it meets every compact set in
a finite set. The compact-finite sets do not form a *$P$-ideal*. There
is a sequence of compact-finite sets for which no compact-finite set
contains all but finitely many points of each term.

## Proof

Take the sequence of rows $R_n$. Each compact set remains compact on
adjoining $\infty$, so its intersection with $Y$ is
[small](compact-sets.md). Each $A_\alpha$ meets each row finitely,
so each row is compact-finite.

If $D$ contains all but finitely many points of each row, choose $g(n)$
such that $(n,m)\in D$ whenever $m\ge g(n)$. Some $A_\alpha$ contains
infinitely many such points. Then $D$ meets the compact set
$A_\alpha\cup\{\infty\}$ infinitely often. $\blacksquare$
