---
name: Compact subsets
status: lean
lean: TopologyByExample.LinkedGridRows.compact_iff
order: 1
---
## Statement

A subset $K$ is compact if and only if it lies in finitely many
rows $R_n$ and $K\cap R_n$ is finite whenever $p_n\notin K$.

## Proof

*Necessity.* The sets $R_n\cup D_{n+1}$ form an open cover.
A finite subcover of $K$ puts it in finitely many rows.

Suppose $K\cap D_n$ is infinite. It has an infinite subset $C$
with a small set of indices. If one column contains infinitely many
dots of $K\cap D_n$, take those dots. Otherwise $K\cap D_n$
itself suffices.

The set $C\cup\{p_n\}$ is closed. The only pole in its complement
that imposes any condition on $D_n$ is $p_{n-1}$ when $n>0$,
and it allows the omission of $C$. If $p_n\notin K$, then
$C$ is closed in $K$. This is impossible because $C$ is infinite
and discrete.

*Sufficiency.* If $p_n\in K$, the set $K\cap R_n$ is closed in
the [compact row](../weakly-locally-compact.md) $R_n$, since its
relative complement consists of isolated points. If $p_n\notin K$,
the intersection is finite. Thus $K$ is a finite union of compact
sets. $\blacksquare$
