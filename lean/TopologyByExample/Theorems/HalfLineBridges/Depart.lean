/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Rising

/-!
# Joining two centres by an injective path

Choose disjoint basic neighbourhoods in the space of centres.
Travel to the right mark of the first, continue to the junction,
then follow the reverse of the corresponding left approach from
the other centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem knot_region {U : Set X} (ij : T.leaf × T.leaf) (hi : ij.1.val ∈ U) :
    knot T ij ∈ region T U :=
  ⟨_, hi, Or.inr ⟨ij.1, rfl, true, Or.inr ⟨rfl, ij.2, rfl⟩⟩⟩

theorem knot_not_region {U : Set X} (ij : T.leaf × T.leaf) (hi : ij.1.val ∉ U) :
    knot T ij ∉ region T U := by
  intro h
  exact hi ((ports T.leaf).cell_of_region
    (Or.inr ⟨ij.1, rfl, true, Or.inr ⟨rfl, ij.2, rfl⟩⟩) h)

theorem depart_right (x : X) (k : ℕ) (j : T.leaf) :
    Passage (embed T x) (knot T (endAt T x k, j)) (region T (T.K x k)) := by
  let t := (supply T).tiles x k
  let ij := (t.target, j)
  have hm : knot T ij ∈ (ports T.leaf).port t.target true := .inr ⟨rfl, j, rfl⟩
  have hc := at_mark T ij false
  refine ((mark_right T x k).append hc ?_).mono (union_subset t.support ?_)
  · intro w hw hw'
    have hp : w ∈ (ports T.leaf).port t.target true := by
      rcases hw' with rfl | h
      · exact hm
      exact h
    exact (t.final w hw hp).trans t.last
  exact insert_subset (knot_region T ij t.target_mem)
    ((ports T.leaf).port_subset t.target_mem true)

theorem depart_left (x : X) (k : ℕ) (j : T.leaf) (hj : j.val ∉ T.K x k) :
    Passage (embed T x) (knot T (j, beginAt T x k))
      (insert (knot T (j, beginAt T x k)) (region T (T.K x k))) := by
  let t := (supply T).tiles x k
  let ij := (j, t.source)
  have hc := at_mark T ij true
  refine ((mark_left T x k).append hc ?_).mono (union_subset
    (t.support.trans (subset_insert _ _))
    (insert_subset_insert ((ports T.leaf).port_subset t.source_mem false)))
  intro w hw hw'
  rcases hw' with rfl | h
  · exact (knot_not_region T ij hj (t.support hw)).elim
  exact (t.initial w hw h).trans t.first

theorem centres [TopologicalSpace X] [T2Space X] (h : Realizes T) {x y : X} (hne : x ≠ y) :
    Passage (embed T x) (embed T y) univ := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp (hu.mem_nhds hx)
  obtain ⟨l, -, hl⟩ := (h y).mem_iff.mp (hv.mem_nhds hy)
  have hkl := hd.mono hk hl
  have hi : (endAt T x k).val ∉ T.K y l :=
    disjoint_left.mp hkl ((supply T).tiles x k).target_mem
  refine ((depart_right T x k (beginAt T y l)).append
    (depart_left T y l (endAt T x k) hi).flip ?_).joined
  exact fun _ hw hw' ↦ hw'.resolve_right (disjoint_left.mp (region_disjoint T hkl) hw)

end Paths

end TopologyByExample.HalfLineBridges
