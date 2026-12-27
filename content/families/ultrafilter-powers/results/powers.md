---
name: 'When a power is Menger'
order: 2
status: lean
lean: TopologyByExample.Canjar.menger_iff
references:
  - source: chodounsky-repovs-zdomskyy-2015-mathias
    locator: 'Claim 5.5, p. 10'
    note: 'Finite powers of arbitrary Menger filters.'
---
## Statement

For a nonempty set $J$, the power $p^J$ is Menger if and only if $J$
is finite and $p$ is Menger.

## Proof

*Finite powers of a Menger ultrafilter.* Put $C=2^{\mathbb N}$,
viewed as a space of subsets of $\mathbb N$. Consider
$$
 p\times C^J\longrightarrow p^J,\qquad
 (A,(B_j)_{j\in J})\longmapsto (A\cup B_j)_{j\in J}.
$$
The map is continuous, since each output bit is determined by two
input bits. It is onto when $J$ is finite. To obtain $(B_j)_{j\in J}$
in the target take $A=\bigcap_{j\in J}B_j\in p$. Since $C^J$ is
compact, the [domain is Menger](../../../theorems/product-menger-compact.md).
Pulling back open covers gives Menger selection in the image.

*Necessity.* Any single projection shows $p$ is Menger by the same
argument with pullbacks. If $J$ were infinite, $p$ would have to be
[compact](../../../theorems/infinite-power-menger-implies-compact.md).
Yet the clopen sets $\{A\in p:n\in A\}$ cover it with no finite
subcover. The complement of any finite set of indices lies in $p$
and misses all the corresponding clopen sets. $\blacksquare$
