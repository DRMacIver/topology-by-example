# Hand-back: parcel SQ (levelled finite-set hull of the coded cylinder space)

**Status: done.** The space is defined in Lean, the five values that need to be recorded are proved, and
the space is staged. The batch was parked before the generator check could run (see below).

## Lean

`lean/TopologyByExample/Wip/SatSQ.lean` builds cleanly with `lake build TopologyByExample.Wip.SatSQ`: no
errors, no warnings, no `sorry`. The axioms are only `propext`, `Classical.choice` and `Quot.sound`. Every
declaration has a docstring.

The construction is generic. `LevelledHull H` is defined for any topological space `H`, as an inductive
type with points `base h y` and `hull G hf hn t`, where `G` is a finite nonempty `Set H` and the levels lie in
`Set.Ioo (0:ℝ) 1`. The topology is the predicate `IsHullOpen`. For base points it is a rectangle condition: an
open `N ∋ h` and a real `a > y`. A hull point `z_{G,t}` in an open set forces `(h,t)` for each `h ∈ G` and
every `z_{G',t'}` with nonempty `G' ⊆ G` and `t' ≤ t`.

This is equivalent to the note's `⟨f, 𝒢⟩` description, with `f(h) = sup` of the fibre and `f > t on G` ⟺
`(h,t) ∈ W_f`. It is stated directly, so the referee's remark about the topology on L does not arise.

The space itself is `TopologyByExample.SatSQ.LevelledHullCodedCylinder := LevelledHull CodedCylinderSpace.Point`
(an abbrev).

Results for general `H`:
- `LevelledHull.instUltraconnectedSpace` (no hypotheses on H).
- `LevelledHull.instCoreCompactSpace` (needs `[CoreCompactSpace H]`).
- `LevelledHull.instT0Space` (needs `[T0Space H]`).
- `LevelledHull.not_isCompact_of_mem_nhds` and `LevelledHull.not_weaklyLocallyCompactSpace`. If a point
  `h₀` has no compact neighbourhood in `H`, then no point `base h₀ y` has one in the hull.
- `LevelledHull.not_preirreducibleSpace`: if H is not hyperconnected, neither is the hull.
- `LevelledHull.instNonempty` (needs `[Nonempty H]`).
- Helpers: `rect`, `down`, `hat` with their membership and openness lemmas, `hull_mem_closure`,
  `wayBelowOpen_rect`, `exists_rect`, `wayBelowOpen_down`, `wayBelowOpen_union`, `wayBelowOpen_biUnion_of_finite`.

Specialised to the coded cylinder space: `LevelledHullCodedCylinder.not_weaklyLocallyCompactSpace` and
`LevelledHullCodedCylinder.not_preirreducibleSpace`.

## Staged space

The space is staged at `staging/spaces/levelled-finite-set-hull-coded-cylinder/`, with
`new_space.py --check` reporting "ready to promote". It has five value files:

| value | file | `lean:` |
|---|---|---|
| ultraconnected = true | `ultraconnected.md` | instance |
| core-compact = true | `core-compact.md` | instance |
| t0 = true | `t0.md` | instance |
| weakly-locally-compact = false | `weakly-locally-compact.md` | `TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_weaklyLocallyCompactSpace` |
| hyperconnected = false | `hyperconnected.md` | `TopologyByExample.SatSQ.LevelledHullCodedCylinder.not_preirreducibleSpace` |

`remaining` derives all 21 witnessed literals at `[lean]` status. The following four values depend on the
staged sat-Q theorems:
- not completely normal, via `completely-normal-core-compact-implies-weakly-locally-compact`;
- not paracompact, via `core-compact-paracompact-implies-locally-relatively-compact`;
- not hereditarily paracompact and not shrinking, via the related sat-Q and other records.

`--check` warns that sat-Q must be promoted together with this space. Not T₁ comes from the derivation
(`t1-implies-r0`), so no value file is needed for it.

There is no existing record of this space. The only recorded core-compact, not weakly locally compact
spaces are the coded cylinder space and the countable-branch space, and both are T₁. The space is not an
operator expression over recorded spaces.

## Differences from the results file

- The topology is stated in the rectangle/forcing form above rather than via lsc `f`. The two are equivalent.
- The Hofmann–Lawson alternative is dropped, as the referee advised. Only the coded cylinder space is used.
- In Lean, the base-point case of core-compactness and the hull-point case both use per-point rectangles
  `R(M_h, s_h)`. This replaces the note's single `s'`, `M ⊇ F`, and avoids finite minima. The mathematics is
  the same.

## Not done

- **The generator check was skipped** because of the parking instruction. A first run showed that
  `gen_content_check.py` refuses a space whose module is under `Wip/` ("Lean module … is in the holding
  directory Wip/"). A second run, with the module renamed in the scratch copy, was killed when the batch was
  parked. The integrator should run the real generator once `SatSQ.lean` has moved out of `Wip/`.
- The prose has not had its independent check of the mathematics.

## For the integrator

- At promotion, move `Wip/SatSQ.lean` into the library, for example as `Spaces/LevelledFiniteSetHull.lean`,
  and update `lean.module` in the index.
- Promote the sat-Q theorems alongside this space.
- `tools/new_space.py` also wrote a stub `Wip/LevelledFiniteSetHullCodedCylinder.lean`. It has been deleted.

## Files

- Created: `lean/TopologyByExample/Wip/SatSQ.lean`.
- Created: `staging/spaces/levelled-finite-set-hull-coded-cylinder/{index,ultraconnected,core-compact,t0,weakly-locally-compact,hyperconnected}.md`.
- Created: this hand-back.
- Created: `work/sat-sampling/SQ-notebook.md`.
- No shared files were changed.

This hand-back was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
