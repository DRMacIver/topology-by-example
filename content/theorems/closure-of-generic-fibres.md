---
name: 'Closing a relation one fibre at a time'
kind: general
concerns: {properties: [second-countable, baire]}
status: lean
lean: TopologyByExample.eventually_closure_fibre_eq
---
## Statement

Let $R\subseteq X\times Y$, where $Y$ is second countable.
Write $R_x=\{y:(x,y)\in R\}$. Suppose that
$H(V)=\{x:R_x\cap V\ne\varnothing\}$ is open whenever $V$ is open in $Y$.
Then for a residual set of $x\in X$ we have
$$
\overline{R_x}=(\overline R)_x.
$$
Here residual means containing a countable intersection of dense open sets.

## Proof

Take a countable base $\mathcal B$ in $Y$. Each $H(V)$ for
$V\in\mathcal B$ is open, so its boundary is closed with empty interior.
Discard the union of these boundaries.

For any remaining $x$, suppose $(x,y)\in\overline R$ and choose a basic
neighbourhood $V$ of $y$. Every neighbourhood of $x$ meets $H(V)$, so
$x\in H(V)$ by the choice of $x$. Thus $R_x$ meets every basic neighbourhood
of $y$. The opposite inclusion holds for every $x$, by continuity of
$y\mapsto(x,y)$. $\blacksquare$
