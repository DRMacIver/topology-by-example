# SQ notebook (levelled finite-set hull of the coded cylinder space)

## Plan
- Lean: `lean/TopologyByExample/Wip/SatSQ.lean`, generic `LevelledHull H` (inductive: `base h y`, `hull G hf hn t`,
  levels in `Set.Ioo (0:ℝ) 1`), topology by the predicate `IsHullOpen` (rectangle condition on base points with H-open N
  and real bound a; hull points force base h t for h ∈ G and all lower hull points). Equivalent to the note's ⟨f,𝒢⟩.
- abbrev `LevelledHullCodedCylinder := LevelledHull CodedCylinderSpace.Point`.
- Only 5 values needed (remaining tool with staged sat-Q theory): ultraconnected, core-compact, ~weakly-locally-compact,
  t0, ~hyperconnected. All other witnessed literals derive (~t1 via finite-dimensional-t1-implies-sober etc.).

## Lemma list
- isOpen_rect, isOpen_union_down, isOpen_hat
- mem_closure: hull K s ∈ closure {x} when support x ⊆ K, level x ≤ s → ultraconnected
- wayBelowOpen_rect (M ≪ N in H ⇒ rect M s ≪ U), exists_rect_one, wayBelowOpen_down, finite unions → core-compact
- not_weaklyLocallyCompactSpace via C = projection of K, directed cover by hat
- T0 instance from T0 H; not_preirreducibleSpace from H

## Status
(updated below)
- DONE (2026-12-14): all lemmas above proved; SatSQ.lean builds clean (no warnings, standard axioms).
- DONE: space staged with 5 value files; --check ready to promote; remaining derives all 21 literals [lean].
- NOT DONE: generator scratch check (skipped on parking; generator rejects Wip modules, rename module in scratch copy).
- Hand-back: notes/sat-sampling/batch-1/handbacks/SQ.md
