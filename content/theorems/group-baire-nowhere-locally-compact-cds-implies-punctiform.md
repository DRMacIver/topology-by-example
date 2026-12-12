---
name: Nowhere locally compact Hausdorff Baire groups with a countable dispersion set are punctiform
kind: implication
hypotheses:
- admits-topological-group-structure
- t2
- baire
- nowhere-locally-compact
- has-countable-dispersion-set
conclusion: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.group_baire_nowhereLocallyCompact_cds_punctiform
---
## Statement

Every [nowhere locally compact](../properties/nowhere-locally-compact.md)
[Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space that
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [punctiform](../properties/punctiform.md).

## Proof

Fix a compatible group structure on $X$ and a countable dispersion set $D$.
Let $K$ be a compact connected subset of $X$. For each $d \in D$ the translate
$dK$ is compact, hence closed, and has empty interior. By the Baire property
there is a point $a$ outside all these translates.
Then $aK^{-1}$ misses $D$, since $ax^{-1}=d$ would give $a=dx$.
Thus $aK^{-1}$ is a connected subset of the totally disconnected space
$X \setminus D$, so it has at most one point. The same holds for $K$.
$\blacksquare$
