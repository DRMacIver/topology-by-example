---
name: Exterior limits of a copy of $\beta\mathbb N$ in a pseudoradial space
kind: general
concerns:
  properties: [pseudoradial, contains-beta-nat]
status: lean
lean: TopologyByExample.RadialMore.Pseudo.discrete_exterior
---
## Statement

Let $Y$ be a [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
in a [pseudoradial](../properties/pseudoradial.md) space $X$.
Then $\overline Y\setminus Y$ contains a discrete subspace of cardinality
$\mathfrak c$.

## Proof

Identify $Y$ with the space of ultrafilters on $\mathbb N$.
Code finite binary strings by distinct natural numbers. For each infinite
binary sequence $b$, let $A_b$ consist of the codes of its initial segments.
Distinct branches have only finitely many codes in common.

The ultrafilters containing $A_b$ form a clopen subset of $Y$.
Choose an open set $U_b$ in $X$ with this trace. The sequence of
principal ultrafilters given by the successive codes along $b$ has
a cluster point in this clopen set by
[compactness](../spaces/stone-cech-naturals/compact.md).
By [pseudoradiality](pseudoradial-cluster-subsequence.md) some
subsequence converges to a point $x_b\in U_b$.

This limit lies in $\overline Y$. It lies outside $Y$, since a limit
in $Y$ would give convergence in the subspace, yet the codes in the
even positions of the subsequence define a clopen set separating the
even terms from the odd ones.

If $x_b\in U_a$, then eventually the selected codes on branch $b$
belong to $A_a$, so $a=b$. Hence the points $x_b$ are distinct and
the sets $U_b$ isolate them from one another. $\blacksquare$
