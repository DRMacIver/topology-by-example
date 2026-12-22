/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitBeat
import Mathlib.Tactic.TypeStar

/-!
# Choosing an isolated survivor of a dismantling

One can arrange the beat-point deletions in a contractible finite poset so
that the last remaining point is maximal. The resulting pointed contraction
fixes an isolated point for the topology of upper sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap

namespace TopologyByExample

namespace FinitePoset

variable {α : Type*} [PartialOrder α] [DecidableEq α]

private theorem keep_greater {s t : Finset α} {x y : α}
    (hd : Dismantles s t) (ht : t = {y}) (hx : x ∉ s) (hyx : y < x)
    (hm : ∀ z ∈ s, ¬ x < z) (hb : ∀ z ∈ s, z < x → z ≤ y) :
    Dismantles (insert x s) {x} := by
  induction hd with
  | refl s =>
    subst s
    refine .erase (x := y) (.inr ⟨by simp, x, by simp, hyx, ?_⟩) ?_
    · intro z hz h
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact le_rfl
      exact (ne_of_gt h (Finset.mem_singleton.mp hz)).elim
    · simpa [Finset.erase_insert_of_ne (ne_of_gt hyx)] using Dismantles.refl ({x} : Finset α)
  | @erase s t z hz hd ih =>
    have hy : y ∈ s.erase z := hd.subset (by simp [ht])
    obtain ⟨hyz, hys⟩ := Finset.mem_erase.mp hy
    have hzs : z ∈ s := hz.elim And.left And.left
    have hzx : x ≠ z := fun h ↦ hx (h.symm ▸ hzs)
    refine .erase (x := z) ?_ ?_
    · rcases hz with ⟨_, w, hw, h, hw'⟩ | ⟨_, w, hw, h, hw'⟩
      · refine .inl ⟨Finset.mem_insert_of_mem hzs, w, Finset.mem_insert_of_mem hw, h, ?_⟩
        intro u hu hu'
        rcases Finset.mem_insert.mp hu with rfl | hu
        · exact (hm _ hzs hu').elim
        exact hw' u hu hu'
      refine .inr ⟨Finset.mem_insert_of_mem hzs, w, Finset.mem_insert_of_mem hw, h, ?_⟩
      intro u hu hu'
      rcases Finset.mem_insert.mp hu with rfl | hu
      · exact (hw' _ hys (lt_of_le_of_ne (hb _ hzs hu') hyz.symm)).trans hyx.le
      exact hw' u hu hu'
    rw [Finset.erase_insert_of_ne hzx]
    exact ih ht (fun h ↦ hx (Finset.mem_of_mem_erase h))
      (fun u hu ↦ hm u (Finset.mem_of_mem_erase hu))
      (fun u hu ↦ hb u (Finset.mem_of_mem_erase hu))

/-- A poset dismantling to a singleton also dismantles to a maximal singleton. -/
theorem Dismantles.exists_maximal {s t : Finset α} {e : α}
    (hd : Dismantles s t) (he : t = {e}) :
    ∃ y ∈ s, (∀ z ∈ s, ¬ y < z) ∧ Dismantles s {y} := by
  induction hd with
  | refl s =>
    subst s
    exact ⟨e, by simp, by simp, .refl _⟩
  | @erase s t x hx hd ih =>
    obtain ⟨y, hy, hm, h⟩ := ih he
    have hys := Finset.mem_of_mem_erase hy
    by_cases hmax : ∀ z ∈ s, ¬ y < z
    · exact ⟨y, hys, hmax, .erase hx h⟩
    have only (z) (hz : z ∈ s) (hz' : y < z) : z = x := by
      by_contra hne
      exact hm z (Finset.mem_erase.mpr ⟨hne, hz⟩) hz'
    push Not at hmax
    obtain ⟨z, hz, hz'⟩ := hmax
    obtain rfl := only z hz hz'
    have hzm : ∀ w ∈ s, ¬ z < w :=
      fun w hw hzw ↦ hzw.ne' (only w hw (hz'.trans hzw))
    refine ⟨z, hz, hzm, ?_⟩
    rcases hx with ⟨_, b, hb, hlt, hb'⟩ | ⟨_, b, hb, hlt, -⟩
    · have hyb : y ≤ b := hb' y hys hz'
      have hby : b = y := (hyb.eq_or_lt.resolve_right
        (hm b (Finset.mem_erase.mpr ⟨hlt.ne, hb⟩))).symm
      subst b
      simpa [Finset.insert_erase hz] using
        keep_greater h rfl (Finset.notMem_erase z s) hz'
          (fun w hw ↦ hzm _ (Finset.mem_of_mem_erase hw))
          (fun w hw ↦ hb' _ (Finset.mem_of_mem_erase hw))
    exact (hzm _ hb hlt).elim

end FinitePoset

/-- A contractible finite T₀ space has a contraction fixing an isolated point. -/
theorem FiniteT0.isolated_pointed_contraction (X : Type*) [TopologicalSpace X]
    [Finite X] [T0Space X] [ContractibleSpace X] :
    ∃ e : X, IsOpen ({e} : Set X) ∧
      HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  classical
  let := Fintype.ofFinite X
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  obtain ⟨e, hd⟩ := FinitePoset.contractibleSpace_iff_exists_dismantles.mp
    (inferInstance : ContractibleSpace X)
  obtain ⟨y, -, hm, hy⟩ := hd.exists_maximal rfl
  refine ⟨y, (FiniteT0.isOpen_singleton_iff_isMax y).2 ?_,
    (FinitePoset.pointed_contraction_iff_dismantles y).2 hy⟩
  intro z hz
  exact (hz.eq_or_lt.resolve_right (hm z (Finset.mem_univ z))).ge

end TopologyByExample
