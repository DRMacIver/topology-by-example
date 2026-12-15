---
name: Continuous maps from locally path connected spaces
status: lean
lean: TopologyByExample.CofiniteEarring.lift
order: 1
---
## Statement

Let $Z$ be locally path connected. A continuous map from $Z$ into the
[bouquet with cofinite open neighbourhoods](../index.md) is continuous
also for the [original bouquet topology](../../four-point-circle-earring/index.md).

## Proof

Let $f$ be such a map. At any $z$ for which $f(z)=o$, continuity follows
since the two topologies give $o$ exactly the same neighbourhoods.

Away from $o$ send $p_n,a_n,b_n$ to $n$ in the
[cofinite naturals](../../cofinite-naturals/index.md). This map is continuous
since omitting finitely many triples and $o$ leaves an open set.
Thus every path avoiding $o$ lies in a single triple, as
[paths in the cofinite naturals are constant](../../../theorems/countable-t1-paths-constant.md).

For $f(z)\ne o$, choose an open path connected neighbourhood of $z$
whose image avoids $o$. Its image lies in one triple. The two topologies
agree on this triple, since any relatively open subset of it in the
original topology becomes open in the coarser space on adjoining
all the other triples and leaving out $o$. Hence $f$ is continuous
at $z$ in the original topology too. $\blacksquare$
