---
name: 'Positive diagonals for almost-disjoint families'
kind: general
concerns:
  spaces: [mad-psi-space]
status: lean
lean: TopologyByExample.ParameterizedHL.diagonal_of_ad
---
## Statement

Let $\mathcal A$ be a family of subsets of $\mathbb N$ in which
distinct members have finite intersection. Put $S$ in $I$ if some
finite subfamily of $\mathcal A$ covers all but finitely many points of $S$.
Then $I$ is an ideal containing all finite sets and admitting positive
diagonals.

An *ideal* here is a family closed under taking subsets and finite unions.
A set outside it is *positive*. The ideal admits *positive diagonals*
if for every decreasing sequence $(R_n)$ of positive sets there is a
positive $D\subseteq R_0$ with $j\in R_{i+1}$ whenever $i<j$ are in $D$.

## Proof

The ideal conditions follow by taking subsets and combining finite covers.
Given $(R_n)$, put
$$
\mathcal E=\{M\in\mathcal A:M\cap R_n\text{ is infinite for every }n\}.
$$
We construct $D$ in increasing order, taking its first point in $R_0$
and after choosing $i$ taking the next point in $R_{i+1}$.
Monotonicity gives the diagonal condition.

*If $\mathcal E$ is finite*, avoid $\bigcup\mathcal E$ throughout.
Each $R_n$ has infinitely many remaining points by positivity.
For every $M\in\mathcal A\setminus\mathcal E$, some $R_n$ meets $M$
only finitely, and $D$ lies eventually in $R_n$. Thus $D$ meets
every member of $\mathcal A$ only finitely and is positive.

*If $\mathcal E$ is infinite*, choose countably many distinct members
and list them with each appearing infinitely often. Take each point of
$D$ in the next listed member, which is possible by the definition of
$\mathcal E$. Any finite subfamily of $\mathcal A$ omits some listed
member and meets it only finitely. It therefore misses infinitely many
points of $D$. $\blacksquare$
