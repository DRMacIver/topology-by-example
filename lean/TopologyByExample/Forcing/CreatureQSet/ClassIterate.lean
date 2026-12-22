/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.ClassLimit
public import TopologyByExample.Forcing.ProperPreservation.Iterate
import TopologyByExample.Forcing.ProperPreservation.Model
import all TopologyByExample.Forcing.ProperPreservation.Iterate

/-!
# Localization for a class of widths in iterations

If each iterand of a proper countable support iteration from stage `d` on localizes functions over
the preceding model, for a class of bounds given in the extension at stage `d`, then the extension
at each later stage localizes functions over the extension at stage `d`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {𝒲 : WidthClass M.carrier}

/-- Every iterand from stage `d` on localizes functions over the preceding model, for the widths in
the class `𝒲` and the bounds which the class `𝓑` has in the extension at stage `d`. -/
@[expose] def StepsLocalize (𝒲 : WidthClass M.carrier) (S : CSIterSpec M κ) {d : ZFSet.{u}}
    (hd : d ∈ insert κ κ) (𝓑 : BoundName (P S hd)) : Prop :=
  ∀ γ (hγ : γ ∈ κ), d ⊆ γ → ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
    ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
      LocalizesIn 𝒲 (𝓑.Bound {p | p ∈ (P S hd).P ∧ p ∈ K}) (M.extend _ hK).carrier
        ((M.extend _ hK).extend _ hH).carrier

private theorem between_refl {β : ZFSet.{u}} {hβ' : β ∈ insert κ κ} {𝓑 : BoundName (P S hβ')}
    (hβ : β ∈ insert κ κ) (h : β ⊆ β) : Between 𝒲 S hβ' 𝓑 hβ h := fun G hG ↦ by
  have he := extend_congr (csIter_generic_restrict S hβ' hβ h hG) hG
    (Set.ext fun p ↦ ⟨fun hp ↦ hp.2, fun hp ↦ ⟨hG.subset hp, hp⟩⟩)
  rw [he]
  exact .refl

/-- **Localization in iterations.** If in a proper countable support iteration each iterand from
stage `d` on localizes functions, for a class of widths and a class of bounds given at stage `d`,
then the extension at any later stage localizes functions over the extension at stage `d`. -/
theorem between_iteration (hprop : CSIterAllProper M S) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (𝓑 : BoundName (P S hd)),
      StepsLocalize 𝒲 S hd 𝓑 → ∀ hdb : d ⊆ β, Between 𝒲 S hd 𝓑 hβ hdb := by
  refine stage_induction (fun h d hd 𝓑 hS hdb ↦ ?_) (fun γ hγ h ih d hd 𝓑 hS hdb ↦ ?_)
    (fun β hβ hne hl ih d hd 𝓑 hS hdb ↦ ?_) S
  · obtain rfl : d = ∅ := ZFSet.ext fun z ↦ ⟨fun hz ↦ hdb hz, fun hz ↦
      (ZFSet.notMem_empty z hz).elim⟩
    exact between_refl _ _
  · have hγ' := ZFSet.mem_insert_of_mem κ hγ
    rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S h) with h' | rfl | h'
    · have hdγ : d ⊆ γ := by
        rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
        · exact fun _ h ↦ h
        · exact (csIter_isOrdinal S hγ').isTransitive _ h'
      intro J hJ
      obtain ⟨hK, H, hH, he⟩ := exists_split_restrict hγ h hJ
      rw [he, extend_congr _ (csIter_generic_restrict S hd hγ' hdγ hK)
        (restrict_restrict_filter hdγ J)]
      have h₁ := ih d hd 𝓑 hS hdγ _ hK
      have h₂ := hS γ hγ hdγ _ hK H hH
      have hr := restrict_restrict_filter (S := S) (hd := hd) (hk := hγ') hdγ J
      have hV := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).model
      have hW := (M.extend _ hK).model
      exact LocalizesIn.trans (V := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).carrier)
        (W := (M.extend _ hK).carrier)
        (subset_genericExtension _ (csIter_generic_restrict S hd hγ' hdγ hK).one_mem)
        (restrict_extension_subset hdγ hK) (fun _ ↦ 𝓑.pow)
        (h₁.mono fun _ h ↦ hr ▸ h) (h₂.mono fun _ h ↦ hr ▸ h)
    · exact between_refl _ _
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim
  · rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S hβ) with h' | rfl | h'
    · exact between_limit hprop h' hdb hl fun k hk hk' hdk ↦ ih k hk hk' d hd 𝓑 hS hdk
    · exact between_refl _ _
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim

/-- An iteration whose iterands localize functions for a class of bounds in the ground model
localizes functions over the ground model. -/
theorem localizesIn_iteration {𝓑 : (ℕ → ℕ) → Prop} (hm : ∀ b, 𝓑 b → ∃ φ, Width M.carrier b φ)
    (hp : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n) (hb : ∃ b, 𝓑 b) (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        LocalizesIn 𝒲 𝓑 (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier)
    (h0 : ∅ ∈ insert κ κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S hβ) G) : LocalizesIn 𝒲 𝓑 M.carrier (M.extend _ hG).carrier := by
  have h := between_iteration (𝒲 := 𝒲) hprop β hβ ∅ h0 (.ofGround _ 𝓑 hm hp hb)
    (fun γ hγ _ ↦ hS γ hγ) (ZFSet.empty_subset _) G hG
  rwa [extend_zero h0] at h

end TopologyByExample.Forcing.CreatureQSet
