---
name: A large closed discrete set obstructs finite covering dimension in separable spaces
kind: implication
hypotheses: [separable, closed-discrete-continuum]
conclusion: ~finite-dimensional
status: lean
lean: TopologyByExample.not_finiteDimensional_of_separable_closedDiscreteContinuum
---
## Statement

A [separable](../properties/separable.md) space containing a
[closed discrete set of size continuum](../properties/closed-discrete-continuum.md)
cannot be [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Let $Q$ be a countable dense set and $D$ a closed discrete set of size
at least $\mathfrak c$. Suppose the dimension is at most $n$, and put
$m=n+2$. We will construct an open cover with $m$ members such that
the members of every open shrinking that covers the space have nonempty intersection.

There are at most $\mathfrak c$ ordered covers of $Q$ by $m$ arbitrary
subsets. Assign to each such cover $T=(T_1,\ldots,T_m)$ a distinct
point $x_T$ of $D$. Since $Q$ is dense and the cover is finite, the
closures of the $T_i$ cover the whole space. Choose a label $i(T)$
with $x_T\in\overline{T_{i(T)}}$.

Let $U_i$ omit exactly the points $x_T$ whose label differs from $i$.
These sets are open because every subset of $D$ is closed. They cover
the space, and $x_T$ belongs only to $U_{i(T)}$.

Now suppose an open shrinking $V_i\subseteq U_i$ covers the space with
multiplicity at most $n+1$. Then $T_i=Q\setminus V_i$ cover $Q$.
Their assigned point $x_T$ must lie in $V_{i(T)}$, an open set
disjoint from $T_{i(T)}$. This contradicts the choice of the label.
$\blacksquare$
