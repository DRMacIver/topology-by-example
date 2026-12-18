---
name: The countable closed sum theorem for zero-dimensionality
kind: general
concerns: {properties: [zero-dimensional, second-countable, regular, t1]}
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union
---
## Statement

Let $X$ be [second-countable](../properties/second-countable.md),
[regular](../properties/regular.md) and [$T_1$](../properties/t1.md).
If $X$ is covered by countably many closed
[zero-dimensional](../properties/zero-dimensional.md) subspaces,
then $X$ is zero-dimensional.

## Proof

Enumerate the closed subspaces as $D_n$. We will separate any two
disjoint closed sets $A,B$ by a clopen set. Begin with
$A_0=A$ and $B_0=B$.

Given disjoint closed sets $A_n,B_n$, partition $D_n$ into clopen
pieces $L,R$ with $L$ missing $B_n$ and $R$ missing $A_n$.
Indeed, $D_n$ is Lindelöf, so the two relative complements admit a
[disjoint open shrinking](zero-dimensional-lindelof-implies-dim-at-most-one.md).
Then $A_n\cup L$ and $B_n\cup R$ are disjoint closed subsets of $X$.
Since a regular second-countable space is normal, we can enclose
them in disjoint closed neighbourhoods $A_{n+1},B_{n+1}$.

The unions of the interiors on each side are disjoint by monotonicity.
They cover $X$ since together they cover every $D_n$. Thus they are
complementary clopen sets separating $A$ from $B$. Apply this with
$A$ a singleton and $B$ the complement of a given open neighbourhood
to obtain a clopen base. $\blacksquare$
