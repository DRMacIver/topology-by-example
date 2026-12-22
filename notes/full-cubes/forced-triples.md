# Triples on the properties forced into every 42-set

Every set of 42 properties which passes the recorded theorems contains the same 21 properties, by an external SAT calculation. An
impossible assignment to three of them would therefore lower the upper bound of 42 on the dimension of a
full cube. When this search began, 389 assignments on triples of the 21 had no known example. The
certificate [`forced-triples.json`](forced-triples.json) gives an example for each of them, as recipes
built from the catalogue with its operators.

None of the 389 is therefore an obstruction, and the list `missing` in the certificate is empty.
Lowering the bound through the 21 properties alone would need an impossible assignment to at least
four of them.

## Replaying

```sh
uv run tools/check_triples.py
```

The script evaluates each recipe with the proved facts and transfer theorems, and checks every listed
sign. It also checks that no assignment is listed twice. The list of 389 itself comes from an
external search and is not recomputed.

## Constructions

- **Few homeomorphisms.** The [chain extension](../../content/operators/chain-extension.md) of a separable Hausdorff space is rigid and keeps
  the homotopy type. Several [selection properties](../../content/theorems/chain-extension-selection.md) hold for it
  exactly when they hold for the original space. If that space is also nonempty and connected, the extension has a
  [cut point](../../content/theorems/chain-extension-cut-point.md). If it is connected and perfectly normal with at least two
  points, the extension is [not cozero complemented](../../content/theorems/chain-extension-not-cozero-complemented.md).
- **Cut points.** A closed-point wedge of two nondegenerate connected spaces with closed points has one. If the right
  summand is [ultraconnected](../../content/properties/ultraconnected.md), it does not change
  whether the [Euler characteristic](../../content/theorems/wedge-euler-characteristic-ultraconnected.md)
  is zero, and if its homeomorphism group is not topological in the compact-open topology,
  [neither is that of the wedge](../../content/theorems/wedge-compact-open-homeo-group-ultraconnected.md). The open extension of $\mathbb Q$ is such a summand.
- **Nowhere local compactness with a cut point.** The
  [repeated dense attachment](../../content/theorems/dense-attachment-euler-characteristic.md) of
  the complete rationally branching tree to a circle has Euler characteristic zero.
- **Torsion with a badly behaved homeomorphism group.** The
  [countably generated finite-subset order](../../content/spaces/finite-subset-order/index.md) is a hyperconnected
  T₀ P-space. The [homeomorphisms of its product](../../content/theorems/product-split-p-space.md) with a
  connected separable Hausdorff space act separately on the two factors. A rigid nowhere locally
  compact second factor gives the required example.
- **Euler characteristic zero with a small homeomorphism group.** The
  [rigid nine-point order](../../content/spaces/rigid-nine-point-order/index.md) has Euler characteristic $-1$,
  so its [sum with a rationally acyclic space](../../content/theorems/sum-euler-minus-one.md) has Euler
  characteristic zero. The [stabilizer rule for sums](../../content/theorems/sum-nontrivial-point-stabilizers.md)
  shows that the sums used here have a point with trivial stabilizer.
- **Selection.** A closed extension is k-Lindelöf or
  [ω-choose groupable](../../content/theorems/closed-extension-omega-choose-groupable.md) exactly when the original
  space is. The [free ultrafilter in the Cantor space](../../content/spaces/free-ultrafilter-in-cantor-space/index.md)
  separates the two properties, and extending it adds a cut point and contractibility.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
