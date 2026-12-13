---
name: Countable dispersion sets and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.AlexandroffDuplicate.dispersion_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has [a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ has a countable dispersion set.

## Proof

Restrict a countable dispersion set to the inner copy to get one in $X$. Conversely, for a countable dispersion set $C$ in $X$, remove only its inner copy $i[C]$. Any connected subset of what remains that meets the outer layer is a singleton, since outer singletons are clopen. Every other connected subset lies in $i[X\setminus C]$ and hence has at most one point. $\blacksquare$
