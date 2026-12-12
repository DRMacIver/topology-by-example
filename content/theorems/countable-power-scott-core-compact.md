---
name: The Scott topology on powers of compact ultraconnected core-compact spaces
kind: transfer
operator: countable-power
clauses:
  - [~arg1.scott, ~arg1.core-compact, ~arg1.compact, ~arg1.ultraconnected, result.scott]
status: lean
lean: TopologyByExample.scott_countablePower_of_coreCompact
---
## Statement

If $X$ is [compact](../properties/compact.md),
[ultraconnected](../properties/ultraconnected.md) and
[core-compact](../properties/core-compact.md) with the
[Scott topology](../properties/scott.md), its
[countable power](../operators/countable-power.md) has the Scott topology.

## Proof

The empty case is immediate. Otherwise $X$ has a least point $b$
in its specialisation preorder, since the point closures have the
finite intersection property and $X$ is compact. Write $p_n(x)$ for
the sequence agreeing with $x$ on the first $n$ coordinates and equal
to $b$ elsewhere.

Every product-open set is Scott open by the
[coordinate argument](countable-power-scott.md). Let $U$ be Scott
open in the power order. Since the increasing sequence $p_n(x)$ has
supremum $x$ and $U$ is upper, $U=\bigcup_n p_n^{-1}(U)$.

We show by induction on $n$ that $p_n^{-1}(U)$ is open for every
Scott-open $U$. The map $p_0$ is constant. For the induction step
let $R(a,z)$ mean that replacing entry $n$ of $z$ by $a$ gives a
point of $U$. Both kinds of sections are Scott open, since fixing
one variable gives a monotone map preserving existing nonempty directed
suprema. Thus for any open $V\subseteq X$ the set
$$
B_V=\{z:V\ll\{a:R(a,z)\}\}
$$
is Scott open in the power order by the
[section argument](product-scott-core-compact.md). That argument
uses only the order of the second variable to prove Scott openness.

If $p_{n+1}(x)\in U$, choose an open neighbourhood $V$ of $x_n$
way below $\{a:R(a,p_n(x))\}$, using core-compactness.
By induction $p_n^{-1}(B_V)$ is open. Its intersection with
$\pi_n^{-1}(V)$ contains $x$ and lies inside $p_{n+1}^{-1}(U)$,
as required. $\blacksquare$
