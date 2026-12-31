---
name: 'A sequential one-point compactification with $\alpha_4$ forces local compactness under regularity and pointwise countable type'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.sequential, ~arg1.regular, ~result.alpha-4, ~arg1.pointwise-countable-type, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.local_of_four_regular
lean_proof: "fun s r a ↦ @TopologyByExample.Alpha.local_of_four_regular X t s r a"
---
## Statement

Suppose $X$ is [regular](../properties/regular.md) and of
[pointwise countable type](../properties/pointwise-countable-type.md).
If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [sequential](../properties/sequential.md) and has
[$\alpha_4$](../properties/alpha-4.md), then $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Take a compact set $K$ with countable outer base through the given
point. We use the [compact neighbourhood argument](one-point-alpha-4-compact-neighbourhood-test.md)
with closed neighbourhoods of $K$. These form a base since a compact
set and a disjoint closed set in a regular space have disjoint open
neighbourhoods, by a finite subcover.

Choose decreasing closed neighbourhoods $F_n$ forming a base.
If none is compact, each $F_n$ fails to be closed in $X^*$. Since
$X^*$ is sequential and the only possible new limit is $\infty$,
there is a sequence in each $F_n$ tending to $\infty$.
By [diagonal selection](alpha-4-subsequence-diagonal.md) choose
strictly increasing $n_i$ and points $x_i\in F_{n_i}$ with
$x_i\to\infty$. Then $K\cup\{x_i:i\in\mathbb N\}$ is compact, since
finitely many members of any open cover covering $K$ already cover
some $F_n$. Its closure in $X$ is
[compact](one-point-alpha-4-pointwise-countable-type-local.md)
because regular spaces are $R_1$. This contradicts convergence to
$\infty$. $\blacksquare$
