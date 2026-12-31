---
name: 'Finite fundamental groups from vanishing first homology in dimension at most one under local path connectedness and semilocal simple connectivity'
kind: implication
hypotheses: [dim-at-most-one, countably-paracompact, meta-lindelof, locally-path-connected, semilocally-simply-connected, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.finite_pi1
lean_proof: "@TopologyByExample.CWComplexes.SemilocallySimple.finite_pi1 X t h1 h2 h3 h6 (@TopologyByExample.LiftedGroups.path X t h4 h5)"
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

At each point take a path connected open neighbourhood in which
all loops at the point contract in $X$. Joining other basepoints
to it by paths shows that all loops in the neighbourhood contract
in $X$.
Consequently any two paths in this open neighbourhood with the same
endpoints are homotopic relative to their endpoints in $X$.
Thus for each $x\in X$, every
[countable subgroup](order-two-countable-subgroups.md) of
$G=\pi_1(X,x)$ is free.

The abelianisation of $G$ is the first integral homology of the path
component of $x$. This is a direct summand of $H_1(X;\mathbb Z)$
by the decomposition of singular chains over path components.
Hence the abelianisation of $G$ vanishes.

Every countable subgroup whose abelianisation embeds in that of $G$
is then trivial, since a nontrivial free group has nonzero
abelianisation. The [criterion using countable subgroups](countable-subgroups-finite-generation.md)
shows that $G$ is finitely generated. It is therefore itself countable,
so the same argument applies to $G$ and shows that it is trivial. $\blacksquare$
