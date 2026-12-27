---
name: 'A small base inside a prescribed base'
kind: general
concerns:
  properties: [weight-at-most-c]
status: lean
lean: TopologyByExample.MooreTraces.small_subfamily
---
## Statement

Suppose $X$ has a base of size at most an infinite cardinal
$\kappa$. Then every base of $X$ contains a subfamily of size
at most $\kappa$ that is itself a base.

## Proof

Let $\mathcal B$ be a base of size at most $\kappa$
and $\mathcal D$ the prescribed base.
For each $V,U\in\mathcal B$ for which it is possible,
choose $D\in\mathcal D$ with $V\subseteq D\subseteq U$.
There are at most $\kappa^2=\kappa$ choices.
At a point $x$ in an open set $W$, successively take
$U\in\mathcal B$, $D\in\mathcal D$, $V\in\mathcal B$
with $x\in V\subseteq D\subseteq U\subseteq W$.
The chosen member for $(V,U)$ works. $\blacksquare$
