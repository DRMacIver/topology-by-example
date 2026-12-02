---
name: The countable compactness obstruction for normal products
kind: general
status: lean
lean: TopologyByExample.countable_non_countablyCompact_factors_of_normal_pi
concerns:
  properties: [normal, countably-compact, t1]
references:
  - {source: stone-1948-products, locator: "Corollary, p. 981"}
---
## Statement

Let $(X_i)_{i\in I}$ be a family of nonempty T₁ spaces. If
$\prod_{i\in I}X_i$ is normal, then
$$B=\{i\in I:X_i\text{ is not countably compact}\}$$
is countable.

## Proof

For each $i\in B$, choose a
[closed copy of the discrete naturals](non-countably-compact-t1-closed-discrete-naturals.md)
in $X_i$. The product of these embeddings is a closed embedding of
$\mathbb N^B$ into $\prod_{i\in B}X_i$. Choose one point in each remaining
factor. Fixing those coordinates embeds this subproduct as a closed
subspace of the full product, since points are closed in T₁ spaces.
Thus $\mathbb N^B$ is normal. The
[uncountable-power theorem](uncountable-discrete-natural-power-not-normal.md)
forces $B$ to be countable. $\blacksquare$
