---
name: 'A dense subset of a metrizable Baire space without isolated points contains increasing countable closed sets, each in the closure of the next difference'
kind: general
concerns:
  properties: [baire, metrizable, has-isolated-point]
status: lean
lean: TopologyByExample.BoundaryGerms.strata
---
## Statement

Let $A$ be dense in a nonempty [metrizable](../properties/metrizable.md)
[Baire](../properties/baire.md) space $Z$ without
[isolated points](../properties/has-isolated-point.md).
There are increasing nonempty countable closed sets $C_n$ of
$Z$, all contained in $A$, such that
$$
C_n\subseteq \overline{C_{n+1}\setminus C_n}
\quad\text{for every }n\geq 0.
$$

## Proof

Fix a compatible metric and take a singleton in $A$ for $C_0$.
Suppose $S=C_n$ has been constructed. The complement of $S$
is a countable intersection of dense open sets, hence dense.
It is also open, so $A\setminus S$ is dense.

Fix an injection $e:S\times\mathbb N\to\mathbb N$ and positive
radii $r_i$ tending to zero. For each pair $(x,k)$ choose
$y(x,k)\in A\setminus S$ at distance less than $r_{e(x,k)}$
from $x$. For fixed $x$ these points converge to $x$.
Let $T$ be the set of all the chosen points.

To show that $S\cup T$ is closed, take $z$ outside this union
and a ball $B(z,\varepsilon)$ missing $S$. A point $y(x,k)$
in $B(z,\varepsilon/2)$ requires $r_{e(x,k)}>\varepsilon/2$.
Only finitely many pairs have this property, so a smaller
ball misses $T$ as well. Thus $C_{n+1}=S\cup T$ has all
the required properties. $\blacksquare$
