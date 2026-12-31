---
name: Detecting finite generation on countable subgroups
kind: general
concerns:
  properties: [finitely-generated-fundamental-group, finitely-generated-homology]
status: lean
lean: TopologyByExample.fg_of_countable_subgroups
---
## Statement

A group $G$ is finitely generated if every countable subgroup $H$
for which the inclusion induces an injection
$H_{\mathrm{ab}}\to G_{\mathrm{ab}}$ on abelianisations is finitely
generated.

## Proof

Suppose $G$ is not finitely generated. Starting with $S_0=\{1\}$,
construct increasing finite sets $S_n$. Include in $S_{n+1}$ the
products and inverses of elements of $S_n$ and a point outside
$\langle S_n\rangle$. For each $g\in S_n\cap[G,G]$, write $g$ as a
finite product of commutators and their inverses, and also include
in $S_{n+1}$ all entries of these commutators.

The union $H$ of the $S_n$ is a countable subgroup and
$H\cap[G,G]=[H,H]$ by construction. Thus the map on abelianisations
is injective. Every finite subset of $H$ is contained in some $S_n$
and fails to generate even all of $S_{n+1}$, a contradiction.
$\blacksquare$
