---
name: 'Countable subsets of compact sets lie in finite blocks'
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.capture
order: 6
---
## Statement

In the [group](../index.md), every countable subset of a compact
set is contained in a single block.

## Proof

The empty set lies in the zero block. Otherwise enumerate the
countable subset as $(x_n)$, repeating terms if necessary, and
choose codes $v_n$ for its points.
Apply [prediction](prediction.md) to the table with value $v_n$
at $(n,D)$ for every $D$. At the resulting stage $\alpha$ all
$v_n$ are old and $T_\alpha(n,\varnothing)=v_n$.

If their values lie in a single block by the end of this stage,
the equalities with codes for points in that block
[persist](construction.md), so the conclusion follows.

Otherwise [the third requirement](construction.md) gives a
projection of the final group into $F^{\mathbb N}$ and terms
$w_i$ of the sequence whose projections equal one at every
$j\le i$. Hence their projections converge to the constant one
vector. The projection of the given compact set is closed, so it
contains that vector.

But the [zero cylinders](construction.md) of these columns were
recorded. Each final block lies in one of them and every point of
the group belongs to a block. Thus the constant one vector is absent
from the projection of the entire group, a contradiction.
$\blacksquare$
