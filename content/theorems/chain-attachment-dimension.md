---
name: Controlling dimension when the marked point closures are ultraconnected
kind: general
concerns: {properties: [dim-at-most-one, ultraconnected]}
status: lean
lean: TopologyByExample.ChainAttachment.dimension_iff_of_marks
---
## Statement

In the [finite chain attachment](artinian-chain-attachments.md),
suppose the closures $K_i$ of the marks $a_i$ are pairwise disjoint
and [ultraconnected](../properties/ultraconnected.md).
Then for each integer $d\ge 1$ the extension $Y$ has covering
dimension at most $d$ if and only if $X$ does. In particular this
preserves [dimension at most one](../properties/dim-at-most-one.md).

## Proof

For the forward direction, pull any finite open cover of $X$ back
by the retraction $Y\to X$ and restrict a shrinking to $X$.

Conversely, restrict a finite open cover of $Y$ to $X$ and shrink it
there to multiplicity at most $d+1$. Each $K_i$ lies in one member
of the shrinking, since a finite family of nonempty closed subsets
of $K_i$ has nonempty intersection. Remove $K_i$ from all other
members. This can be done simultaneously because the $K_i$ are
finitely many disjoint closed sets.

Now extend the member containing $a_i$ by adjoining the chain through
$q_{i,m}$. Also add the entire chain to a member whose original open
set contains $q_{i,n}$. These additions give open sets and stay
inside the original cover members. Every new point belongs to at most
two members, as required.
