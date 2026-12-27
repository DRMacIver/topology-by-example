---
name: 'The density of a power'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.density_iff
concerns:
  properties: [t2, second-countable, density-at-most-c, separable]
---
## Statement

Let $X$ be a second-countable Hausdorff space with at least two
points. For every infinite set $I$ and infinite cardinal $\lambda$,
$$
d(X^I)\le\lambda\quad\Longleftrightarrow\quad |I|\le 2^\lambda.
$$

This is a case of the
[density theorem at an infinite cardinal](power-density-infinite-cardinal.md).

## Proof

*The necessary bound.* The coordinate projections are distinct continuous maps to $X$.
Their restrictions to a dense subset $D$ are still distinct by
Hausdorffness. Since $|X|\le 2^{\aleph_0}$, for $|D|\le\lambda$
this gives $|I|\le |X|^{|D|}\le 2^\lambda$.

*A dense set of the required size.* Label the coordinates by distinct binary functions
on $\lambda$, and choose a countable dense subset $E$ of $X$.
For each finite $F\subseteq\lambda$ and map $u:2^F\to E$,
form a point whose entry in each coordinate is $u$ applied to
the restriction of its label to $F$. There are at most $\lambda$
such points. Given finitely many coordinates, some finite $F$
distinguishes all their labels. We may then prescribe the entries
from $E$ independently, so the points meet every nonempty basic
open set. $\blacksquare$
