---
name: Testing $\alpha$ implications on connected pseudocompact spaces
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, connected, pseudocompact, tychonoff-space]
status: lean
lean: TopologyByExample.Alpha.connected_pseudocompact_test_iff
---
## Statement

For $P,Q$ among [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), the implication $P\Rightarrow Q$
holds in all spaces if and only if it holds in all
[connected](../properties/connected.md)
[pseudocompact](../properties/pseudocompact.md)
[Tychonoff spaces](../properties/tychonoff-space.md).

## Proof

The forward implication is immediate. If $P\Rightarrow Q$ fails
somewhere, the [countable test](alpha-countable-frechet-test.md)
gives a countable Hausdorff counterexample with at most one
nonisolated point. In that construction the convergent sets at the
witness point are unchanged, including any disjointness required for
$\alpha_{1.5}$.

The countable example is normal. Of two disjoint closed sets, at
least one misses the witness point, so it is open as well. This set
and its complement separate the two. The example is therefore
[completely regular](normal-r0-implies-completely-regular.md)
and has [weight at most $\mathfrak c$](countable-implies-weight-at-most-c.md).
Its [connected pseudocompact extension](alpha-connected-pseudocompact-extension.md)
is Tychonoff and still has $P$ and fails $Q$. $\blacksquare$
