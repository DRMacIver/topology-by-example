---
name: Retaining a spread function in a small subspace
kind: general
concerns: {properties: [countably-compact, cardinality-c]}
status: lean
lean: TopologyByExample.SpreadClosure.small_spread
---
## Statement

Let $\ell:X\to P$ be a labelling of a nonempty space such that
every infinite set has an accumulation point of each label. Let
$\kappa$ be infinite with $\kappa^{\aleph_0}=\kappa$ and $|P|\le\kappa$.
Every set of at most $\kappa$ points of $X$ is contained in a set $Y$
of size at most $\kappa$ such that each infinite subset of $Y$ has an
accumulation point in $Y$ of every label.

## Proof

Choose one accumulation point of each label for each countably
infinite set. Starting with the prescribed set, at a successor step
adjoin all the choices for countably infinite subsets of the current
set. At limits take unions. Each successor adds at most
$\kappa^{\aleph_0}\cdot\kappa=\kappa$ points. Take the union at
$\omega_1$, still of size at most $\kappa$ since
$\aleph_1\le\mathfrak c\le\kappa$. Any infinite subset of the union
contains a countably infinite subset, which occurs in one earlier
stage by regularity of $\omega_1$. Its witnesses were added in the
next stage. $\blacksquare$
