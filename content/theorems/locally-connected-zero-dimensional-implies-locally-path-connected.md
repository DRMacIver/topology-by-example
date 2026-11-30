---
name: Locally connected, zero-dimensional spaces are locally path connected
kind: implication
hypotheses: [locally-connected, zero-dimensional]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[zero-dimensional](../properties/zero-dimensional.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be locally connected and zero-dimensional, let $x \in X$, and let $C$ be
the component of $x$ in $X$. We show that $C$ is open, that it lies in every
neighbourhood of $x$, and that it is path connected; then it is a path connected
neighbourhood of $x$ inside every neighbourhood of $x$.

*$C$ is open*, by an equivalent form of
[local connectedness](../properties/locally-connected.md): components of open
sets are open.

*$C$ lies in every open set $W$ containing one of its points $y$.* The component
of $y$ in $X$ is also $C$, since $C$ is a connected set containing $y$ and the
component of $y$ is a connected set meeting $C$, so the union of the two is
connected and contains $x$. By zero-dimensionality there is a set $U$, both open
and closed, with $y \in U \subseteq W$. The connected set $C$ meets $U$ at $y$, so
$C \subseteq U \subseteq W$, by the theorem that
[a preconnected set meeting a clopen set lies in it](preconnected-subset-clopen.md).
In particular $C$ lies in the interior of every neighbourhood of $x$.

*$C$ is path connected.* Let $y, z \in C$, and let $\gamma : [0, 1] \to X$ send
$0$ to $y$ and every $t > 0$ to $z$. It is continuous: an open set $W$ that
contains $y$ contains $C$, so it contains $z$ as well, and the preimage of an open
set is therefore $\emptyset$, $(0, 1]$ or $[0, 1]$, all open. Its values lie in
$C$, so it is a path in $C$ from $y$ to $z$. $\blacksquare$
