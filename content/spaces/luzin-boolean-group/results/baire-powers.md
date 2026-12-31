---
name: Baireness of the finite powers
status: lean
lean: TopologyByExample.LuzinBoolean.baire_powers
order: 9
---
## Statement

For every $n\in\mathbb N$, the power $G^n$ is
[Baire](../../../properties/baire.md).

## Proof

We prove by induction that $G^n$ meets each residual set of $K^n$
densely. This holds for $n=0$. In $K^n\times K$ let $(D_i)$ be a
countable family of dense open sets and $U\times V$ a nonempty open box.
For each $D_i$ use condition 4 in the [definition](../index.md), obtaining
a bound $b_i$ and a meagre exception $E_i\subseteq K^n$.

By induction choose $y\in U\cap G^n$ outside all $E_i$. The finite
tuple $y$ uses finitely many rows. Since rows
[meet every open set arbitrarily late](dense-luzin.md), we can choose
$r_\alpha\in V$ beyond those rows and every $b_i$.
Then $(y,r_\alpha)$ belongs to all $D_i$, which completes the induction.

A meagre set in a subspace is meagre in the ambient space. Indeed,
if the ambient closure of a relatively nowhere dense set contained
a nonempty open set, that open set would meet the original set and
its trace would contradict relative nowhere denseness.
Consequently no meagre set in $G^n$ can contain a nonempty relatively
open set, by the density just proved for its ambient complement.
$\blacksquare$
