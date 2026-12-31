---
name: 'Countably supported ultrafilters without limits on normal $\Delta$-spaces'
kind: general
concerns:
  properties: [normal, delta-set-space]
status: lean
lean: TopologyByExample.DeltaSetSpace.open_cover_of_no_limit
---
## Statement

Let $p$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
on a [normal](../properties/normal.md)
[$\Delta$-space](../properties/delta-set-space.md). Suppose $p$
contains a countable set $C$ and converges to no point. There is a
countable open cover of the space with no member in $p$.

## Proof

Suppose every countable open cover has a member in $p$.
Consider the closed sets $F$ for which every open set containing
$F$ belongs to $p$. These form a proper filter base. Indeed, given
two such sets $F,G$ and an open $U$ containing $F\cap G$, separate
$F\setminus U$ and $G\setminus U$ by disjoint open sets. Adjoining
$U$ to each gives two members of $p$ with intersection $U$.
Extend the base to an ultrafilter $q$.

Every countable closed cover has a member in $q$, since otherwise
each of its members could be enlarged to an open set outside $p$.
Now take any countable cover $(A_n)$, and apply the $\Delta$
property to the complements of its increasing finite unions.
Taking complements again gives a closed cover $(F_n)$ with
$F_n\subseteq\bigcup_{i\le n} A_i$. Thus some $A_i$ belongs to $q$.
Equivalently, $q$ is countably complete. Indeed the complements of a
sequence of members of $q$ together with their intersection form
a countable cover.

For each $y$, choose an open neighbourhood $U_y$ outside $p$.
For each $c\in C$, the ultrafilter $q$ contains either
$\{y:c\in U_y\}$ or its complement. Intersect these countably many
chosen sets to obtain $E\in q$ on which $U_y\cap C$ is constant.
The open set $W=\bigcup_{y\in E} U_y$ has the same trace on $C$,
so it lies outside $p$. Thus its complement is closed and belongs
to $p$, hence belongs to $q$ by construction. This contradicts
$E\subseteq W$. $\blacksquare$
