---
name: 'Countable tightness for pointwise convergence into a metrizable space'
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.omega-lindelof, ~arg2.metrizable, result.countable-tightness]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.countablyTight_of_omega
---
## Statement

If $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md) and $Y$ is
[metrizable](../properties/metrizable.md), the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [countable tightness](../properties/countable-tightness.md).

## Proof

Fix a compatible metric $d$ on $Y$ and let $f \in \overline A$ for
$A \subseteq C_p(X,Y)$. For a positive integer $n$ consider the open sets
$$
U_g = \{x \in X : d(g(x),f(x)) < 1/n\}, \qquad g \in A.
$$
Each finite set lies in some $U_g$ because the corresponding finitely many
inequalities define a neighbourhood of $f$. If some $U_g = X$, keep this
one function. Otherwise take a countable $\omega$-subcover and keep one
function for each of its members.

Over all $n$ this gives a countable subset of $A$. Every basic neighbourhood
of $f$ constrains only finitely many values. Choose $n$ large enough that
the balls of radius $1/n$ at these values lie in the prescribed neighbourhoods.
A function kept for this $n$ approximates $f$ to this accuracy simultaneously
at all the specified points. $\blacksquare$
