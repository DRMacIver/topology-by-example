---
name: A product of two nonempty spaces has a σ-locally finite base iff both factors do
kind: transfer
operator: product
rule: iff-all
property: sigma-locally-finite-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.sigmaLocallyFiniteBase_prod
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_prod_iff
---
## Statement

The product of two spaces with [σ-locally finite bases](../properties/sigma-locally-finite-base.md)
has a σ-locally finite base. Conversely, if both spaces are nonempty and their
product has a σ-locally finite base, then each factor has one.

## Proof

*If $X$ and $Y$ have $\sigma$-locally finite bases.* Write their bases as
$\bigcup_{i \in \mathbb{N}} \mathcal{B}_i$ and
$\bigcup_{j \in \mathbb{N}} \mathcal{C}_j$, where each $\mathcal{B}_i$ is
locally finite in $X$ and each $\mathcal{C}_j$ is locally finite in $Y$. For
each pair $(i, j) \in \mathbb{N} \times \mathbb{N}$, let
$\mathcal{D}_{i,j} = \{B \times C : B \in \mathcal{B}_i,\ C \in \mathcal{C}_j\}$.
Then $\bigcup_{(i,j) \in \mathbb{N} \times \mathbb{N}} \mathcal{D}_{i,j}$ is a
base for $X \times Y$ written as a countable union of families. Each
$\mathcal{D}_{i,j}$ is locally finite in $X \times Y$: given $(x, y) \in X \times Y$,
choose neighbourhoods $U$ of $x$ meeting only finitely many sets in
$\mathcal{B}_i$ and $V$ of $y$ meeting only finitely many sets in
$\mathcal{C}_j$; then $U \times V$ meets $B \times C \in \mathcal{D}_{i,j}$ only
if $U$ meets $B$ and $V$ meets $C$, which leaves only finitely many rectangles.

*If $X$ and $Y$ are nonempty and $X \times Y$ has a $\sigma$-locally finite base.*
Restricting a $\sigma$-locally finite base to any subspace yields a
$\sigma$-locally finite base for the subspace (each restricted family remains
locally finite). Because $Y$ is nonempty, we may choose $y_0 \in Y$; then $X$ is
homeomorphic to the subspace $X \times \{y_0\}$ of $X \times Y$ and hence has a
$\sigma$-locally finite base. Exchanging the roles of $X$ and $Y$ (using
nonemptiness of $X$) gives the same for $Y$. $\blacksquare$

Nonemptiness is necessary for the converse: if $Y$ is empty, then $X \times Y$
is empty and has a $\sigma$-locally finite base regardless of $X$.
