---
name: σ-connectedness in countably compact regular spaces
kind: implication
hypotheses: [connected, locally-connected, countably-compact, regular]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.BaireClosedPartitions.countablyCompact
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md) space that is
[countably compact](../properties/countably-compact.md) and
[regular](../properties/regular.md) is
[σ-connected](../properties/sigma-connected.md).

## Proof

Let $F$ be a closed subspace of such a space $X$. The closed
neighbourhood bases in $X$ restrict to closed neighbourhood bases
in $F$, so $F$ is regular. A countable cover of $F$ by open sets of
$X$ becomes a countable cover of $X$ upon adding $X\setminus F$.
A finite subcover then gives a finite cover of $F$ by members of the
original family. Thus $F$ is countably compact.

It follows that every closed subspace is
[Baire](countably-compact-regular-implies-baire.md).
Apply the [closed partition criterion](baire-closed-subspaces-locally-connected-closed-partitions.md)
to $X$. $\blacksquare$
