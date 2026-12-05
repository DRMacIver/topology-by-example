---
name: A Polish binary function group on the puncture
status: lean
lean: TopologyByExample.ClopenDispersionTree.polish_binary_function_group_puncture
---
## Statement

The continuous functions $X\setminus\{a\}\to\{0,1\}$, with the
compact-open topology and pointwise addition modulo two, form a Polish
topological group.

## Proof

Write $Y=T\setminus S_T$. On each surviving seed, continuous binary
functions [factor through the Cantor projection](puncture-clopen-pi-base.md),
and the compact section tests equality of the whole function. Its binary function
space is therefore homeomorphic to $C(C,\{0,1\})$.
This function space is discrete, because $C$ is compact and the target
is discrete. It is countable: each clopen subset of the second-countable
compact space $C$ is a finite union of members of a fixed countable
base.

The closed surviving seeds form a countable locally finite cover of
$Y$. Restriction embeds $C(Y,\{0,1\})$ into the product of their
countable discrete function spaces. Its image is the closed subgroup
specified by agreement on intersections. Compatible functions glue
continuously, since the closed cover is locally finite. Every compact
subset of $Y$ meets only finitely many pieces, so this correspondence
also identifies the compact-open topology with the subspace topology
of the product. A closed subspace of a countable product of countable
discrete spaces is Polish. Pointwise addition and inversion are
continuous in this representation.

The homeomorphism $Y\cong X\setminus\{a\}$ induces the required
homeomorphism of binary function groups. $\blacksquare$
