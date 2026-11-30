# Content pass: the highlights study in `content/`

Working note by an AI agent (Claude), 2026-11-30. Nothing committed.

## Spaces (each settled on all twenty-six main properties)

| id | directly proved values and facts | results |
|---|---|---|
| `left-ray-omega-one` | T₀, ¬T₁, completely normal, first countable, separable, ¬Lindelöf, sequentially compact, weakly locally compact, path connected, locally path connected | open sets; closure of a point; open sets meet; convergence |
| `franklin-rajagopalan-initial` | T₂, separable, first countable, weakly locally compact, ¬Lindelöf, normal, ¬perfectly normal, zero-dimensional; countably and sequentially compact independent (𝔱 = ℵ₁); completely normal open | open in FR; indices a closed copy of ω₁; equals FR iff 𝔱 = ℵ₁; pseudo-intersection when 𝔱 ≠ ℵ₁; one of two disjoint closed sets bounded; countable index sets have compact closure; CN ⇒ 2^ℵ₁ ≤ 𝔠 |
| `franklin-rajagopalan-initial-plus-naturals` | construction `sum`; completely normal open (same problem) | none |
| `franklin-rajagopalan-point` | totally separated, separable, sequentially compact, ¬compact, ¬regular (¬first countable derived by ★) | FR open, dense; D_α clopen; closure of nbhds of ∞; ∞ and indices not separated; no compact nbhd of ∞ |
| `franklin-rajagopalan-plank` | T₂, zero-dimensional (instance), separable, sequentially compact, weakly locally compact, ¬normal, ¬first countable | FR* not first countable |
| `vaughan-space` | T₀, zero-dimensional, first countable, weakly locally compact, ω-bounded (fact), ¬normal | colour locally constant; neighbourhood base; basic sets clopen; initial parts compact; H, K closed; open sets contain columns |

Also new: `theorems/compact-clopen-union-separated.md` (general); results on existing pages:
`franklin-rajagopalan-space/results/compact-sets-bounded-indices.md`,
`omega-one/results/{product-with-successor-not-normal,interleaving-unbounded-sets,coherent-sequence}.md`;
bibliography entry `vaughan-1979`; π-Base citations on five theorems (compact T₂ ⇒ normal, ★,
metrizable ⇒ perfectly normal, metrizable ⇒ regular, regular Lindelöf ⇒ normal).

## Problems

- `nyikos-problem-1`: study added, combination `[first-countable, separable, countably-compact,
  regular, normal, ~compact]`, regular/Hausdorff equivalence with its Lean declarations.
- `separable-countably-compact-non-normal` ("Vaughan's question"): literature, open, the non-normal
  combination; examples under CH, ◇, MA + ¬CH reported from Vaughan 1979, p. 339, none checked.
- `franklin-rajagopalan-complete-normality`: cells for the initial part and its sum with ℕ; the
  "for some tower / for every tower" section, with the extension argument marked as our own
  unverified working.

## Study record

`slices/metrizability-normality-compactness.md`: 2048 rows, 118 realised, 4 open, 1926 refuted;
conditional under 𝔱 = ℵ₁ and CH with `except` the two non-normal rows (between 120 and 122).

## Lean / generator

`Slices/S5.lean`: `openRows` reordered to `[rowD, rowB, rowC, rowA]` (the order of `Row.all`), no
theorem changed. The generated `List.Perm … := by decide +kernel` check of `except` elaborates as
written; the generator was not changed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
