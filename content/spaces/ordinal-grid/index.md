---
name: Ordinal grid with almost disjoint closed blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalGrid.Space
  module: TopologyByExample.Spaces.OrdinalGridNetwork
forms:
  subject: the ordinal grid
---
## Definition

Put $L=2^{\mathbb N}$ and $G=\mathbb N\times L$. Take the disjoint
union of $G$, the countable ordinals $\omega_1$ and a point $\infty$.
Write $R_n=\{n\}\times L$ and $C_y=\mathbb N\times\{y\}$.
Fix an injection $j:\omega_1\to L$.

Choose two maximal [almost disjoint families](../../glossary/almost-disjoint-family-and-tower.md),
with maximality understood within the respective classes below.

* $\mathcal A$ consists of countably infinite subsets of $\omega_1$
  compact in the order topology and closed in the topology induced by $j$.
* $\mathcal B$ consists of countably infinite subsets of $G$ meeting
  every row and column in a finite set.

Both choices exist by Zorn's lemma, since the union of a chain of
such families is again almost disjoint. Each family has cardinality
at most $\mathfrak c$, since each ground set has size at most
$\mathfrak c$ and $\mathfrak c^{\aleph_0}=\mathfrak c$. We may
also include any collection of finite subsets of the respective
ground set in either family. These meet every set in finitely many
points and leave the cardinal bound unchanged.

Attach each member of the two families to a different column.
Also attach each singleton ordinal to a fresh column, and attach
$\{0\}$ to countably many further columns. Each column receives at
most one attachment. Write $V_y$ for $C_y$ together with its attachment,
if any. Use the singletons, the $R_n$ and the $V_y$ as a closed subbasis.

## Description

The countable ordinals in their usual order topology and their
labelling by a subspace of Cantor space play separate roles. The
former give a [compact Hausdorff test](k2-space.md) at $\infty$.
The latter give a [countable network](countable-network.md).
This use of two topologies also occurs in Deklan Webster's
[construction on the countable ordinals](../ordinal-pair/index.md).

Each nonempty open set contains all but countably many ordinals,
so the space is both [Baire](baire.md) and
[hyperconnected](hyperconnected.md).

Attaching blocks to the columns makes every subspace
[compact](noetherian.md). No sequence of other points converges to
$\infty$, though it belongs to their [closure](sequential.md).
The extra columns through $0$ witness failure of
[$\alpha_4$](alpha-4.md).
