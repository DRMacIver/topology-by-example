/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaIdeal
public import TopologyByExample.Spaces.RankedPLeaves

/-!
# Recording arbitrary tags in a single admissible support

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type} {K : Set (Label A)}

theorem leaves (A : Type) [Nonempty A] : ∃ K ∈ parts (coords A), #K = ℵ₀ := by
  obtain ⟨g⟩ := (Cardinal.le_def ℕ Height).mp (by
    rw [mk_nat, height_card]
    exact aleph0_le_continuum.trans (Order.le_succ _))
  let a := Classical.arbitrary A
  let f := leaf a ∘ g
  refine ⟨range f, ⟨countable_range _, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    change Eligible (leaf a _)
    rw [eligible_iff, supp_leaf]
    exact ⟨fun _ h ↦ h.elim, ∅, ⟨countable_empty, fun _ h ↦ h.elim⟩, fun _ h ↦ h.elim⟩
  exact (mk_range_eq f ((leaf_injective a).comp g.injective)).trans mk_nat

theorem tag_labels (hk : K ∈ parts (coords A)) :
    ∃ d : 𝒫 K → A → Label A,
      ∀ (S : 𝒫 K) a, tag (d S a) = a ∧ supp (d S a) = S.val ∧ Eligible (d S a) := by
  obtain ⟨r, hr⟩ := bound_height (countable_le hk.1) (fun i : K ↦ rank i.val)
  choose d hd ht hs using fun (S : 𝒫 K) (a : A) ↦
    realize S.val (countable_le (hk.1.mono S.property)) r a
  refine ⟨d, fun S a ↦ ⟨ht S a, hs S a, ?_⟩⟩
  rw [eligible_iff, hd, hs]
  refine ⟨fun i hi ↦ ⟨hr ⟨i, S.property hi⟩, hk.2 (S.property hi)⟩, {(r, K)},
    ⟨countable_singleton _, fun i h ↦ ⟨_, mem_singleton _, S.property h⟩⟩, ?_⟩
  rintro p rfl
  exact ⟨le_rfl, fun i h ↦ hr ⟨i, h⟩, fun _ _ _ ↦ ⟨K, hk.1, fun _ h _ ↦ h⟩⟩

theorem one_per_pattern [Nonempty A] (hk : K ∈ parts (coords A))
    {g : 𝒫 K → Label A} (hs : ∀ S, supp (g S) = S.val) (hv : ∀ S, Eligible (g S)) :
    range g ∈ supports A := by
  refine of_sparse (mk_range_le.trans ?_) ?_ ?_
  · rw [mk_powerset]
    exact (power_le_power_left two_ne_zero
      (le_aleph0_iff_set_countable.mpr hk.1)).trans_eq two_power_aleph0
  · rintro _ ⟨S, rfl⟩
    exact hv S
  intro b _
  let T : 𝒫 K := ⟨supp b ∩ K, inter_subset_right⟩
  refine ⟨insert (g T) K, hk.1.insert _, ?_⟩
  rintro _ ⟨S, rfl⟩ h
  rw [hs] at h
  have he : S = T := by
    apply Subtype.ext
    ext i
    exact ⟨fun hi ↦ ⟨(h i (Or.inr (S.property hi))).mp hi, S.property hi⟩,
      fun hi ↦ (h i (Or.inr hi.2)).mpr hi.1⟩
  exact Or.inl (congrArg g he)

end TopologyByExample.RankedSigma
