/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.BoundName
public import TopologyByExample.Forcing.ProperPreservation.Covering.Iterate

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

/-- The relations with sections bounded in the class, as a class of bounds. -/
@[expose] def BoundName.system
    {M : CTM.{u}} {R : ForcingPoset M.carrier} (𝓑 : BoundName R) : Covering.BoundSystem R where
  Bound G := BoundedIn (𝓑.Bound G)
  subsections _ := boundedIn_subsections fun _ ↦ 𝓑.pow
  name hG hX hF hFX h := by
    obtain ⟨B, hB, hBF⟩ := exists_smallIn hX hG hF hFX h
    exact ⟨B, hB.mem, hB.sub, fun n x ↦ (hBF n x).mpr, fun H hH ↦ hB.bounds hH⟩

/-- The extension at stage `k` localizes functions over that at the earlier stage `d`, for the
bounds and widths in the classes. -/
@[expose] def Between {M : CTM.{u}} {κ : ZFSet.{u}} (𝒲 : WidthClass M.carrier) (S : CSIterSpec M κ)
    {d k : ZFSet.{u}} (hd : d ∈ insert κ κ) (𝓑 : BoundName (P S hd)) (hk : k ∈ insert κ κ)
    (hdk : d ⊆ k) : Prop :=
  ∀ K (hK : IsGeneric (P S hk) K), LocalizesIn 𝒲 (𝓑.Bound {p | p ∈ (P S hd).P ∧ p ∈ K})
    (M.extend _ (csIter_generic_restrict S hd hk hdk hK)).carrier (M.extend _ hK).carrier

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {𝒲 : WidthClass M.carrier}

/-- Every iterand from stage `d` on localizes functions over the preceding model, for the widths in
the class `𝒲` and the bounds which the class `𝓑` has in the extension at stage `d`. -/
@[expose] def StepsLocalize (𝒲 : WidthClass M.carrier) (S : CSIterSpec M κ) {d : ZFSet.{u}}
    (hd : d ∈ insert κ κ) (𝓑 : BoundName (P S hd)) : Prop :=
  ∀ γ (hγ : γ ∈ κ), d ⊆ γ → ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
    ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
      LocalizesIn 𝒲 (𝓑.Bound {p | p ∈ (P S hd).P ∧ p ∈ K}) (M.extend _ hK).carrier
        ((M.extend _ hK).extend _ hH).carrier

/-- **Localization in iterations.** If in a proper countable support iteration each iterand from
stage `d` on localizes functions, for a class of widths and a class of bounds given at stage `d`,
then the extension at any later stage localizes functions over the extension at stage `d`. -/
theorem between_iteration (hprop : CSIterAllProper M S) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (𝓑 : BoundName (P S hd)),
      StepsLocalize 𝒲 S hd 𝓑 → ∀ hdb : d ⊆ β, Between 𝒲 S hd 𝓑 hβ hdb :=
  fun β hβ d hd 𝓑 hS hdb G hG ↦ catches_boundedIn.mp <|
    Covering.between_iteration hprop β hβ d hd 𝓑.system
      (fun γ hγ hdγ K hK H hH ↦ catches_boundedIn.mpr (hS γ hγ hdγ K hK H hH)) hdb G hG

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
