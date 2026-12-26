---
name: 'Countable paracompactness and bounded heights'
order: 16
status: lean
lean: TopologyByExample.ColumnSequences.Data.countablyParacompact_iff
---
## Statement

The space is countably paracompact if and only if the heights have
a common eventual bound.

## Proof

*Sufficiency.* A bound gives [metrizability](metrizability.md) and
hence paracompactness.

*Necessity.* The sets $F_k=\bigcup_{n\ge k}K_n$ are closed. A band
at a column with index less than $k$ misses $F_k$, and all sequence
terms and tips lie outside the [closed set $Q$](bottom.md). The $F_k$
decrease to the empty set. By the
[decreasing closed set criterion](../../../theorems/countably-paracompact-closed-sequence-criterion.md),
there are open sets $G_k\supseteq F_k$ with
$\bigcap_k\overline{G_k}=\varnothing$.

For each $n$ the intersection of $G_k$ for $k\le n$ is an open
neighbourhood of $K_n$. By the [compact selection argument](compact-selection.md)
it contains $B_n(K_n,g(n))$ for some cutoff $g(n)$. Given $i$,
choose $k$ with $y_i\notin\overline{G_k}$. Then $x_{i,n}\notin G_k$
eventually, so for sufficiently large $n\ge k$ we must have
$h_i(n)\le g(n)$. $\blacksquare$
