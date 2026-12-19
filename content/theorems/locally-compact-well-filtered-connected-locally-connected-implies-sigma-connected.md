---
name: σ-connectedness in locally compact well-filtered spaces
kind: implication
hypotheses: [connected, locally-connected, locally-compact, well-filtered]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.BaireClosedPartitions.wellFiltered
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md) space that is
[locally compact](../properties/locally-compact.md) and
[well-filtered](../properties/well-filtered.md) is
[σ-connected](../properties/sigma-connected.md).

## Proof

Let $F$ be a closed subspace of such a space $X$. Intersecting a
compact neighbourhood base at a point of $F$ with $F$ gives a compact
neighbourhood base in $F$, since closed subsets of compact spaces
are compact.

Also, $X$ is [quasi-sober](locally-compact-well-filtered-implies-quasi-sober.md).
Every irreducible closed subset of $F$ is irreducible and closed in
$X$, so it is the closure of a point. This point belongs to $F$ and
has the same closure there. Thus $F$ is quasi-sober and hence
[well-filtered](quasi-sober-implies-well-filtered.md).

Consequently $F$ is [Baire](locally-compact-well-filtered-implies-baire.md).
The [closed partition criterion](baire-closed-subspaces-locally-connected-closed-partitions.md)
now gives σ-connectedness of $X$. $\blacksquare$
