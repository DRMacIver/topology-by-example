---
name: 'Locally connected patches of a filled Julia set'
status: lean
lean: TopologyByExample.interior_subset_interior_of_locallyConnected_filledJuliaSubset
order: 14
---
## Statement

If $K_c$ is not locally connected, the interior relative to $K_c$ of any
locally connected subset of $K_c$ is contained in the plane interior of $K_c$.

## Proof

For $c=0$ the filled set is a [closed disc](zero.md). For $c\ne0$, every
point of $K_c$ has backward orbit with closure containing $J_c$, by the
[omitted values argument](../../quadratic-julia-sets/results/patches.md).
Since $f_c$ is open and $f_c^{-1}(K_c)=K_c$, a locally connected subspace
containing a relative neighbourhood of a boundary point would make
[all of $K_c$ locally connected](../../../theorems/backward-orbits-local-connectedness.md). $\blacksquare$
