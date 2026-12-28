---
name: Local paths in Volterra spaces with a countable topology
kind: implication
hypotheses: [countably-many-open-sets, volterra]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.VolterraSpace.locallyPathConnected
---
## Statement

Every [Volterra](../properties/volterra.md) space with
[countably many open sets](../properties/countably-many-open-sets.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

A countable topology gives [first countability](countable-opens-implies-second-countable.md)
and [finitely many irreducible components](finite-regular-open-algebra.md).
We use the [criterion for paths along specializations](specialization-paths-finite-components.md).
Fix a nonempty hyperconnected open subspace $W$, which is
[Volterra](open-subspace-volterra.md) and still has a countable topology.

Write $G(y)=\{z\in W:y\in\overline{\{z\}}\}$. Call $y$ good if
$G(y)$ is dense in $W$. We claim every dense subset $D$ of $W$
contains a good point. Otherwise all $G(y)$ for $y\in D$ are
nowhere dense, since every nonempty open set in $W$ is dense.

Enumerate the pairs $(V,b)$ of a nonempty open subset of $W$ and a
colour $b\in\{0,1\}$. At each step pick $y\in D\cap V$ outside
the closures of the finitely many earlier sets $G(y')$. This is
possible by their nowhere denseness. The open complement of these
closures contains $G(y)$ as well. Thus the chosen sets are pairwise
disjoint.

The union of the sets chosen for each colour is dense. Both unions
are $G_\delta$ sets. Indeed, any union of sets $G(y)$ is stable
under generalization, so its complement is a union of singleton
closures, of which there are only countably many. This gives two
disjoint dense $G_\delta$ sets, a contradiction.

Take $P$ to be the good points. Every nonempty open set in $W$
contains one, so $\overline P=\overline W$. If $y\in P$, then
the intersection of $G(y)$ with any nonempty open set in $W$ is
also dense and therefore contains a good point. Hence $G(y)\cap P$
is dense in $P$, proving the criterion. $\blacksquare$
