/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.YamazakiLevels
public import TopologyByExample.OpenProblems.Resolved.YamazakiSlices
import Mathlib.Basic.Denumerable

/-!
# Yamazaki's product question, TBE-OP-3722

A point of the family receives the correct horizontal label throughout a
neighbourhood of its vertical coordinate. Choose a vertical cell through
that coordinate whose index lies in this neighbourhood. Taking products
gives a countable sequence of pairwise disjoint families of open sets.
The countable shrinking argument combines them into one expansion.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Yamazaki

/-- The first factor does not need any additional separation axiom. -/
public theorem product {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [NormalSpace (X × Y)] [CountablyParacompactSpace (X × Y)]
    (hX : IsCollectionwiseNormal X) (hY : IsStratifiableSpace Y) :
    IsCollectionwiseNormal (X × Y) := by
  obtain ⟨hT, G, hg, hcov, hm⟩ := hY
  let S : Strat Y := ⟨G, hg, hcov, hm⟩
  intro ι F hc hd
  obtain ⟨U, hu, hup, huc⟩ := horizontal S hX F hd
  obtain ⟨V, hv, hvp, hvc⟩ := S.cells
  let e := (Denumerable.eqv (ℕ × ℕ × ℕ)).symm
  let E (p : ℕ × ℕ × ℕ) (i : ι) := ⋃ t, (U p.1 t i ×ˢ V p.2 t)
  refine combine F hc hd (fun n ↦ E (e n)) (fun n i ↦ ?_) ?_ ?_
  · exact isOpen_iUnion fun t ↦ (hu _ t i).prod (hv _ t)
  · intro n i j hij
    refine Set.disjoint_left.mpr fun z hi hj ↦ ?_
    obtain ⟨s, hs⟩ := mem_iUnion.mp hi
    obtain ⟨t, ht⟩ := mem_iUnion.mp hj
    by_cases h : s = t
    · subst t
      exact Set.disjoint_left.mp (hup _ s hij) hs.1 ht.1
    · exact Set.disjoint_left.mp (hvp _ h) hs.2 ht.2
  · rintro i ⟨x, y⟩ h
    obtain ⟨n, O, ho, hy, hx⟩ := huc i x y h
    obtain ⟨p, t, ht, hyt⟩ := hvc y O ho hy
    obtain ⟨k, hk⟩ := e.surjective (n, p)
    refine ⟨k, ?_⟩
    rw [hk]
    exact mem_iUnion.mpr ⟨t, hx t ht, hyt⟩

/-- TBE-OP-3722. An affirmative answer to Yamazaki's question. -/
public theorem op3722 :
    PearlTopologyProceedings1.PearlD44CwnTimesStratifiableNormalCpIsCwn := by
  intro X Y _ _ _ hX hY hn hp
  exact product hX hY

end TopologyByExample.OpenProblems.Resolved.Yamazaki
