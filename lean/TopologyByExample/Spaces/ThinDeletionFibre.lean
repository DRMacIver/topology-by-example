/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionClosure
public import TopologyByExample.Spaces.DeletionCategory

/-!
# Uncountable tightness on a coordinate fibre

In a product, remove a single point from a crowded Baire fibre.
The punctured fibre witnesses the failure of countable tightness
after countable nowhere dense deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem fibre [T1Space X] [PerfectSpace X] (x : X) :
    IsNowhereDense {p : X × Y | p.1 = x} := by
  have : NeBot (𝓝[≠] x) :=
    perfectSpace_iff_forall_not_isolated.mp (inferInstance : PerfectSpace X) x
  change IsNowhereDense (Prod.fst ⁻¹' {x} : Set (X × Y))
  rw [(isClosed_singleton.preimage continuous_fst).isNowhereDense_iff,
    ← isOpenMap_fst.preimage_interior_eq_interior_preimage continuous_fst,
    interior_eq_empty_iff_dense_compl.mpr (dense_compl_singleton x), preimage_empty]

theorem punctured [T1Space Y] [PerfectSpace Y] [BaireSpace Y]
    (x : X) (y : Y) (V : Set (X × Y)) (hv : IsOpen V) (hx : (x, y) ∈ V) :
    ¬(V ∩ ({p : X × Y | p.1 = x} \ {(x, y)})).Countable := by
  let f (z : Y) := (x, z)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  have hi : Injective f := fun _ _ h ↦ congrArg Prod.snd h
  intro h
  have hc := h.preimage hi
  have hn : ¬HasIsolatedPoint Y := by
    rintro ⟨z, hz⟩
    have : NeBot (𝓝[≠] z) :=
      perfectSpace_iff_forall_not_isolated.mp (inferInstance : PerfectSpace Y) z
    exact not_isOpen_singleton z hz
  refine CountableDeletion.uncountable_open hn _ (hv.preimage hf) ⟨y, hx⟩
    ((hc.insert y).mono ?_)
  intro z hz
  by_cases hzy : z = y
  · exact .inl hzy
  exact .inr ⟨hz, rfl, fun he ↦ hzy (hi he)⟩

theorem fibre_not_tight [T1Space X] [PerfectSpace X] [Nonempty X]
    [T1Space Y] [PerfectSpace Y] [BaireSpace Y] [Nonempty Y] :
    ¬CountablyTightSpace (Space (X × Y) ℵ₀) := by
  let x := Classical.arbitrary X
  let y := Classical.arbitrary Y
  refine not_tight (A := {p : X × Y | p.1 = x} \ {(x, y)})
    (p := (x, y)) (fun h ↦ h.2 rfl) ((fibre x).mono sdiff_subset) fun V hv hx ↦ ?_
  rw [max_self]
  exact lt_of_not_ge fun h ↦ punctured x y _ hv hx (le_aleph0_iff_set_countable.mp h)

end TopologyByExample.ThinDeletion
