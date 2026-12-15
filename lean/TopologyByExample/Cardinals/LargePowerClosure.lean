/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore

/-!
# Closures of independent subsets of a Cantor cube

When every subset of an infinite set of points is cut out by a coordinate,
project onto coordinates that code all finite subsets of the index set.
The projected closure is compact and contains the dense finite-support set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

/-- If coordinate projections on `S` realise every Boolean function, the
closure of `S` in its cube is strictly larger than `S`. -/
theorem large_closure_of_independent {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) {J : Type}
    {S : Set (J → Bool)} (hs : #S = κ)
    (h : ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s) :
    κ < #(closure S : Set (J → Bool)) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hk
  have he : #S = #(SigmaZero κ) := by
    rw [hs, ← card_eq_mk, SigmaZero.card_eq hk]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  choose j hj using fun i : κ.out ↦ h (fun s ↦ (e s).val i)
  let p : (J → Bool) → CantorCube κ := fun x i ↦ x (j i)
  have hp : Continuous p := continuous_pi fun i ↦ continuous_apply (j i)
  have hc : IsClosed (p '' closure S) := (isClosed_closure.isCompact.image hp).isClosed
  have hd : Dense (p '' closure S) := by
    refine (SigmaZero.dense κ).mono ?_
    intro x hx
    obtain ⟨s, hs'⟩ := e.surjective (⟨x, hx⟩ : SigmaZero κ)
    refine ⟨s.val, subset_closure s.property, ?_⟩
    exact (funext fun i ↦ hj i s).trans (congrArg Subtype.val hs')
  have hall := hd.closure_eq
  rw [hc.closure_eq] at hall
  calc
    κ < 2 ^ κ := Cardinal.cantor _
    _ = #(CantorCube κ) := by simp [CantorCube]
    _ = #(p '' closure S) := by rw [hall, mk_univ]
    _ ≤ #(closure S : Set (J → Bool)) := mk_image_le

end TopologyByExample.Cardinals
