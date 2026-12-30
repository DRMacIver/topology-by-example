---
name: Disjoint dense sets from a small basis and large open sets
kind: general
concerns: {properties: [omega-resolvable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_large_opens
references:
  - {source: ceder-1964-maximally-resolvable, locator: "pp. 87–93", note: "maximal resolvability when the weight is at most the least size of a nonempty open set"}
---
## Statement

Suppose a space $X$ has a basis $\mathcal B$ such that every nonempty
open set has cardinality at least $\max(\aleph_0,|\mathcal B|)$.
Then $X$ is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Let $\mathcal C$ consist of the nonempty members of $\mathcal B$.
Choose distinct points $x_{n,U}\in U$ for all
$(n,U)\in\mathbb N\times\mathcal C$. Indeed, well-order this set of
pairs in order type the initial ordinal of its cardinality. At each
step fewer points have been chosen than the cardinality of the
prescribed open set, so there is an unused point in it.

For each $n$ the set $\{x_{n,U}:U\in\mathcal C\}$ meets every
nonempty basic open set, and these sets are pairwise disjoint.
$\blacksquare$
