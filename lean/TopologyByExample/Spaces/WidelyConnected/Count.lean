/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.WidelyConnected.Projection
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Topology.Bases

/-!
# Counting open subsets of the folded cube

For each nonempty finite projection remember which basic open intervals avoid
the compact image of the complement. These records determine the complement,
by the finite-coordinate separation lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

open TopologicalSpace Cardinal

variable {ι : Type} [LinearOrder ι] [Infinite ι]

private theorem subset_compl_of_image_eq {U V : Set (Cube ι)} (hv : IsOpen V)
    (he : ∀ F : {F : Finset ι // F.Nonempty}, (code F).value '' Uᶜ = (code F).value '' Vᶜ) :
    Uᶜ ⊆ Vᶜ := by
  intro x hx
  rw [← hv.isClosed_compl.closure_eq]
  apply mem_closure_of_codes
  intro F
  rw [← he]
  exact mem_image_of_mem _ hx

theorem mk_open_le (ι : Type) [LinearOrder ι] [Infinite ι] :
    #{U : Set (Cube ι) // IsOpen U} ≤ 2 ^ #ι := by
  let J := {F : Finset ι // F.Nonempty}
  obtain ⟨B, hb, _, hb'⟩ := exists_countable_basis ℝ
  let record : {U : Set (Cube ι) // IsOpen U} → Set (J × B) :=
    fun U ↦ {p | p.2.val ⊆ ((code p.1).value '' U.valᶜ)ᶜ}
  have hi : Injective record := by
    intro U V he
    have hF (F : J) : (code F).value '' U.valᶜ = (code F).value '' V.valᶜ := by
      apply compl_injective
      apply hb'.eq_of_forall_subset_iff
        (U.property.isClosed_compl.isCompact.image (code F).cont).isClosed.isOpen_compl
        (V.property.isClosed_compl.isCompact.image (code F).cont).isClosed.isOpen_compl
      intro b h
      exact Set.ext_iff.mp he (F, ⟨b, h⟩)
    exact Subtype.ext (compl_injective (Subset.antisymm (subset_compl_of_image_eq V.property hF)
      (subset_compl_of_image_eq U.property (fun F ↦ (hF F).symm))))
  have hj : #J ≤ #ι := (mk_le_of_injective (Subtype.val_injective (p := Finset.Nonempty))).trans
    (mk_finset_of_infinite ι).le
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, mk_prod, lift_id, lift_id]
  apply power_le_power_left two_ne_zero
  calc
    #J * #B ≤ #ι * ℵ₀ := mul_le_mul' hj (le_aleph0_iff_set_countable.mpr hb)
    _ = #ι := by rw [mul_comm, aleph0_mul_mk_eq]

end TopologyByExample.LiphamLarge
