---
name: Two successive chain attachments with a common generalisation of closed points
kind: general
concerns:
  properties: [artinian, finite, t0, has-closed-point, collectionwise-hausdorff,
    coherent, compact, countably-compact, lindelof, locally-countable, locally-finite,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers, fixed-point-property]
status: lean
lean: TopologyByExample.ForkArms.agreement
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space without closed points. Write $x\le y$
if $y\in\overline{\{x\}}$. Mark finitely many pairwise incomparable
points $a_i$ forming an invariant set under all homeomorphisms.
For $m=0$ or $1$, make two successive
[chain attachments](artinian-chain-attachments.md) at each mark,
with the following comparisons and their consequences:
\[
 q_{i,0}<q_{i,1}<q_{i,2}<q_{i,3},\qquad q_{i,1}<a_i,
 \qquad
 r_{i,0}<r_{i,1}<r_{i,2},\qquad r_{i,m}<q_{i,2}.
\]
The closed points are precisely $q_{i,3}$ and $r_{i,2}$. For
each $i$ these two points have the common generalisation $r_{i,0}$.

The resulting space $E$ is Artinian and T₀, has cardinality $|X|$
and agrees with $X$ on the
[shared invariants of chain attachments](artinian-chain-attachment-invariants.md).
In particular the retraction to $X$ is a homotopy equivalence and
the homeomorphism groups are isomorphic.

## Proof

Let $A$ denote the first extension, obtained by adjoining the
$q$ chains. The closed points of $A$ are the tips $q_{i,3}$,
and the second attachment adds precisely the closed tips $r_{i,2}$.
Indeed, each tip is maximal and every other point specialises to a
distinct point.

In both $A$ and $E$, the points of $X$ are exactly the points
having no closed specialisation. Every new point specialises to
the end of its chain, whereas $X$ is a closed subspace with no
closed points. Hence every homeomorphism preserves $X$.

Within $E$, a point belongs to $A$ precisely when it has a
common generalisation with some point of $X$. Every point of the
$i$th $q$ chain shares $q_{i,0}$ with $a_i$. Each generalisation
of a point of the $i$th $r$ chain belongs to the same $r$ chain.
None lies below any point of $X$, since any such comparison
would require $q_{i,2}$ to lie below a point of $X$.

It follows that every homeomorphism of $E$ preserves $A$. The
[chain action](chain-attachment-actions.md) on $A$ permutes the
$q$ chains according to the permutation of the $a_i$, preserving
the position in each chain. Thus the second marks $q_{i,2}$ also
form an invariant antichain. The shared invariants apply in
succession, with each new point having the stabiliser of its
original mark.
