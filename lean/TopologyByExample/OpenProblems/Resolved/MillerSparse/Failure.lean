/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Intervals

/-!
# A clopen ω-cover with no γ-subcover

Start at a marker meeting arbitrarily long intervals in at most one point.
Each member of a finite list then takes at most one point of a sufficiently
late such interval. Hence the sets omitting a prescribed coordinate form
an ω-cover. No infinite subfamily is a γ-cover, by the hitting property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MillerSparse

open Set Filter SelectionPrinciples

namespace Matrix

variable (M : Matrix) (j : OmegaOne)

private theorem eventual_small (z : towerSet (M.tail j)) :
    ∀ᶠ a in atTop, ∀ b, (Icc a b ∩ M.Y j).Subsingleton →
      (Icc a b ∩ {t | z.val t = true}).Subsingleton := by
  obtain ⟨z, hz⟩ := z
  obtain ⟨s, hs, rfl⟩ := hz
  have he : {t | indicatorBool s t = true} = s := Set.ext (indicatorBool_apply s)
  simp only [he]
  rcases hs with hs | ⟨i, rfl⟩
  · obtain ⟨k, hk⟩ := (show s.Finite from hs).bddAbove
    filter_upwards [eventually_gt_atTop k] with a ha
    exact fun _ _ _ hm ↦ (ha.not_ge (hm.1.1.trans (hk hm.2))).elim
  exact (M.right _ _ (le_max_left j i)).transfer

private theorem finite_miss (hg : ∀ k, ∃ m ≥ k, (Icc m (m + m) ∩ M.Y j).Subsingleton)
    (F : Finset (towerSet (M.tail j))) :
    ∃ t, ∀ z ∈ F, z.val t ≠ true := by
  classical
  obtain ⟨k, hk⟩ := eventually_atTop.1 (F.eventually_all.mpr fun z _ ↦ M.eventual_small j z)
  obtain ⟨m, hm, hy⟩ := hg (max k F.card)
  have hk' := hk m ((le_max_left _ _).trans hm)
  have hcard : F.card ≤ m := (le_max_right _ _).trans hm
  by_contra! h
  have ex (i : Fin (F.card + 1)) : ∃ z : F, z.val.val (m + i.val) = true := by
    obtain ⟨z, hz, ht⟩ := h (m + i.val)
    exact ⟨⟨z, hz⟩, ht⟩
  choose f hf using ex
  have hin : Function.Injective f := by
    intro i l hil
    have hfi := hf i
    rw [hil] at hfi
    have he := hk' _ (f l).property _ hy
      (show m + i.val ∈ Icc m (m + m) ∩ _ from ⟨⟨by omega, by omega⟩, hfi⟩)
      (show m + l.val ∈ Icc m (m + m) ∩ _ from ⟨⟨by omega, by omega⟩, hf l⟩)
    exact Fin.ext (Nat.add_left_cancel he)
  have hn := Fintype.card_le_of_injective f hin
  simp at hn

/-- The zero-coordinate cover on a suitable tail lacks any γ-subcover. -/
theorem not_gamma : ∃ i, ¬ OmegaGamma (towerSet (M.tail i)) := by
  classical
  obtain ⟨i, hi⟩ := M.marker fun m ↦ m + m
  let T := towerSet (M.tail i)
  let U (t : ℕ) : Set T := {z | z.val t ≠ true}
  have hω : range U ∈ omegaCovers T := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun F ↦ ?_
    · rintro _ ⟨t, rfl⟩
      change IsOpen ((fun z : T ↦ z.val t) ⁻¹' ({true}ᶜ : Set Bool))
      exact isClosed_singleton.isOpen_compl.preimage
        ((continuous_apply t).comp continuous_subtypeVal)
    · rintro ⟨t, ht⟩
      let z : T := ⟨indicatorBool {t}, mem_image_of_mem _ (Or.inl (finite_singleton t))⟩
      have hz : z ∈ U t := ht.symm ▸ mem_univ _
      exact hz ((indicatorBool_apply _ _).mpr (mem_singleton t))
    obtain ⟨t, ht⟩ := M.finite_miss i (hi i le_rfl) F
    exact ⟨_, mem_range_self t, fun z hz ↦ ht z hz⟩
  refine ⟨i, fun h ↦ ?_⟩
  obtain ⟨W, hw, hg⟩ := h _ hω
  obtain ⟨V, hv, hin⟩ := hg.2.exists_injective_seq
  choose f hf using fun n ↦ hw (hv n)
  have hf' : Function.Injective f := fun a b hab ↦
    hin ((hf a).symm.trans ((congrArg U hab).trans (hf b)))
  obtain ⟨r, hr⟩ := M.tail_hits i (infinite_range_of_injective hf')
  let z : T := ⟨indicatorBool (M.tail i r), mem_image_of_mem _ (Or.inr (mem_range_self r))⟩
  apply hr
  refine (((hg.2.finite_missing z).preimage hin.injOn).image f).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  refine ⟨n, ⟨hv n, ?_⟩, rfl⟩
  rw [← hf n]
  exact fun h ↦ h ((indicatorBool_apply _ _).mpr hn)

end Matrix

end TopologyByExample.Forcing.MillerSparse
