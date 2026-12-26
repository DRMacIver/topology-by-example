/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Basic
public import TopologyByExample.Forcing.LargePower.Ground

/-!
# The first stage for large powers

From any model of GCH, add `ℵ₃` subsets of `ω₁` by countable conditions. The forcing
keeps CH, gives diamond (hence a Souslin tree), and raises the power of `ω₁`.
This is also a strict witness to the CH profile with a tree.

This file adapts proofs by Gemini (Google's AI model) in
`Forcing.Examples.SigmaCentredPart1` and `Forcing.Examples.CountablyClosedAndCardinals`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- The common input to the iterations which preserve a tree or destroy all trees. -/
@[expose] def PowerBase (N : CTM.{u}) : Prop :=
  CHIn N.carrier ∧ DiamondIn N.carrier ∧
    ¬ HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
      (aleph2In N.carrier)

/-- The first forcing step, uniform in a GCH ground and its generic. -/
theorem powerBase_of_gch (M : CTM.{u}) (h : GCHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (addOmega1Poset M.carrier (aleph3In M.carrier) aleph3In_mem) G) :
    PowerBase (M.extend _ hG) := by
  have hCH := gchIn_implies_chIn h
  have hκ := aleph3In_mem (M := M.carrier)
  let P := addOmega1Poset M.carrier (aleph3In M.carrier) hκ
  have hcl := addOmega1Poset_isCountablyClosed hκ
  have hcc := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph3In M.carrier := omega_subset_alephNatIn 3 ZFSet.omega_zero
  refine ⟨countablyClosed_preserves_chIn M P hcl hG hCH,
    addOmega1Poset_forces_diamondIn M hκ h0 hG, fun hle ↦ ?_⟩
  let V := (M.extend P hG).carrier
  have he : aleph3In V = aleph3In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M P hcl hcc hG 3
  have hge : HasInjectionIn V (aleph3In V) (powersetIn V (aleph1In V)) := by
    rw [he]
    exact addOmega1Poset_adds_kappa_subsets M hκ hG
  exact not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := V))
    (hasInjectionIn_trans aleph3In_mem (powersetIn_mem aleph1In_mem) aleph2In_mem hge hle)

/-- A ground for the next stage, itself obtained by nontrivial forcing. -/
theorem builds_powerBase : CTM.Builds CommonGround PowerBase.{u} := by
  apply CTM.Builds.single
  rintro M ⟨h, -⟩
  exact CTM.Next.of_change M (addOmega1Poset M.carrier (aleph3In M.carrier) aleph3In_mem)
    (fun hp ↦ hp.2.2 (h _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In))
    fun _ hG ↦ powerBase_of_gch M h hG

end TopologyByExample.Forcing.UniverseProfile.Pattern
