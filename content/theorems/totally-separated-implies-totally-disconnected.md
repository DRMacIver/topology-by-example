---
name: Totally separated spaces are totally disconnected
kind: implication
hypotheses: [totally-separated]
conclusion: totally-disconnected
cross_ids:
  pi-base: [T000046]
status: lean
lean: instance
---
## Statement

Every [totally separated](../properties/totally-separated.md) space is
[totally disconnected](../properties/totally-disconnected.md).

## Proof

Let $X$ be totally separated, and let $A \subseteq X$ contain two distinct points
$x$ and $y$. Some set $U$ that is both open and closed contains $x$ but not $y$
(an equivalent form of [total separatedness](../properties/totally-separated.md)).
By the theorem that
[a preconnected set meeting a clopen set lies in it](preconnected-subset-clopen.md),
if $A$ were connected it would lie in $U$, which it does not, since $y \notin U$.
So every connected subset of $X$ has at most one point. $\blacksquare$
