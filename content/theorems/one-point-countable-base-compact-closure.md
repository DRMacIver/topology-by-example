---
name: 'A countable base at infinity when compact sets have compact closure'
kind: general
concerns:
  properties: [compact, hemicompact, first-countable, radial, countable-fan-tightness, countable-strong-fan-tightness, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.base_test
---
## Statement

Suppose every [compact](../properties/compact.md) subset of $X$ has
compact closure. The point at infinity in the
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ has a countable neighbourhood base if and only if $X$ is
[hemicompact](../properties/hemicompact.md).

In this case each of the following properties passes from $X$ to $X^*$.

* [First countability](../properties/first-countable.md) and
  [radiality](../properties/radial.md).
* [Countable fan tightness](../properties/countable-fan-tightness.md)
  and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).
* [$\alpha_1$](../properties/alpha-1.md),
  [$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
  [$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md).

## Proof

Complements in $X^*$ of closed compact subsets of $X$ are precisely
the open neighbourhoods of $\infty$. These closed compact sets are
cofinal among all compact subsets by the closure hypothesis. Thus a
countable open base at $\infty$ gives a countable cofinal family of
compact sets, and taking closures in any such family gives a countable
open base by complementation.

At ordinary points use the given property on the open subspace $X$,
restricting sets to $X$ first. Take a decreasing open base $V_n$ at
$\infty$. If $\infty\in\overline{A_n}$ for all $n$, choose
$a_n\in A_n\cap V_n$. Then $a_n\to\infty$, giving both fan properties,
and taking all $A_n$ equal gives radiality.

For countably infinite rows $S_n$ converging to $\infty$, the union
$\bigcup_n(S_n\cap V_n)$ contains all but finitely many points of each
row. It converges to $\infty$ because the part outside any $V_m$ lies
in the finite union of the finite sets $S_n\setminus V_m$ for $n<m$.
Thus the union meets all five selection requirements. $\blacksquare$
