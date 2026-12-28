/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPWitnesses

/-!
# Selection of internal tuples below a rank bound

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type}

/-- A prescribed rank or no upper bound at all. -/
abbrev Bound := WithTop Height

/-- The rank bounds available inside a set of labels. -/
def bounds (M : Set (Label A)) : Set Bound :=
  insert ⊤ ((fun d ↦ (rank d : Bound)) '' M)

theorem bounds_le {M : Set (Label A)} (hm : #M ≤ 𝔠) : #(bounds M) ≤ 𝔠 := by
  rw [bounds, ← singleton_union]
  exact union_le (countable_le (countable_singleton _)) (mk_image_le.trans hm)

theorem pick_bound (M : Set (Label A)) (a : Label A) :
    ∃ r ∈ bounds M, ↑(rank a) ≤ r ∧ ∀ d ∈ M, ↑(rank d) < r → rank d < rank a := by
  let T := {r : Height | rank a ≤ r ∧ ∃ d ∈ M, rank d = r}
  by_cases h : T.Nonempty
  · let r := wellFounded_lt.min T h
    obtain ⟨hle, d, hd, he⟩ : r ∈ T := wellFounded_lt.min_mem T h
    refine ⟨↑r, Or.inr ⟨d, hd, congrArg _ he⟩, WithTop.coe_le_coe.mpr hle, ?_⟩
    exact fun e he hlt ↦ lt_of_not_ge fun hge ↦
      wellFounded_lt.not_lt_min T ⟨hge, e, he, rfl⟩ (WithTop.coe_lt_coe.mp hlt)
  exact ⟨⊤, Or.inl rfl, le_top, fun d hd _ ↦ lt_of_not_ge fun hle ↦
    h ⟨rank d, hle, d, hd, rfl⟩⟩

/-- If an allowable tuple avoids all chosen labels, one can instead find an internal
tuple missing any prescribed valid support sufficiently high in the rank ordering. -/
theorem tuple_selection (r : Bound) (F : Set (ℕ → Label A))
    (hl : ∀ t ∈ F, ∀ i, Valid (t i) ∧ ↑(rank (t i)) < r) :
    ∃ C : Set (Label A), #C ≤ 𝔠 ∧ ∀ t ∈ F, (∀ i, t i ∉ C) →
      ∀ a, Valid a → (∀ d ∈ C, ↑(rank d) < r → rank d < rank a) →
        ∃ u ∈ F, range u ⊆ C ∧ ∀ i, u i ∉ supp a := by
  obtain ⟨M, hM, h⟩ := approx_hull F
  by_cases hex : ∃ t ∈ F, ∀ i, t i ∉ M
  · obtain ⟨t, ht, hm⟩ := hex
    obtain ⟨b, hb, ha⟩ := h t ht hm (fun i ↦ (hl t ht i).1)
    refine ⟨M ∪ range b, union_le hM (countable_le (countable_range _)), ?_⟩
    intro _ _ _ a hv hlt
    have hs (i) : SparseAt (supp a) (b i) := by
      have hbr : ↑(rank (b i)) < r := (hb i).1.symm ▸ (hl t ht i).2
      exact ((valid_iff a).mp hv).2 _ (hlt _ (Or.inr (mem_range_self _)) hbr) (hb i).2
    choose K hk hnear using hs
    obtain ⟨u, hu, hsub, hmiss, he⟩ := ha (⋃ i, K i) (countable_iUnion hk)
    refine ⟨u, hu, hsub.trans subset_union_left, fun i hi ↦ ?_⟩
    exact hmiss i (mem_iUnion.mpr ⟨i, hnear i _ hi ((he i).mono (subset_iUnion K i))⟩)
  exact ⟨M, hM, fun t ht hmiss ↦ (hex ⟨t, ht, hmiss⟩).elim⟩

end TopologyByExample.RankedP
