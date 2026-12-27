---
name: 'Building external bases from pairs of points'
kind: general
concerns:
  properties: [first-countable, t1]
status: lean
lean: TopologyByExample.TransversalFans.CountablePairs.stronglyMonolithic
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Definitions 4.3–4.5, pp. 8–9, and Theorem 4.14, p. 11'
    note: 'The finite-set assignment here gives the monotone operator by taking unions over finite subsets. The theorem there treats weakly uniform bases.'
---
## Statement

Suppose a [first countable](../properties/first-countable.md)
[$T_1$](../properties/t1.md) space $X$ has a basis $\mathcal B$
in which any two distinct points belong together to at most
countably many members. Then $X$ is *strongly monotonically
monolithic*.

More precisely, one can assign to each finite $F\subseteq X$
a countable family $\mathcal N(F)$ of open sets such that
for every $A\subseteq X$ the union
$$
 \bigcup_{F\subseteq A,\ F\text{ finite}}\mathcal N(F)
$$
is an external base for $\overline A$. This means that whenever
$x\in\overline A$ lies in an open set $U$, some member $V$
of the union satisfies $x\in V\subseteq U$.

## Proof

For each $x$ choose a countable open local base. For $F$
take the union of the local bases at its points and all members
of $\mathcal B$ containing at least two distinct points of $F$.
This family is countable by the pair hypothesis.

For $x\in A$ use the local base at $x$. For
$x\in\overline A\setminus A$ choose $V\in\mathcal B$
with $x\in V\subseteq U$. There is $a\in A\cap V$.
Since $V\setminus\{a\}$ is open and contains $x$, there is
another $b\in A\cap V$. Now $V\in\mathcal N(\{a,b\})$. $\blacksquare$
