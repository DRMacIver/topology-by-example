---
name: 'Ground relations covering countable sections in a ccc extension'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.ccc_countable_section_cover
---
## Statement

Let $M$ be a countable transitive model of ZFC, let $P$ be a
[forcing poset with the countable chain condition](../glossary/forcing.md)
in $M$, and let $G$ be $P$-generic over $M$. Fix $A,B\in M$.

Suppose $R$ is a subset of $A\times B$ definable with parameters
in $M[G]$, and each section
$R_t=\{x\in B:(t,x)\in R\}$ for $t\in A$ is countable there.
There is a subset $S$ of $A\times B$ definable with parameters
in $M$ such that each $S_t$ is countable in $M$ and
$R_t\subseteq S_t$ for all $t\in A$.

## Proof

We will enumerate the sections together in the extension and
then bound each entry by a countable set of possible values in
the ground model.

*Enumerate the sections.* In $M[G]$ use separation to form the
relation as a set, then choose enumerations of
$R_t\cup\{\varnothing\}$ for all $t\in A$.
The extra point allows empty sections. Together these give one map
$$
 f:A\times\omega\longrightarrow B\cup\{\varnothing\}.
$$

*Bound the possible values.* Recall that a forcing name is a
set of pairs of earlier names and conditions, built by recursion
on ordinals. Its value at $G$ consists of the values of the names
paired with members of $G$. The forcing theorem says that a
formula about these values holds in the extension exactly when
some member of $G$ forces it.

Choose a name $\dot f\in M$ evaluating to $f$. Thus some $p\in G$
forces that $\dot f$ is a map between the displayed ground sets.
In $M$, for each pair $(t,n)$ choose a maximal antichain
below $p$ of conditions deciding
$\dot f(t,n)$. Such decisions are dense below $p$ since the
value is forced to belong to a ground set. The countable chain
condition makes the set $C_{t,n}$ of values decided by this
antichain countable in $M$.

*The ground cover.* The generic filter meets each of these
antichains. Indeed, below $p$ the extensions of their members are
dense by maximality, and adjoining the conditions incompatible
with $p$ makes the set dense in $P$. Hence $f(t,n)\in C_{t,n}$.

Now put $S_t=B\cap\bigcup_{n<\omega}C_{t,n}$ in $M$. The whole
family was chosen in $M$, so the resulting relation is definable
there with that family as a parameter. Each section is countable
in $M$ and contains every member of $R_t$. $\blacksquare$
