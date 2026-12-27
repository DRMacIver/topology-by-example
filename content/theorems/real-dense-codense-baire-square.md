---
name: Extending a dense codense set to a Baire space square
kind: general
concerns: {properties: [polish, nowhere-locally-compact, zero-dimensional]}
status: lean
lean: TopologyByExample.RealBernstein.exists_square
---
## Statement

Let $S$ and $\mathbb R\setminus S$ be dense in the line. Some
subspace of the line containing $S$ is homeomorphic to the square of
[Baire space](../spaces/baire-space/index.md).

## Proof

Take a countable dense set $D\subseteq\mathbb R\setminus S$.
Then $Y=\mathbb R\setminus D$ is Polish as a $G_\delta$ subspace
of the line. It is dense and codense, so it is
[nowhere locally compact](real-dense-codense-nowhere.md), hence
[zero-dimensional](embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional.md).
The [Alexandroff–Urysohn characterisation](alexandroff-urysohn-baire-characterisation.md)
gives $Y\cong\mathbb N^{\mathbb N}$. Splitting sequences into their even
and odd coordinates identifies this space with its square. $\blacksquare$
