---
name: 'Every open piece maps onto ordinary Baire space'
order: 10
status: lean
lean: TopologyByExample.RigidTraces.section_patch
---
## Statement

Every nonempty open $O\subseteq X$ admits a continuous surjection
onto ordinary Baire space with a section whose range is closed
discrete in $O$. The section is a set-theoretic right inverse.
Consequently $O$ is neither [normal](../../../properties/normal.md)
nor [projectively Menger](../../../properties/projectively-menger.md).

## Proof

The set $O$ contains an ordinary cylinder on some initial segment
of length $n$. Send $x\in O$ to $(x(n+2k))_{k\in\mathbb N}$. This
is continuous since ordinary coordinates are continuous. Given any
branch $a$, extend the chosen initial segment by alternating the
coordinates of $a$ with zeros. This is a right inverse.

Its range is contained in the closed set on which every coordinate
$n+2k+1$ vanishes. This set has empty ordinary interior since we can
change one such coordinate beyond any prescribed initial segment.
The [nowhere density calculation](../../../theorems/nodec-branch-traces.md)
makes the range closed discrete even in $X$.

Now $O$ is separable, as it inherits a countable π-base. A closed
discrete set of size $\mathfrak c$ rules out normality by
[Jones' lemma](../../../theorems/jones-lemma-implies-not-normal.md).
The image is a separable metrizable space failing the Menger property
by the [coordinate cover argument](../projectively-menger.md). $\blacksquare$
