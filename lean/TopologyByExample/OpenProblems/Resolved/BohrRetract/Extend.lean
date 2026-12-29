/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Dual

/-!
# Extension and decomposition of characters

A character vanishing on the kernel of a homomorphism extends across the
homomorphism, by divisibility of the circle. In particular a character
vanishing on an intersection is a sum of characters vanishing on its two
factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D E : Type} [AddCommGroup D] [AddCommGroup E]

theorem extend (f : D →+ E) (χ : Dual D) (h : f.ker ≤ χ.ker) :
    ∃ ψ : Dual E, ∀ d, ψ (f d) = χ d := by
  have hi : f.rangeRestrict.ker ≤ χ.ker := by rwa [AddMonoidHom.ker_rangeRestrict]
  let u := surjInv f.rangeRestrict_surjective
  have hu := rightInverse_surjInv f.rangeRestrict_surjective
  let v := f.rangeRestrict.liftOfRightInverse u hu ⟨χ, hi⟩
  have hv : v.comp f.rangeRestrict = χ :=
    f.rangeRestrict.liftOfRightInverse_comp u hu ⟨χ, hi⟩
  obtain ⟨ψ, he⟩ := (Module.Baer.of_divisible UnitAddCircle).extension_property_addMonoidHom
    f.range.subtype f.range.subtype_injective v
  exact ⟨ψ, fun d ↦ (DFunLike.congr_fun he (f.rangeRestrict d)).trans (DFunLike.congr_fun hv d)⟩

theorem extend_mod (H L : AddSubgroup D) (b : Dual H) (h : ∀ v : H, v.val ∈ L → b v = 0) :
    ∃ w : Dual D, w.comp H.subtype = b ∧ L ≤ w.ker := by
  let π := QuotientAddGroup.mk' L
  obtain ⟨ψ, he⟩ := extend (π.comp H.subtype) b fun v hv ↦
    h v ((QuotientAddGroup.eq_zero_iff _).mp hv)
  refine ⟨ψ.comp π, DFunLike.ext _ _ he, fun d hd ↦ ?_⟩
  have hz : π d = 0 := (QuotientAddGroup.eq_zero_iff _).mpr hd
  exact (congrArg ψ hz).trans (map_zero _)

theorem split_character {K L : AddSubgroup D} {w : Dual D} (h : K ⊓ L ≤ w.ker) :
    ∃ u v : Dual D, K ≤ u.ker ∧ L ≤ v.ker ∧ u + v = w := by
  let π := QuotientAddGroup.mk' K
  let ρ := QuotientAddGroup.mk' L
  obtain ⟨ψ, he⟩ := extend (π.prod ρ) w fun d hd ↦
    h ⟨(QuotientAddGroup.eq_zero_iff _).mp (congrArg Prod.fst (show (π d, ρ d) = 0 from hd)),
      (QuotientAddGroup.eq_zero_iff _).mp (congrArg Prod.snd (show (π d, ρ d) = 0 from hd))⟩
  refine ⟨ψ.comp (π.prod 0), ψ.comp ((0 : D →+ D ⧸ K).prod ρ), ?_, ?_, ?_⟩
  · intro d hd
    have hz : π d = 0 := (QuotientAddGroup.eq_zero_iff _).mpr hd
    change ψ (π d, 0) = 0
    rw [hz]; exact map_zero _
  · intro d hd
    have hz : ρ d = 0 := (QuotientAddGroup.eq_zero_iff _).mpr hd
    change ψ (0, ρ d) = 0
    rw [hz]; exact map_zero _
  ext d
  change ψ (π d, 0) + ψ (0, ρ d) = w d
  rw [← map_add, Prod.mk_add_mk, add_zero, zero_add]
  exact he d

end TopologyByExample.OpenProblems.Resolved.BohrRetract
