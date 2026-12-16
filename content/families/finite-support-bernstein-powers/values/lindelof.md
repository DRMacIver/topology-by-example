---
property: lindelof
value: true
status: lean
lean: TopologyByExample.FiniteBernsteinPower.lindelof
---
Starting from $\mathbf o$, let $E_n$ consist of the points obtainable
by at most $n$ changes of a single coordinate. We show by induction
that $E_n\times Z$ is Lindelöf for every second-countable $Z$.
For $n=0$ this is just Lindelöfness of $Z$.

Let $D$ be the one-point compactification of the discrete set $I$,
allowing an isolated extra point when $I$ is finite. Map
$D\times E_n\times B\times Z$ onto $E_{n+1}\times Z$ by replacing
the coordinate specified by $D$ with the given value in $B$, leaving
the $Z$ coordinate unchanged. The extra point makes no replacement.
For each $i\in I$ the test that the chosen coordinate is $i$ is clopen,
so each output coordinate is continuous. The domain is Lindelöf by
the inductive hypothesis with the second-countable space $B\times Z$
and the [compact factor theorem](../../../theorems/product-lindelof-compact-factor.md).
Thus so is its image. Taking $Z$ to be a singleton shows that
each $E_n$ is Lindelöf. Their countable union is the whole space. $\blacksquare$
