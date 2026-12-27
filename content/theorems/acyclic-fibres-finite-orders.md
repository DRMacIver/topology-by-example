---
name: A homological fibre criterion for a finite order
kind: general
concerns: {properties: [acyclic, rationally-acyclic, finite]}
status: lean
lean: TopologyByExample.HomologyIso.of_principal
---
## Statement

Let $P$ be a finite partially ordered set with its upper-set topology.
For $p\in P$ put $P_{\ge p}=\{q:p\le q\}$. Let $f:X\to P$ be continuous.
If $f^{-1}(P_{\ge p})$ is [acyclic](../properties/acyclic.md) for every
$p$, then $f$ induces an isomorphism on singular homology in every
degree over every commutative ring.

## Proof

Fix the coefficient ring. Each $P_{\ge p}$ is contractible since it
has a least element. Over each such open set the restriction is a
homology equivalence. Indeed both spaces are nonempty and path
connected, so the map respects the degree-zero identifications with
the coefficient ring by augmentation. Positive homology vanishes by
[acyclicity with constant coefficients](acyclic-coefficients.md).

Prove the assertion over every open set $W\subseteq P$ by induction
on its cardinality. The empty case is immediate. Otherwise choose a
minimal $p\in W$. The sets $P_{\ge p}$ and $W\setminus\{p\}$ are open
in $P$ and cover $W$. The second and the intersection have smaller
cardinality. By induction, the restrictions over them induce
isomorphisms. Apply [gluing](homology-equivalence-gluing.md) to
these two open sets and their inverse images. Taking $W=P$ proves
the assertion. $\blacksquare$
