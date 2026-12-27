/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportMotions
public import TopologyByExample.Spaces.RankedSupportProximal

/-!
# Mixed powers and their individual factors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

namespace Mixed

open HomeoGroups

variable {J : Type} [Nonempty J] (k : J → Bool)

/-- The rational factor rules out the Baire property. -/
theorem not_baire : ¬BaireSpace (Mixed k) := by
  intro h
  have := nonempty k
  exact not_isMeagre_univ_of_baireSpace (meagre k)

/-- A nonidentity element fixing a rational does not commute with
a translation taking that rational to a point it moves. -/
theorem noncommutative : ¬AbelianHomeomorphismGroup (Mixed k) := by
  intro h
  obtain ⟨Z, _, _, _, ⟨e⟩⟩ := rational_factor k
  have := (Homeomorph.abelianHomeomorphismGroup_iff e).mp h
  have hr := (prod_abelian_reflects (X := ℚ) (Y := Z)).1
  obtain ⟨f, hf, hg⟩ := rat_stronglyTwoHomogeneous.out 0 1 0 2 zero_ne_one (by decide)
  let g := Homeomorph.addRight (1 : ℚ)
  have he := congrArg (fun u : ℚ ≃ₜ ℚ ↦ u 0) (hr.out f g)
  change f 0 + 1 = f (0 + 1) at he
  rw [hf, zero_add, hg] at he
  exact (by decide : (1 : ℚ) ≠ 2) he

end Mixed

/-- The original construction as a product with one factor. -/
def single : Mixed (fun _ : Unit ↦ false) ≃ₜ Space := Homeomorph.funUnique Unit Space

/-- The ideal as a product with one factor. -/
def singleIdeal : Mixed (fun _ : Unit ↦ true) ≃ₜ RankedIdeal.Space :=
  Homeomorph.funUnique Unit RankedIdeal.Space

/-- A product in which the two admission rules both occur. -/
theorem pair :
    Nonempty (Mixed (id : Bool → Bool) ≃ₜ Space × RankedIdeal.Space) := by
  let e : Mixed (id : Bool → Bool) ≃ₜ Space × RankedIdeal.Space := {
    toFun x := (x false, x true)
    invFun x i := match i with
      | false => x.1
      | true => x.2
    left_inv x := by funext i; cases i <;> rfl
    right_inv _ := rfl
    continuous_toFun := (continuous_apply false).prodMk (continuous_apply true)
    continuous_invFun := continuous_pi fun i ↦ by
      cases i
      · exact continuous_fst
      · exact continuous_snd
  }
  exact ⟨e⟩

end TopologyByExample.RankedSupports
