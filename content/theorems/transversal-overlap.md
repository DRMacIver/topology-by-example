---
name: 'Overlapping rows and the passage from $\alpha_2$ to $\alpha_1$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, alpha-2]
status: lean
lean: TopologyByExample.Alpha.space_one_iff_two_unrestrictedFull
---
## Statement

A set *converges* to $x$ if each neighbourhood of $x$ contains all
but finitely many points of the set. Consider a sequence of countably
infinite sets $S_n$ converging to $x$. Call these sets *rows*. They
may overlap, and the same set may occur many times. A *thinning*
chooses an infinite subset $T_n\subseteq S_n$ for each $n\in\mathbb N$.

The *unrestricted full dichotomy* at $x$ is the following assertion
for every such sequence of rows. Suppose that for every thinning
there is a set converging to $x$ that meets every $T_n$. Then there
is a set $A$ converging to $x$ such that
$$
 \{n\in\mathbb N:S_n\setminus A\text{ is finite}\}
 \quad\text{is infinite}.
$$
A space satisfies the unrestricted full dichotomy if it holds at
every point.

A space has [$\alpha_1$](../properties/alpha-1.md) if and only if
it has [$\alpha_2$](../properties/alpha-2.md) and satisfies the
unrestricted full dichotomy.

## Proof

*From $\alpha_2$ and the dichotomy to $\alpha_1$.* Take rows $S_n$
at $x$. To use a conclusion about infinitely many indices to cover
every row, form the increasing sequence
$$
 R_n=S_0\cup\cdots\cup S_n.
$$
Each $R_n$ is countably infinite and converges to $x$, since it is
a finite union of sets converging to $x$.

For any thinning of the $R_n$, the thinned sets still converge to
$x$. By $\alpha_2$ some set converging to $x$ meets every thinned
set in infinitely many points. The unrestricted full dichotomy
therefore gives a set $A$ converging to $x$ such that
$R_n\setminus A$ is finite for infinitely many $n$. For each $i$
choose such an $n\ge i$. Then $S_i\setminus A$ is finite.
Intersecting $A$ with $\bigcup_i S_i$ gives the required countably
infinite witness.

*From $\alpha_1$ to both conditions.* Given any rows at $x$,
$\alpha_1$ gives a set converging to $x$ that contains all but
finitely many points of every row. This set meets each row in
infinitely many points and gives the conclusion of the dichotomy
for every index. $\blacksquare$

For disjoint rows the test is precisely the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md).
Indeed, choosing a point of each $T_n$ in a converging set meeting
them all gives a full transversal that still converges. Conversely
a converging full transversal is itself such a set.
