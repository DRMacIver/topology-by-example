# Hand-back, parcel T-E (theorems of E-menger)

All four theorems are formalised, staged and checked. Nothing resisted.

## Records (staging/theory/sat-E/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatE`) |
|---|---|---|
| core-compact-lindelof-implies-sigma-relatively-compact | core-compact, lindelof -> sigma-relatively-compact | `coreCompact_lindelof_sigmaRelative` [0] |
| regular-sigma-relatively-compact-implies-sigma-compact | regular, sigma-relatively-compact -> sigma-compact | `regular_sigmaRelative_sigmaCompact` [3] |
| strategically-rothberger-gdelta-points-implies-countable | gdelta-points, strategically-rothberger -> countable | `countable_of_strategicallyRothberger_gdeltaPoints` [2] (Galvin) |
| regular-gdelta-space-strategically-menger-implies-sigma-compact | regular, gdelta-space, strategically-menger -> sigma-compact | `sigmaCompact_of_strategicallyMenger` [1] (Telgarsky) |

Lean files (all in `lean/TopologyByExample/Wip/`, building with no errors, warnings or sorry; axioms are
propext, Classical.choice, Quot.sound only):
- `SatE.lean`: [0], [3] and the lemma `isCompact_closure_of_bounded` (closure of a bounded set is compact in a regular space).
- `SatEGames.lean`: [2], plus a reusable tree-of-histories construction (`extend`, `node`, `path`, `play`, `play_legal`, `response_play`).
- `SatETelgarsky.lean`: [1], using the tree construction from `SatEGames`.

## Already in the library
Nothing of the four was recorded. Used: `CoverGames.menger_lindelof` (via `Wins.selection`), the definitions
`CoreCompactSpace`, `WayBelowOpen`, `GDeltaSpace`, `CoverGames.SigmaRelative`, `CoverGames.Wins`/`Legal`.

## Differences from the results file
- None mathematically. Theorem T needed no Lindelof-of-closed-sets beyond Mathlib's `IsClosed.isLindelof`; the
  countable family of covers is obtained without needing the prefix history to be legal.
- Record [1] adds the remark that the hypothesis on closed sets is needed only for the sets K_s (so "every compact
  set is G_delta" suffices), as in the results file.
- No `references` were added: nothing was checked in a reference copy; the attributions (Telgarsky, Banakh-Zdomskyy,
  Aurichi-Dias, Galvin) are left out of the records.

## Integrator actions
- Copy the four records to `content/theorems/`; import `TopologyByExample.Wip.SatE`, `...SatEGames`,
  `...SatETelgarsky` (or move their contents into a Theorems/ module) and run the generators.
- The generator's declaration shape was checked on a scratch copy: all four generated `example`s elaborate
  (instance binders for `CoreCompactSpace`, `LindelofSpace`, `RegularSpace`, `GDeltaSpace`, `SigmaRelative`;
  `Wins ...` and `gdelta-points` explicit). The scratch shards were cut down to the four examples (extracted into a
  scratch module importing the three Wip files) with `#print axioms`; scratch files deleted.
- The corollaries of the results file (menger + core-compact not sigma-rel-compact, etc.) follow from recorded
  implications (`menger-implies-lindelof`, `markov-menger-implies-sigma-relatively-compact`, ...), no record added.
- Possible later tidy: `SatEGames.node/path/play` are a generic strategy-tree device that other game theorems may reuse.

## Notes on CONDITIONS.md
- Definitions in a `module` are not unfolded downstream: lemmas like `extend_of_lt`, `node_cons_self` had to be
  stated in the defining file (even `rfl` proofs of such lemmas need `simp [def]`, not `rfl`, in a `public section`).
- `Legal`/`Covers` need `import all TopologyByExample.Theorems.CoverGames` to destructure.

This hand-back was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
