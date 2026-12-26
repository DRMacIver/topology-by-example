/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaPatch
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Absorption of countable powers

A countably infinite block of coordinates can accommodate a second
countable power. The complementary coordinates remain undisturbed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open Cardinal

variable {A X : Type} [TopologicalSpace X] {b : A → X}

/-- Any homeomorphism absorbing Y on one countable block extends to
a homeomorphism absorbing Y on the Σ-product. -/
def absorbBlock {Y : Type} [TopologicalSpace Y] {C : Set A} (hc : C.Countable)
    (e : Y × (C → X) ≃ₜ (C → X)) :
    Y × sigmaSet b ≃ₜ sigmaSet b where
  toFun p := patch hc p.2 (e (p.1, read C p.2))
  invFun x := ((e.symm (read C x)).1, patch hc x (e.symm (read C x)).2)
  left_inv := by
    rintro ⟨y, x⟩
    simp only [read_patch, e.symm_apply_apply, restore_patch]
  right_inv := by
    intro x
    simp only [read_patch, Prod.mk.eta, e.apply_symm_apply, restore_patch]
  continuous_toFun := continuous_patch hc continuous_snd
    (e.continuous.comp (continuous_fst.prodMk ((continuous_read C).comp continuous_snd)))
  continuous_invFun := by
    have he := e.symm.continuous.comp (continuous_read (b := b) C)
    exact he.fst.prodMk (continuous_patch hc continuous_id he.snd)

/-- With infinitely many coordinates a Σ-product absorbs every
countable power of its factor. -/
theorem absorbs [Infinite A] (b : A → X) (B : Type) [Countable B] :
    Nonempty ((B → X) × sigmaSet b ≃ₜ sigmaSet b) := by
  let f := Infinite.natEmbedding A
  let C := range f
  have hc : C.Countable := countable_range f
  have hi : Infinite C := (infinite_range_of_injective f.injective).to_subtype
  obtain ⟨d⟩ : Nonempty (B ⊕ C ≃ C) := by
    rw [← Cardinal.eq, mk_sum, lift_id, lift_id]
    exact add_eq_right (aleph0_le_mk C) (mk_le_aleph0.trans (aleph0_le_mk C))
  let e : (B → X) × (C → X) ≃ₜ (C → X) :=
    Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ ↦ X) d)
  exact ⟨absorbBlock hc e⟩

/-- In particular the Σ-product itself is a partner for the given factor. -/
theorem partner [Infinite A] (b : A → X) : Nonempty (X × sigmaSet b ≃ₜ sigmaSet b) := by
  obtain ⟨e⟩ := absorbs b Unit
  exact ⟨((Homeomorph.funUnique Unit X).symm.prodCongr (.refl _)).trans e⟩

end TopologyByExample.HomogeneousSigma
