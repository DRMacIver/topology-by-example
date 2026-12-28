---
name: Countable metacompactness of the α-topology and nowhere dense subspaces
kind: general
concerns:
  operators: [nowhere-dense-refinement]
  properties: [countably-metacompact, almost-p-space, baire, delta-set-space]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.delta_of_nowhereDense
---
## Statement

Let $X$ be a [Baire](../properties/baire.md)
[almost P-space](../properties/almost-p-space.md).
If the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [countably metacompact](../properties/countably-metacompact.md),
then each nowhere dense subspace of $X$ is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

Let $S$ be nowhere dense in $X$. Suppose $(F_n)$ is a decreasing
sequence of subsets of $S$ with empty intersection. Each $F_n$ is
closed in $X^\alpha$, so these sets admit
[open supersets with empty intersection](countably-metacompact-decreasing-closed-sets.md)
in $X^\alpha$. Write each such superset as a
[difference](nowhere-dense-refinement-difference.md) $U_n\setminus E_n$
with $U_n$ open in $X$ and $E_n$ nowhere dense in $X$.

If $\bigcap_n U_n$ were nonempty, it would contain a nonempty open
subset of $X$ by the almost P property. This subset cannot be covered
by the sets $E_n$, since $X$ is Baire. Thus $\bigcap_n U_n$ is empty,
and the traces $U_n\cap S$ give the required open supersets in $S$.
$\blacksquare$
