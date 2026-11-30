# Content pass: the connectedness study in `content/`

Working note by an AI agent (Claude), 2026-11-30. Nothing committed.

## Done

- **Promoted** the seven properties to main; `property-order.yaml` gains a final group
  "connectedness, then disconnectedness": connected, path connected, locally connected, locally path
  connected, totally disconnected, totally separated, zero-dimensional.
- **Existing 27 spaces settled** (every row equals `grid-existing.csv`):
  - one-point space, indiscrete pair: fact `indiscrete` (instance).
  - discrete ℕ, discrete ℝ: `connected` false (`DiscreteNat/DiscreteReals.not_preconnectedSpace`);
    their Lean `module` now points at `Spaces/DiscreteNat`, `Spaces/DiscreteReals`.
  - double arrow, Franklin–Rajagopalan space, rational sequence topology, Mysior: `totally-separated`
    true (converted from the former results of that name); ω₁: `totally-separated` (well-order
    theorem); βℕ: `totally-disconnected` (converted result); Sorgenfrey line: `zero-dimensional`;
    non-Urysohn space: `totally-disconnected`.
  - cofinite ℕ: connected, locally connected, not path connected; result "path components are single
    points".
  - K-topology: connected, not path connected, not locally connected (three new proofs).
  - lexicographic square: connected (converted result), locally connected, not path connected;
    result "two points are joined by a path iff same first coordinate".
  - Sierpiński space: path connected, locally path connected (dense-point theorems).
  - Removed results that duplicated a main value now derived or asserted: `connected` (indiscrete
    pair, cofinite ℕ, lexicographic square), `totally-disconnected` (ℚ, Sorgenfrey line),
    `zero-dimensional` (double arrow), `not-zero-dimensional` (Mysior).
- **New spaces**: unit-interval, cofinite-reals, two-limit-sequence, comb-space,
  cone-lexicographic-square, each with all 26 main properties and results. One Lean wrapper added:
  `CofiniteReal.isPathConnected_of_isOpen`.
- **Nonempty conditions** on all thirteen base spaces (Mysior, non-Urysohn space and the two-limit
  sequence need an explicit `lean_proof`; no `Nonempty` instance).
- **π-Base citations** added to twelve basis theorems; five study-level differences pinned (the two
  theorems π-Base lacks).
- **Study record** `content/slices/connectedness.md` (`in_progress`, `combine: product`, `lean_name:
  S6`): 1024 rows, 41 realised, 983 refuted. The generated `SliceCheck.lean` compiles against
  `Slices/S6` unchanged: no generator fix was needed.

## Reasons that changed on existing pages

All from new, shallower derivations through the new asserted values, not from the property order:
double arrow and ω₁ "Hausdorff because totally separated" (was linearly orderable), Urysohn
"because totally separated" (double arrow, ω₁, Mysior, Franklin–Rajagopalan, rational sequence),
completely regular "because zero-dimensional" (double arrow, ω₁, indiscrete pair, Sorgenfrey line,
βℕ), double arrow normal "because compact and Hausdorff" (was completely normal), Mysior Hausdorff
"because totally separated" (was Urysohn).
