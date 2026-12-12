---
name: The Scott topology on a countable power
kind: transfer
operator: countable-power
clauses:
  - [~result.scott, arg1.scott]
  - [~result.scott, arg1.ultraconnected]
  - [~arg1.scott, ~arg1.first-countable, ~arg1.c-space, ~arg1.ultraconnected, result.scott]
lean_proof: "⟨TopologyByExample.scott_of_countablePower, TopologyByExample.ultraconnected_of_scott_countablePower, TopologyByExample.scott_countablePower_of_firstCountable_cSpace⟩"
status: lean
lean: TopologyByExample.scott_countablePower_of_firstCountable_cSpace
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has the [Scott topology](../properties/scott.md), then $X$ has the
Scott topology and is [ultraconnected](../properties/ultraconnected.md).
The converse holds for [first-countable](../properties/first-countable.md)
[$C$-spaces](../properties/c-space.md).

## Proof

*Reflection.* Specialisation is coordinatewise. Least upper bounds in
the power are coordinatewise too. Indeed, if $s$ is a least upper bound
and $u$ bounds the $i$th projection from above, replacing $s_i$ by $u$
still gives an upper bound, so $s_i\le u$. The converse follows directly.

Suppose the power has the Scott topology. Projections and the constant
sequence map are monotone and preserve existing directed suprema.
Preimages under these maps thus preserve Scott openness as well as
ordinary openness. Pulling a subset of $X$ back along a projection and
then along the constant sequence map recovers the subset. Hence the two
notions of openness agree on $X$.

*Ultraconnectedness.* Otherwise some $a,b\in X$ have no common lower
bound. Let $g_n$ equal $a$ everywhere except at $n$, where it equals $b$.
The principal lower sets $\downarrow g_n$ are pairwise disjoint, since
a common point would yield a common lower bound in coordinate $n$.
Their union is Scott closed. Indeed any directed subset of the union
must lie in one of these lower sets, since two points with a common
upper bound in the union lie in the same one. Any existing supremum
remains there. Yet the constant sequence at $a$ lies outside the union
and is the limit of the $g_n$. This contradicts the Scott topology on
the power.

*Converse.* Assume $X$ is an ultraconnected first-countable $C$-space
with the Scott topology. Every product-open set is Scott open, since
the supremum of any directed set, when it exists, lies in its closure
by the [finite coordinate argument](countable-power-d-space.md).

Let $U$ be Scott open in the power and $x\in U$. For each $i$ take a
decreasing neighbourhood base $\uparrow a_{i,n}$ at $x_i$ indexed by
$n\in\mathbb N$. This is possible by successively refining a countable
base with principal upper neighbourhoods. In particular $a_{i,n}$
increases with $n$ and has supremum $x_i$, since any upper bound is
in every neighbourhood of $x_i$.

Suppose $U$ is not a neighbourhood of $x$. For each $n$ pick
$y^n\notin U$ with $a_{i,n}\le y^n_i$ whenever $i\le n$.
For each $i$ choose $b_i$ below $a_{i,0}$ and all $y^n_i$ with $n<i$.
Only finitely many points are involved, so ultraconnectedness suffices.
Define
$$
z^n_i=\begin{cases}
a_{i,n}& i\le n,\\
b_i& i>n.
\end{cases}
$$
These sequences increase to $x$ in the specialisation preorder.
Scott openness puts some $z^n$ in $U$, hence also $y^n$ since
$z^n\le y^n$. This contradiction proves that $U$ is open. $\blacksquare$
