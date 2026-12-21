---
name: Compact neighbourhoods and finitely generated homology in para-Lindelöf spaces
kind: implication
hypotheses: [weakly-locally-compact, para-lindelof, finitely-generated-homology]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ParaLindelofComponents.of_fg
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ with
[finitely generated total homology](../properties/finitely-generated-homology.md)
is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

The group $H_0(X; \mathbb Z)$ is free abelian on the path components of
$X$. Since it is finitely generated, there are only finitely many such
components. We show that even countably many suffice.

Take a locally countable open refinement $\mathcal V$ of the cover by
interiors of compact neighbourhoods. Each $V \in \mathcal V$ lies in
a compact set $K_V$. Finitely many neighbourhoods, each meeting only
countably many members of $\mathcal V$, cover $K_V$. Thus $V$ meets
only countably many members of $\mathcal V$.

For each path component $C$, start with one member meeting $C$ and
take all members reachable from it by a finite chain of intersecting
members. At each step we add only countably many sets. Their union is
open and its complement is the union of the remaining members, hence
also open. Since $C$ is connected, the union contains $C$.

Together the chosen subfamilies give a countable cover of $X$.
Replacing each selected $V$ by $K_V$ gives the required compact cover.
$\blacksquare$
