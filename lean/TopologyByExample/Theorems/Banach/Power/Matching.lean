/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Dimension

/-!
# Absorbing one product into another

Each source coordinate receives a separate target coordinate. If every
paired target absorbs its partner, all the absorptions can be carried
out at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {J : Type v}

/-- Pair two families coordinatewise. -/
def pairProducts (X : I → Type w) (Y : I → Type z)
    [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (Y i)] :
    ((∀ i, X i) × (∀ i, Y i)) ≃ₜ (∀ i, X i × Y i) where
  toFun p i := (p.1 i, p.2 i)
  invFun f := (fun i ↦ (f i).1, fun i ↦ (f i).2)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)
  continuous_invFun := (continuous_pi fun i ↦ (continuous_apply i).fst).prodMk
    (continuous_pi fun i ↦ (continuous_apply i).snd)

/-- Split off the coordinates in the image of an injection. -/
def splitPower {Y : Type z} [TopologicalSpace Y] (f : I ↪ J) :
    (J → Y) ≃ₜ (I → Y) × (↥(Set.range f)ᶜ → Y) := by
  classical
  let e := (Equiv.sumCongr (Equiv.ofInjective f f.injective)
    (Equiv.refl _)).trans (Equiv.Set.sumCompl (Set.range f))
  exact (Homeomorph.piCongrLeft (Y := fun _ ↦ Y) e).symm.trans
    Homeomorph.sumArrowHomeomorphProdArrow

/-- Simultaneously absorb a family into a power by assigning a
different coordinate to each factor. -/
theorem absorb_pi_of_embedding {X : I → Type w} {Y : Type z}
    [∀ i, TopologicalSpace (X i)] [TopologicalSpace Y]
    (f : I ↪ J) (h : ∀ i, Nonempty ((Y × X i) ≃ₜ Y)) :
    Nonempty (((J → Y) × (∀ i, X i)) ≃ₜ (J → Y)) := by
  let e := splitPower (Y := Y) f
  let g := (pairProducts (fun _ ↦ Y) X).trans (Homeomorph.piCongrRight fun i ↦ (h i).some)
  exact ⟨(e.prodCongr (.refl _)).trans ((Homeomorph.prodAssoc _ _ _).trans
    (((Homeomorph.refl _).prodCongr (Homeomorph.prodComm _ _)).trans
    ((Homeomorph.prodAssoc _ _ _).symm.trans ((g.prodCongr (.refl _)).trans e.symm))))⟩

end TopologyByExample.Banach
