---
name: Labellings for which infinite sets accumulate at every label restrict to small subspaces
kind: general
concerns: {properties: [countably-compact]}
status: lean
lean: TopologyByExample.SpreadClosure.small_spread
---
## Statement

Let $X$ be a nonempty space and $\ell:X\to P$ a function such that every
infinite subset of $X$ has, for each $p\in P$, an accumulation point $x$
with $\ell(x)=p$. Let $\kappa$ be an infinite cardinal with
$\kappa^{\aleph_0}=\kappa$ and $|P|\le\kappa$. Every set of at most
$\kappa$ points of $X$ is contained in a set $Y$ of size at most $\kappa$
such that every infinite subset of $Y$ has, for each $p\in P$, an
accumulation point $y\in Y$ with $\ell(y)=p$.

## Proof

Choose one accumulation point of each label for each countably
infinite set. Starting with the prescribed set, at a successor step
adjoin all the choices for countably infinite subsets of the current
set. At limits take unions. Each successor adds at most
$\kappa^{\aleph_0}\cdot\kappa=\kappa$ points. Take the union at
$\omega_1$, still of size at most $\kappa$ since
$\aleph_1\le\mathfrak c\le\kappa^{\aleph_0}=\kappa$. Any infinite subset of the union
contains a countably infinite subset, which occurs in one earlier
stage by regularity of $\omega_1$. Its witnesses were added in the
next stage. $\blacksquare$
