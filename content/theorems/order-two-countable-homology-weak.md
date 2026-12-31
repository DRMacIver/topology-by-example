---
name: Finite generation of fundamental groups from homology in dimension at most one under simply connected neighbourhoods
kind: implication
hypotheses: [dim-at-most-one, countably-paracompact, meta-lindelof, weakly-locally-simply-connected, finitely-generated-homology]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_pi1_of_homology
lean_proof: "@TopologyByExample.CWComplexes.SemilocallySimple.fg_pi1_of_homology X t h1 h2 h3 h5 (@TopologyByExample.LiftedGroups.weak X t h4)"
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

At each point take an open neighbourhood contained in a simply
connected neighbourhood. Every loop in the smaller neighbourhood
contracts in the larger one.
Consequently any two paths in this open neighbourhood with the same
endpoints are homotopic relative to their endpoints in $X$.
Thus for each $x\in X$, every
[countable subgroup](order-two-countable-subgroups.md) of
$G=\pi_1(X,x)$ is free.

The abelianisation of $G$ is the first integral homology of the path
component of $x$. This is a direct summand of $H_1(X;\mathbb Z)$,
since singular chains split over path components, so it is finitely
generated.

For any countable subgroup $H$ whose abelianisation embeds by inclusion
in that of $G$, the abelianisation of $H$ is therefore finitely generated
as well. Since it is free abelian on a free basis of $H$, that basis
is finite. The [criterion using countable subgroups](countable-subgroups-finite-generation.md)
now gives finite generation of $G$. $\blacksquare$
