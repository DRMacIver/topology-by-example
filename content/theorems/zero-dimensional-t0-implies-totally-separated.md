---
name: Zero-dimensional T₀ spaces are totally separated
kind: implication
hypotheses: [zero-dimensional, t0]
conclusion: totally-separated
cross_ids:
  pi-base: [T000073]
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: "p. 33"}
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md),
[T₀](../properties/t0.md) space is
[totally separated](../properties/totally-separated.md).

## Proof

Let $X$ be zero-dimensional and T₀, and let $x \ne y$. Some open set $W$ contains
one of the two points but not the other. If $x \in W$, zero-dimensionality gives
a set $U$, both open and closed, with $x \in U \subseteq W$, so $y \notin U$. If
$y \in W$, it gives such a set $U$ with $y \in U \subseteq W$, and then
$X \setminus U$ is open and closed, contains $x$ and not $y$. In either case an
open and closed set contains $x$ but not $y$, which is an equivalent form of
[total separatedness](../properties/totally-separated.md). $\blacksquare$
