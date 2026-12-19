---
value: false
status: lean
lean: TopologyByExample.LiphamThin.ThinRefinement.not_firstCountableTopology
---
## Proof

The points $(c,\{0\})$, $c\in C$, form a copy of $C$ in $Z$ that does not contain $p$: the quotient map is closed, because the apexes form a closed discrete set, so it restricts to a closed embedding of $C\times\{\{0\}\}$. Since $X$ and $Z$ have the same neighbourhoods at points other than $p$, this is a copy of $C$ in $X$ too. The thin bridge tree is [not sequential](../thin-bridge-tree/sequential.md). Since [first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md), [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md) and [subspaces of first countable spaces are first countable](../../theorems/subspace-first-countable.md), $X$ is not first countable. $\blacksquare$
