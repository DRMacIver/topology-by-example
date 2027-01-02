---
name: 'Testing countable families of neighbourhood bases on $\aleph_1$ points'
kind: general
status: lean
lean: TopologyByExample.QuasiMartin.reflect_bases
concerns:
  properties: [first-countable, second-countable]
---
## Statement

Let $S$ be a subset of a [first-countable](../properties/first-countable.md)
space $X$. Suppose that on each subset of $S$ of size at most $\aleph_1$
there is a countable family of subsets of $X$ supplying a neighbourhood
base in $X$ at every point of that subset. Then one countable family
does this on all of $S$.

## Proof

Fix a countable open neighbourhood base $\mathcal B_x$ at each $x$.
If the conclusion fails, recursively choose $x_\alpha\in S$ and an open
neighbourhood $U_\alpha$ of $x_\alpha$ for $\alpha<\omega_1$ such that
no member of any earlier $\mathcal B_{x_\beta}$ contains $x_\alpha$
and lies in $U_\alpha$. Only countably many sets are in use at
each stage.

By hypothesis there is a countable family $\mathcal T$ supplying
ambient neighbourhood bases at all the $x_\alpha$. Take
$V_\alpha,W_\alpha\in\mathcal T$ and $B_\alpha\in\mathcal B_{x_\alpha}$
with
$$
x_\alpha\in\operatorname{int}V_\alpha,\qquad
V_\alpha\subseteq B_\alpha\subseteq W_\alpha\subseteq U_\alpha .
$$
Choose $W_\alpha$ first as a neighbourhood, then $B_\alpha$ inside
it and finally $V_\alpha$. Some pair $(V_\alpha,W_\alpha)$ repeats.
The earlier $B_\alpha$ then contradicts the choice at the later stage. $\blacksquare$
