---
name: Analytic and coanalytic ideals have meagre restrictions
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.meagreRestrictions_of_analytic
---
## Statement

Identify subsets of $\mathbb N$ with their characteristic functions
in [Cantor space](../spaces/cantor-set/index.md). Let $I$ be an
[ideal](transversal-single-ideal.md) on $\mathbb N$, possibly
the whole power set. A set is *positive* for $I$ if it lies
outside $I$.

Say that $I$ has *meagre restrictions* if each positive $D$
contains a positive $C$ for which
$$
 I_C=\{E\subseteq\mathbb N\mid E\cap C\in I\}
$$
is [meagre](../glossary/meagre-and-nowhere-dense.md) in Cantor space.

If $I$ is [analytic or coanalytic](../glossary/analytic-and-projective-sets.md),
then $I$ has meagre restrictions.

## Proof

Fix a positive $D$. We show that $C=D$ works.
The family $I_D$ is an ideal since intersection with $D$ preserves
inclusions, finite unions and finiteness. It omits $\mathbb N$
since $D\notin I$.

*The Baire property.* The map $E\mapsto E\cap D$ is continuous
since each output bit is either constant or the corresponding
input bit. Thus $I_D$ or its complement is a
[continuous preimage of an analytic set](analytic-preimage-baire-property.md)
and has the [Baire property](baire-property-hull.md).
This property passes to complements, since the complement of
an open set differs from its interior by a nowhere dense set.

*Meagreness.* Suppose $I_D$ were nonmeagre. Choose an open set
differing from it by a meagre set. This open set is nonempty,
so it contains a cylinder given by some finite prefix. On that
cylinder the complement of $I_D$ is meagre. Flipping finitely
many bits preserves membership in $I_D$, since the ideal contains
all finite sets. These flips are homeomorphisms carrying the
cylinder to every cylinder of the same length. Hence the
complement of $I_D$ is meagre in the whole space.

The homeomorphism $E\mapsto\mathbb N\setminus E$ would then
carry $I_D$ to another set with meagre complement. Cantor space
is [Baire](countably-compact-regular-implies-baire.md) by
compactness and metrizability, hence
[nonmeagre in itself](baire-nonempty-implies-second-category.md).
The two sets must meet, putting both a set and its complement in
$I_D$. This contradicts $\mathbb N\notin I_D$. $\blacksquare$

Meagre restrictions on the first two ideals suffice for a
[construction of three row ideals from a scale](alpha-interval-display.md).
