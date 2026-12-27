---
name: "Quasi-regular spaces of finite cellularity have partition topologies"
kind: implication
hypotheses: [quasi-regular, countably-many-regular-open-sets]
conclusion: partition-topology
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.partition
---
## Statement

A [quasi-regular](../properties/quasi-regular.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

Fix one of the [finitely many irreducible components](finite-regular-open-algebra.md),
say $Z$. The complement $G$ of the union of the other components is
open and nonempty. Indeed, a finite cover of $Z$ by those closed sets
would put $Z$ in a single other component. Since $G\subseteq Z$, it is
dense in $Z$.

If an open set $U$ meets $Z$, then $U\cap G$ is nonempty. Take a
nonempty open $V$ whose closure lies in $U\cap G$. Again $V$ is dense
in $Z$, so $Z\subseteq U$. Thus $U$ is a finite union of components
and is closed. $\blacksquare$
