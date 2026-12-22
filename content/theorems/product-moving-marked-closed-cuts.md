---
name: Creating closed cuts while preserving a motion on marked points
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, pseudonormal, normal, extremally-disconnected,
    dim-at-most-one, abelian-homeomorphism-group, torsion-homeomorphism-group,
    homeomorphism-fixed-point-property]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.capped_product
---
## Statement

Take a [product with moving marked points](product-moving-marked-points.md)
$X=F\times R$, with $F$ connected and $R$ having a closed point.
[Add a predecessor](chain-attachment-closed-predecessors.md) below
every closed point of $X$, marking each new point exactly when its
old neighbour is marked.

The extension has all the
[shared invariants of chain attachments](artinian-chain-attachment-invariants.md).
It has closed points and cut points and fails to be extremally
disconnected. Normality, pseudonormality, collectionwise Hausdorffness
and dimension at most one agree with those of $X$.

The marked subset still admits a motion preserving it and moving
every member. There is a marked cut point exactly when some closed
point is marked, and a marked isolated point exactly when some
isolated or closed point of $X$ is marked. The closed point tests and finiteness of the unmarked set are
unchanged. Each sufficient condition in the two pseudonormality
tests passes to the extension. A homeomorphism of infinite order preserving the marks
on $X$ gives one on the extension. If all mark-preserving
homeomorphisms of $X$ commute with one another and fix every
unmarked point, this remains true in the extension.

## Proof

The least point of $R$ specialises to the second member of the
initial chain, which is not closed since the chain has a third
member. Hence each isolated point of $X$ specialises to a different
nonclosed point. By the
[predecessor theorem](chain-attachment-closed-predecessors.md)
every homeomorphism preserves $X$. Every homeomorphism of $X$
extends uniquely by moving predecessors along with their closed
neighbours. This proves the action statements and gives the shared
invariants. Only finitely many points are added because the closed
points of an Artinian T₀ space form a finite antichain.

The old closed points are exactly the closed points of the extension.
The old isolated points stay isolated as none is closed. All new
points are isolated. The closure of any new point meets $X$ just at
its closed neighbour, which cannot be isolated by connectedness.
Thus this closure is not open. For normality use the retraction
sending each predecessor to its neighbour. Disjoint closed sets
have disjoint traces on $X$, and a separation of the traces pulls
back to a separation of the sets. The converse follows by restriction
to $X$, which is closed. The other separation and dimension
comparisons follow from the predecessor theorem.

The original product has no cut points. Deleting a closed point
separates its new predecessor, while any other deletion leaves a
connected old part to which all remaining predecessors are linked.
This gives the cut point test. A new common generisation of closed
points could only lie below its own neighbour, so the closed point
tests are unchanged. Each predecessor specialises to its projection,
so the test for an unmarked specialisation is preserved. The old
space is closed, so a countable marked closure witnessing failure
of pseudonormality remains such a witness. $\blacksquare$
