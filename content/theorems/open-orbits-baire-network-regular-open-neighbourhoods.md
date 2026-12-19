---
name: Countable families refining regular open neighbourhoods
kind: general
concerns:
  properties: [open-orbits, baire, sigma-locally-finite-network]
status: lean
lean: TopologyByExample.OrbitInteriors.regularOpen_family
---
## Statement

Let $X$ be a [Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
At each $x\in X$ there is a countable family of open neighbourhoods of $x$
such that every regular open neighbourhood of $x$ contains a member of the family.

## Proof

Write the network as $\bigcup_n\mathcal N_n$ with each $\mathcal N_n$ locally
finite. For fixed $n$, the boundaries of the sets $\overline N$ for
$N\in\mathcal N_n$ form a locally finite family of closed nowhere dense sets.
Indeed an open set meeting $\overline N$ meets $N$. The union of these
boundaries is closed and nowhere dense, since near any point it is a finite
union of such sets.

By the Baire property, the points avoiding these unions for all $n$ form a
dense set. Choose one such point $y$ in the open orbit of $x$. Only countably
many network members contain $y$, since each $\mathcal N_n$ contributes at
most finitely many. For each such member $N$ we have
$y\in\operatorname{int}\overline N$ by the choice of $y$.

Given a regular open neighbourhood $U$ of $y$, take a network member $N$
with $y\in N\subseteq U$. Then
$\operatorname{int}\overline N\subseteq\operatorname{int}\overline U=U$.
Thus the sets $\operatorname{int}\overline N$ for $N$ containing $y$ give
the required family at $y$. Pull it back by a homeomorphism taking $x$ to
$y$. $\blacksquare$
