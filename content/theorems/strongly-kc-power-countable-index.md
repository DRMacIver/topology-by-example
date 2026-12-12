---
name: A strongly KC power of a nontrivial space has countable index set
kind: general
concerns: {properties: [strongly-kc, countably-compact, countable]}
status: lean
lean: TopologyByExample.countable_index_of_stronglyKC_power
---
## Statement

If $X$ has at least two points and $X^I$ with the product topology is
[strongly KC](../properties/strongly-kc.md), then $I$ is countable.

## Proof

Fix distinct $a,b \in X$. Let $S$ consist of the functions $I \to \{a,b\}$
taking the value $b$ at most countably often.

For any sequence in $S$, let $J$ be the union of the sets on which its
terms take the value $b$. This set is countable. The sequence lies in
the compact product with factor $\{a,b\}$ at each index in $J$ and
$\{a\}$ elsewhere, so it has a cluster point in that product, hence in
$S$. Thus $S$ is countably compact.

Every basic neighbourhood of the constant function with value $b$ meets
$S$, since it restricts only finitely many coordinates. If $X^I$ is
strongly KC, then $S$ is closed, so this constant function belongs to
$S$ and $I$ is countable. $\blacksquare$
