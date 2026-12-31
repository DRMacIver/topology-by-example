---
name: 'Fréchet–Urysohn and $\alpha_4$ tests at infinity from closed countably compact subsets'
kind: general
concerns:
  properties: [countably-paracompact, normal, r0, countably-compact, compact, frechet-urysohn, pointwise-countable-type, alpha-4, weakly-locally-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.onePoint_cover_test
---
## Statement

Let $X$ be either [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Suppose every closed [countably compact](../properties/countably-compact.md)
subset of $X$ is [compact](../properties/compact.md). Write $X^*$ for the
[one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
  so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The hypotheses ensure [Fréchet selection at infinity](one-point-closed-countably-compact-escape.md).
The first assertion follows since $X$ is open in $X^*$.

For the second assertion we check that compact subsets of $X$
have compact closure. In the countably paracompact case such
closures are [countably compact](countably-paracompact-compact-closure-countably-compact.md),
so the hypothesis applies. A normal $R_0$ space is
[completely regular](normal-r0-implies-completely-regular.md)
and hence $R_1$. Each point in the closure of a compact set is then
indistinguishable from a point of the set, so the closure is compact.

Now each point lies in a compact set with a countable outer base.
Apply the [compact neighbourhood test](one-point-alpha-4-compact-neighbourhood-test.md)
to that set. $\blacksquare$
