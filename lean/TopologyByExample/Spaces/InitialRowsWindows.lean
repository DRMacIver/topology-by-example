/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRows

/-!
# Prescribing finitely many positions

A dense family of full rows realizes every finite test. Consequently
the prefix windows are regular open even at points without a defined
bit at every tested position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- The ordinary clopen cylinder in the full cube. -/
def test (F : Finset L) (u : L → Bool) : Set (L → Bool) :=
  {y | ∀ i ∈ F, y i = u i}

omit [LinearOrder L] in
theorem test_open (F : Finset L) (u : L → Bool) : IsOpen (test F u) := by
  simp only [test, ofPred_forall]
  exact F.finite_toSet.isOpen_biInter fun i _ ↦
    (isOpen_discrete ({u i} : Set Bool)).preimage
      (show Continuous (fun f : L → Bool ↦ f i) from continuous_apply i)

omit [LinearOrder L] in
theorem realize (hd : Dense D) (F : Finset L) (u : L → Bool) :
    ∃ y : D, ∀ i ∈ F, y.val i = u i := by
  obtain ⟨y, hy, hd⟩ := hd.inter_open_nonempty _ (test_open F u) ⟨u, fun _ _ ↦ rfl⟩
  exact ⟨⟨y, hd⟩, hy⟩

theorem truncate_mem {a : L} {F : Finset L} {u : L → Bool} {y : D}
    (ha : ∀ i ∈ F, i < a) (hy : ∀ i ∈ F, y.val i = u i) :
    truncate a y ∈ window D F u :=
  fun i hi ↦ ⟨ha i hi, (ite_eq_left (ha i hi)).trans (hy i hi)⟩

variable [Nonempty L] [NoMaxOrder L]

theorem bound (F : Finset L) : ∃ a : L, ∀ i ∈ F, i < a := by
  obtain ⟨b, hb⟩ := F.finite_toSet.bddAbove
  obtain ⟨a, ha⟩ := exists_gt b
  exact ⟨a, fun i hi ↦ (hb hi).trans_lt ha⟩

theorem window_nonempty (hd : Dense D) (F : Finset L) (u : L → Bool) :
    (window D F u).Nonempty := by
  obtain ⟨y, hy⟩ := realize hd F u
  obtain ⟨a, ha⟩ := bound F
  exact ⟨_, truncate_mem ha hy⟩

theorem regular_window (hd : Dense D) (F : Finset L) (u : L → Bool) :
    interior (closure (window D F u)) = window D F u := by
  refine Subset.antisymm (fun p hp i hi ↦ ?_)
    (interior_maximal subset_closure (window_open _ _))
  by_contra hn
  obtain ⟨G, hG, hg⟩ := window_mem (mem_interior_iff_mem_nhds.mp hp)
  let v := update p.bit i (!u i)
  have he (j : L) (hj : j ∈ G) : v j = p.bit j := by
    by_cases h : j = i
    · subst j
      have hne : p.bit i ≠ u i := fun h ↦ hn ⟨hG i hj, h⟩
      simp only [v, update_self]
      exact Bool.not_eq_iff.mpr hne.symm
    exact update_of_ne h _ _
  obtain ⟨q, hq⟩ := window_nonempty hd (insert i G) v
  have hq' : q ∈ window D G p.bit := fun j hj ↦
    ⟨(hq j (Finset.mem_insert_of_mem hj)).1,
      (hq j (Finset.mem_insert_of_mem hj)).2.trans (he j hj)⟩
  obtain ⟨r, hr, hr'⟩ := mem_closure_iff.mp (hg hq') _ (window_open _ _) hq
  have h := (hr' i hi).2.symm.trans (hr i (Finset.mem_insert_self _ _)).2
  simp [v] at h

theorem semiregular (hd : Dense D) : SemiregularSpace (Point D) where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hu ↦ ?_) ?_
    · rw [← (show interior (closure U) = U from hu)]
      exact isOpen_interior
    intro p U hp hu
    obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds hp)
    exact ⟨_, regular_window hd F p.bit, self_mem hF, hf⟩

end TopologyByExample.InitialRows
