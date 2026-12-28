---
value: false
status: lean
lean: TopologyByExample.GolombSheets.extension_not_stronglyStarLindelof
---
## Proof

The [Golomb space](../golomb-space/index.md) is not feebly compact,
[as shown for the joined sheets](../golomb-sheets/feebly-compact.md).
Choose a locally finite sequence of nonempty open sets $U_n$ in it.
The odd numbers are dense, since the closure of the progression
$1\bmod 2$ [contains every multiple of $2$](../golomb-space/results/multiples-in-closure.md).
Hence on every sheet
the sets $V_{i,n}=O_i\cap p^{-1}(U_n)$ are nonempty and open,
where $p$ is the projection to the Golomb space. For each $i$ this
sequence is locally finite in $X$ by continuity of $p$.

The extension is [feebly compact](../../theorems/quasi-h-closed-implies-feebly-compact.md).
For each $i$ choose a point $q_i$ every neighbourhood of which meets
infinitely many $V_{i,n}$. It must be a new point. Its trace contains
$O_i$, since otherwise it contains the exterior of $O_i$ and has a
neighbourhood missing all $V_{i,n}$. No two disjoint $O_i$ can belong
to one trace. Thus the $q_i$ are distinct and their neighbourhoods
$\{q_i\}\cup O_i$ are pairwise disjoint.

The new points form a [closed discrete set](../../theorems/katetov-extension-remainder.md).
Strong star-Lindelöfness would give a
[countable set meeting all these neighbourhoods](../../theorems/point-star-neighbourhoods-of-closed-discrete-sets.md).
This is impossible because there are uncountably many sheets. $\blacksquare$
