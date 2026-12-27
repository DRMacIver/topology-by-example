---
name: Gamma subcovers and the Gerlits–Nagy δ property
kind: implication
hypotheses: [gamma-space]
conclusion: delta-space
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.delta
---
## Statement

A space $X$ has the *Gerlits–Nagy $\delta$ property* if, for each
open [$\omega$-cover](gamma-and-omega-covers.md) $\mathcal U$, every
family of subsets of $X$ that contains $\mathcal U$ and is closed under
lower limits of sequences contains $X$. The lower limit of $(A_n)$ is
$$
\liminf_n A_n=\bigcup_n\bigcap_{k\ge n} A_k.
$$

If every open $\omega$-cover of $X$ contains a $\gamma$-cover,
then $X$ has the $\delta$ property.

## Proof

Choose a sequence of distinct members of a $\gamma$-subcover.
Each point belongs to all sufficiently late terms, so their lower limit
is $X$. $\blacksquare$
