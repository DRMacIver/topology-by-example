---
name: 'One extra time coordinate counts infinite intersections'
kind: general
concerns:
  properties: [alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Timing.static_sections
---
## Statement

Use the [static choice rule](alpha-timing-katetov.md) $S_P(x)$.
Suppose $P$ contains $\mathbb N$ and omits $\emptyset$.
Index offers by $\mathbb N\times\mathbb N$ via a fixed bijection
with $\mathbb N$. Accept a set $B$ of reply times when
$$
 \{i:\{j:(i,j)\in B\}\text{ is infinite}\}\in P.
$$
This choice principle at $x$ is equivalent to the conjunction of
[$\alpha_4$](../properties/alpha-4.md) at $x$ and the following condition.

For every array of rows $s_i$ converging to $x$, some $H\in P$
and one converging set $A$ satisfy $|A\cap s_i|=\infty$ for all
$i\in H$. No closure properties of $P$ are needed.

## Proof

*From replies to infinite intersections.* An accepted set of
replies is infinite, giving $\alpha_4$ by the
[hit ideal test](alpha-timing-katetov.md).
Repeat each row $s_i$ at all times $(i,j)$ and thin the resulting
array to pairwise disjoint infinite subrows. Offer those subrows.
The range of the reply sequence converges and has infinite
intersection with $s_i$ for every $i$ with infinitely many replies.

*From infinite intersections to replies.* By the same test,
it suffices to hit a prescribed disjoint array $s_{ij}$ on an
accepted set of times. For each $i$, use $\alpha_4$ to get an
infinite converging set $t_i$ with one point from each of infinitely
many different $s_{ij}$. Apply the second condition to the $t_i$.
For each $i\in H$ the resulting set meets infinitely many $s_{ij}$.
Restrict to these hits with $i\in H$. The set of infinite sections
is now exactly $H$, so the rule accepts. $\blacksquare$

## Ideal timing rules

Let $P=I^+$ for a proper ideal $I$ containing the finite sets.
The second condition alone now implies $\alpha_4$, since each
$H\in P$ is infinite and the witness can be restricted to the
union of the rows. Thus $S_{(I\otimes\mathrm{Fin})^+}$ is equivalent
to the second condition, where $I\otimes\mathrm{Fin}$ consists of
sets whose infinite sections are indexed by a member of $I$.
For $I=\mathrm{Fin}$ this gives [$\alpha_3$](../properties/alpha-3.md).
One more step gives the [cube rule](alpha-timing-cube.md).
$\blacksquare$
