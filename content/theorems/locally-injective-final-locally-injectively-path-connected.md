---
name: Local injective path connectedness for final topologies given by locally injective maps
kind: general
concerns: {properties: [t2, locally-injectively-path-connected, injectively-path-connected]}
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_final
---
## Statement

Let a [Hausdorff](../properties/t2.md) space $X$ have the final topology for a
family of locally injective continuous maps $f_j : Y_j \to X$ ($j \in J$) from
[locally injectively path connected](../properties/locally-injectively-path-connected.md) spaces $Y_j$.
Then $X$ is locally injectively path connected.

## Proof

Fix $x \in X$ and an open neighbourhood $U$ of $x$. Let $C \subseteq U$ consist
of $x$ together with all points joined to $x$ by an arc in $U$. Every point on
an arc in $U$ starting at $x$ is joined to $x$ by its initial segment, so the
entire arc lies in $C$. Because $U$ is Hausdorff,
[arcs in $U$ can be joined](joining-arcs-in-hausdorff-spaces.md), and the
resulting arc stays inside the union of the two arcs and therefore in $C$.
Hence any two distinct points of $C$ are joined by an arc in $C$, so $C$ is injectively path
connected.

Now fix $j \in J$ and $y \in f_j^{-1}(C)$, so $f_j(y) \in C \subseteq U$.
Because $f_j$ is continuous and locally injective and $Y_j$ is locally injectively
path connected, there is an injectively path connected open neighbourhood
$V \subseteq f_j^{-1}(U)$ of $y$ on which $f_j$ is injective. For every
$z \in V \setminus \{y\}$, an injective path in $V$ from $y$ to $z$ composes with $f_j$ to
give an injective path, hence an arc, in the Hausdorff space $U$ from $f_j(y)$ to $f_j(z)$; joining with an arc in $U$ from
$x$ to $f_j(y)$ (when $f_j(y) \ne x$) puts $f_j(z) \in C$. Thus
$V \subseteq f_j^{-1}(C)$, so $f_j^{-1}(C)$ is open in $Y_j$ for every
$j \in J$. By the definition of the final topology, $C$ is open in $X$, giving
an injectively path connected open neighbourhood of $x$ contained in $U$. $\blacksquare$
