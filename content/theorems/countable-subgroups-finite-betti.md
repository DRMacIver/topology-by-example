---
name: Finite generation of fundamental groups from a finite first Betti number and free countable subgroups
kind: general
concerns:
  properties: [finitely-generated-fundamental-group, euler-characteristic-zero]
status: lean
lean: TopologyByExample.fg_pi1_of_free_countable_subgroups_of_finite_betti
---
## Statement

Suppose every countable subgroup of every fundamental group of $X$
is free. If $H_1(X;\mathbb Q)$ is finite-dimensional, then $X$ has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Fix $G=\pi_1(X,x)$. By the
[criterion using countable subgroups](countable-subgroups-finite-generation.md)
it suffices to show that a countable subgroup $H$ is finitely generated
whenever its abelianisation embeds by inclusion into that of $G$.
The latter is the first integral homology of the path component of
$x$, a direct summand of $H_1(X;\mathbb Z)$ since singular chains split
over path components.

A free basis of $H$ thus gives linearly independent integral classes
in $H_1(X;\mathbb Z)$. Their images in $H_1(X;\mathbb Q)$ are still
linearly independent. Indeed, choose integral cycles representing
the classes in a proposed rational relation. Clearing denominators
in both the relation and a rational chain witnessing it gives an
integral relation. Hence the free basis is finite. $\blacksquare$
