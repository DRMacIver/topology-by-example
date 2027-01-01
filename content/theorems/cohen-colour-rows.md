---
name: 'Simultaneous intersections with small families at an $\alpha_{1.5}$ point'
kind: general
status: lean
lean: TopologyByExample.Alpha.Cohen.simultaneous
concerns:
  properties: [alpha-1-5]
---
## Statement

Give $\mathbb N$ any topology and let $x$ satisfy
[$\alpha_{1.5}$](../properties/alpha-1-5.md) locally. Suppose
$(S_n)$ is a sequence of infinite sets converging to $x$, with
overlaps allowed. Let $\mathcal F$ consist of fewer than
$\operatorname{cov}(\mathcal M)$ subsets of $\mathbb N$, where
$\operatorname{cov}(\mathcal M)$ is the
[covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md).

There is a set $A$ converging to $x$ which meets every infinite
member of $\mathcal F$ contained in any single row in an infinite set.

## Proof

Colour the points by natural numbers so that every colour occurs
infinitely often on $S_0$ and on every infinite $D\in\mathcal F$.
For a fixed infinite set, colour $i$ and threshold $k$, the colourings
omitting $i$ on that set above $k$ form a closed nowhere dense set
in Baire space. Indeed any finite prescription can be extended to
put $i$ at a fresh point above $k$. Thus each infinite set imposes
just a meagre exceptional set of colourings. Fewer than
$\operatorname{cov}(\mathcal M)$ such exceptions cannot cover Baire
space.

Let $T_i$ consist of the points of colour $i$ in
$\bigcup_{n\le i}S_n$. These sets are disjoint and infinite.
Each converges by finite unions. Apply $\alpha_{1.5}$ to obtain
$A$ converging to $x$ and almost containing infinitely many $T_i$.
For infinite $D\in\mathcal F$ with $D\subseteq S_n$, take a
successful $i\ge n$. Then $D\cap T_i$ is infinite and $A$ contains
all but finitely many of its points. $\blacksquare$
