/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCellularBound
public import TopologyByExample.Spaces.LeptinTightness

/-!
# The first uncountable family of disjoint windows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals

variable {I J : Type} [Nonempty J] [Uncountable I]

/-- Ask for the first occupied column in a copy of the first uncountable ordinal. -/
theorem uncountable_cellularity :
    ¬∀ S : Set (Set (Power I J)), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  obtain ⟨f⟩ : Nonempty (OmegaOne ↪ I) :=
    show #OmegaOne ≤ #I from omega_size.trans_le (aleph_one_le_iff.mpr aleph0_lt_mk)
  let j := Classical.arbitrary J
  let U (a : OmegaOne) := window (singletonRows J (f a)) {j} (f '' Iic a)
  have hm (a) : singletonRows J (f a) ∈ U a := mem_window
  have hd (a b) (ha : a < b) : Disjoint (U a) (U b) := by
    refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
    have hi := Finset.mem_singleton_self j
    have hp : f a ∈ (x j).val :=
      (hx j hi _ (mem_image_of_mem f self_mem_Iic)).mpr rfl
    exact ha.ne (f.injective ((hy j hi _ (mem_image_of_mem f ha.le)).mp hp))
  have hdis (a b) (hn : a ≠ b) : Disjoint (U a) (U b) :=
    hn.lt_or_gt.elim (hd _ _) (fun hu ↦ (hd b a hu).symm)
  have hinj : Function.Injective U := by
    intro a b he
    by_contra hn
    exact Set.disjoint_left.mp (hdis a b hn) (hm a) (he ▸ hm a)
  apply not_countable_univ (α := OmegaOne)
  apply countable_of_injective_of_countable_image hinj.injOn
  rw [image_univ]
  refine h _ ?_ ?_
  · rintro _ ⟨a, rfl⟩
    exact ⟨window_open _ _ ((OmegaOne.countable_Iic a).image f), _, hm a⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hn
  exact hdis a b (fun he ↦ hn (congrArg _ he))

theorem cellularity_value [Countable J] : cellularity (Power I J) = ℵ₁ := by
  refine le_antisymm cellularity_upper (aleph_one_le_iff.mpr ?_)
  exact (aleph0_le_cellularity _).lt_of_ne fun h ↦
    uncountable_cellularity (cellularity_eq_aleph0_iff.mp h.symm)

end TopologyByExample.Leptin
