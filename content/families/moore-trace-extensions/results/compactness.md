---
name: 'A cofinite trace criterion for compactness'
order: 11
status: lean
lean: TopologyByExample.MooreTraces.Data.compact_iff
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.7, p. 154'
    note: 'The cited sufficient condition assigns the whole set of integers to the whole space.'
---
## Statement

The space $Y$ is compact if and only if $X$ is compact
and some finite family of traces covers all but finitely many integers.

## Proof

*Sufficiency.* Take a finite family $\mathcal F$
as in the statement. Each $X\cup B^0$ with
$B\in\mathcal F$ is [compact](piece.md).
These sets together with finitely many integer singletons
cover $Y$.

*Necessity.* The [closed copy](embedding.md) of $X$ is compact.
Use the open cover of $Y$ consisting of all $B^0$
and all integer singletons. The lifted sets in a finite
subcover cover all but finitely many integers. $\blacksquare$
