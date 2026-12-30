---
name: Hereditary Rothberger selection from nowhere dense remainders
kind: general
concerns:
  properties: [rothberger, separable, baire, admits-topological-group-structure]
status: lean
lean: TopologyByExample.LuzinBoolean.selects_of_nowhereDense
---
## Statement

Let $S$ be a subset of a [separable](../properties/separable.md)
[Baire](../properties/baire.md)
[topological group](../properties/admits-topological-group-structure.md) $K$.
Suppose that for each nowhere dense set $M$ in $K$, every subset of
$S\cap M$ is [Rothberger](../properties/rothberger.md).
Then every subset of $S$ is Rothberger.

Here we can use covers by open sets of $K$. Restricting them to the
subspace or extending relative open sets to ambient open sets preserves
the selection problem. Each cover is required to be nonempty.

## Proof

Fix $A\subseteq S$ and a sequence $(\mathcal U_n)$ of covers of $A$
by open sets of $K$. Use additive notation for the group. Write
$B=K\setminus\overline A$ and
$$
D_n=B\cup\bigcup\mathcal U_{2n}.
$$
Each $D_n$ is open and dense because it contains $A$ and every point
outside $\overline A$.

Choose a dense sequence $(d_n)$ in $K$. Right translation by $d_n$ is a
homeomorphism, so the Baire property supplies a single $x$ with
$x+d_n\in D_n$ for all $n$. Left translation by $x$ makes $(x+d_n)$
dense. Choose $V_{2n}\in\mathcal U_{2n}$ with
$x+d_n\in B\cup V_{2n}$. Then $B\cup\bigcup_n V_{2n}$ is dense and
open.

Its complement $M$ is nowhere dense. All missed points of $A$ belong
to $A\cap M$, which the hypothesis allows us to cover using one member
of each odd cover. $\blacksquare$
