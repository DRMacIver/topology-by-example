---
name: On zero-dimensional domains countable fan tightness detects the ω-Menger property
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~arg2.t1, ~result.countable-fan-tightness, arg1.omega-menger, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.fanTightness_domain_of_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and $Y$
a [$T_1$ space](../properties/t1.md) with at least two points.
If $C_p(X,Y)$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [ω-Menger](../properties/omega-menger.md).

## Proof

Take distinct points $a,b\in Y$. As in the
[path argument](pointwise-function-space-countable-fan-tightness-domain.md),
for each $\omega$-cover $\mathcal U_n$ consider the functions equal
to $b$ off some member. Again the constant $a$ lies in their closure.
Each finite set $F$ lies in a member $U$ of $\mathcal U_n$, and
finitely many clopen subsets of $U$ cover $F$. Give their union
value $a$ and its complement value $b$.

The same selection now works. Choose finitely many members of each
family of functions, retaining the constant $a$ in the closure of
their union. Pick a witnessing open set for each selected function.
The test of avoiding $b$ on a finite set shows it lies in some
chosen open set. $\blacksquare$
