# Hand-back, parcel SE (new spaces of E-menger)

Both spaces are defined in Lean, staged, and carry every witnessed literal. `new_space.py --check` reports "ready to promote" for both.

## Spaces (staged under `staging/spaces/`)

### `fortissimo-two-to-c` (family member of `fortissimo-spaces`, witness `X = Set ℝ`)
- Lean: `lean/TopologyByExample/Wip/SatSEFortissimoTwoToC.lean` (namespace `TopologyByExample.FortissimoTwoToC`): `cardinal`
  (`#(Fortissimo (Set ℝ)) = 2 ^ 𝔠`), `uncountable` (the family witness proof), `not_continuum`, `not_less`, `atMost`.
- Files: `index.md`, `results/cardinality.md`, value files `cardinality-c` (false), `cardinality-less-than-c` (false),
  `cardinality-at-most-2-to-c` (true).
- Witnessed literals: ~cardinality-c is the new value; menger, rothberger, strategically-rothberger come from the family value
  `strategically-rothberger`; ~sigma-relatively-compact, ~markov-menger, ~markov-rothberger derive through staged theorem
  `regular-sigma-relatively-compact-implies-sigma-compact` (parcel E) and the recorded implications (checked with `remaining`).
- Unlike `fortissimo-aleph-one`/`-two` this is ZFC-uniform, since Cantor gives 2^𝔠 > 𝔠.

### `menger-non-sigma-compact-real-set-size-d`
- Definition: a set `A ⊆ ℝ` chosen (`Exists.choose`, as the recorded Luzin-set spaces do) from the recorded theorem
  `ScaleSets.exists_real_menger_not_hurewicz_cardinal_d`, with the subspace topology.
- Lean: `lean/TopologyByExample/Wip/SatSEMengerSet.lean` (namespace `TopologyByExample.SatSEMengerSet`): `mengerSet`,
  `MengerSetSpace`, `spec`, `cardinal`, `nonempty` (instance), `cardinal_le_continuum`, `metrizableSpace`, `menger`,
  `not_sigmaCompact`, and the bridge `wins_of_menger : Menger X → Wins .point .fin .sequence X` (the library's selection-principle
  `Menger` versus the cover-game property used by the content; no bridge existed; reusable, general in `X`).
- Files: `index.md` (condition nonempty), value files `menger`, `metrizable`, `sigma-compact` (false), `cardinality-at-most-c`.
- Witnessed literals: metrizable, menger, ~sigma-compact asserted; ~strategically-menger, ~strategically-rothberger via
  parcel E's Telgarsky theorem (`regular-gdelta-space-strategically-menger-implies-sigma-compact`); ~sigma-relatively-compact via
  `regular-sigma-relatively-compact-implies-sigma-compact`; ~markov-menger, ~markov-rothberger by recorded implications.
  `remaining` shows all of them false/true as required.

## Differences from the results file
None mathematically. The Menger set is only existentially given, so the space is "any chosen witness"; its page says so.

## Integrator actions
- Promote both spaces (`--promote`) once the parcel-E theorems are in `content/theorems/` (the rows depend on staged theorems
  `regular-sigma-relatively-compact-implies-sigma-compact`, `regular-gdelta-space-strategically-menger-implies-sigma-compact`,
  `strategically-rothberger-gdelta-points-implies-countable`, and, shown by the check, `paracompact-t2-implies-dieudonne-complete`).
- Move `SatSEFortissimoTwoToC` and `SatSEMengerSet` out of `Wip/` and update the `lean.module` of both index files. The two modules
  need no unfinished work. `SatSEMengerSet` imports `Theorems.MengerNotHurewicz`, `EventualBounds`, `CoverGames` (with `import all`).
- The real generator refuses `Wip` modules, so the scratch run used the staged files with `lean.module` redirected to a library
  module (see the status line below).

## Generator status
The real generator ran on a scratch copy with both spaces and the parcel-E theorems added (with `lean.module` temporarily redirected to a library module, since it refuses `Wip/` modules). All generated blocks for both spaces (family member, values, result, nonempty condition) were extracted into a scratch module importing the two Wip modules and built without errors; scratch files deleted. Note the staged `fortissimo-two-to-c` page needs no value for menger, rothberger etc. (family value and theorems).

## Files created
- lean/TopologyByExample/Wip/SatSEFortissimoTwoToC.lean, lean/TopologyByExample/Wip/SatSEMengerSet.lean
- staging/spaces/fortissimo-two-to-c/ (index.md, results/cardinality.md, cardinality-c.md, cardinality-less-than-c.md, cardinality-at-most-2-to-c.md)
- staging/spaces/menger-non-sigma-compact-real-set-size-d/ (index.md, menger.md, metrizable.md, sigma-compact.md, cardinality-at-most-c.md)
- this file

This hand-back was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
