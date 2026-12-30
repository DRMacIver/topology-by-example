---
name: Finite generation of abelian fundamental groups in dimension at most one under simply connected neighbourhoods
kind: implication
hypotheses: [dim-at-most-one, countably-paracompact, meta-lindelof, weakly-locally-simply-connected, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.fg_pi1_of_abelian
lean_proof: "@TopologyByExample.CWComplexes.SemilocallySimple.fg_pi1_of_abelian X t h1 h2 h3 h5 (@TopologyByExample.LiftedGroups.weak X t h4)"
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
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

An abelian free group has at most one free generator, since two
distinct free generators do not commute. Thus every countable subgroup
of $G$ is finitely generated. The
[criterion using countable subgroups](countable-subgroups-finite-generation.md)
gives finite generation of $G$. $\blacksquare$
