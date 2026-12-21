/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClassSize
public import TopologyByExample.Theorems.SignFaceCovers
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.SignSphereHomotopy
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# Distinguishing the fibres over the nonzero sign triples

Replace each sign triple by finitely many inseparable copies. The
multiplicities are distinct and at least two. The projection and any
section are homotopy inverses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedSheet

open SignTriples (Sheet)

/-- Number the sign triples consecutively from zero. -/
def code (y : Sheet) : ℕ := (Fintype.equivFin Sheet y).val

/-- The copies of a sign triple numbered i have indices from zero to i+1. -/
def Space : Type := Σ y : Sheet, Fin (code y + 2)

/-- Forget the copy index. -/
def proj : Space → Sheet := Sigma.fst

instance : TopologicalSpace Space := TopologicalSpace.induced proj inferInstance

/-- The topology is induced by projection to the sign triples. -/
theorem inducing : IsInducing proj := ⟨rfl⟩

/-- The section choosing the first copy of each sign triple. -/
def pick (y : Sheet) : Space := ⟨y, 0⟩

private theorem open_proj : IsOpenMap proj := by
  have h : Function.Surjective proj := fun y ↦ ⟨pick y, rfl⟩
  exact inducing.isOpenMap (h.range_eq ▸ isOpen_univ)

/-- Every sign triple has a copy with index zero. -/
theorem nonempty : Nonempty Space := SignTriples.sheet_nonempty.map pick

/-- Each of the finitely many fibres is finite. -/
theorem finite : Finite Space := inferInstanceAs (Finite (Σ y : Sheet, Fin (code y + 2)))

/-- The inseparability classes are precisely the fibres of the projection. -/
theorem inseparable_iff {x y : Space} : Inseparable x y ↔ proj x = proj y :=
  inducing.inseparable_iff.symm.trans inseparable_iff_eq

private def copies (x : Space) :
    Fin (code (proj x) + 2) ≃ ↥{z : Space | Inseparable z x} := by
  let f (i : Fin (code (proj x) + 2)) : ↥{z : Space | Inseparable z x} :=
    ⟨⟨proj x, i⟩, inseparable_iff.mpr rfl⟩
  refine Equiv.ofBijective f ⟨?_, ?_⟩
  · intro i j h
    exact eq_of_heq (Sigma.mk.inj (congrArg Subtype.val h)).2
  · rintro ⟨⟨y, i⟩, h⟩
    have he : y = proj x := inseparable_iff.mp h
    subst y
    exact ⟨i, rfl⟩

/-- The cardinality of an inseparability class determines the sign triple. -/
theorem distinct : ClassSize.Distinct Space := by
  rintro x y ⟨e⟩
  have h := Fintype.card_congr ((copies x).trans (e.trans (copies y).symm))
  rw [Fintype.card_fin, Fintype.card_fin] at h
  exact inseparable_iff.mpr ((Fintype.equivFin Sheet).injective
    (Fin.ext (Nat.add_right_cancel h)))

private theorem multiple (x : Space) (h : ∀ z, Inseparable z x → z = x) : False := by
  have he (i : Fin (code (proj x) + 2)) : (copies x i).val = x :=
    h _ (copies x i).property
  have h01 := (copies x).injective (Subtype.ext ((he 0).trans (he 1).symm))
  exact zero_ne_one h01

/-- No singleton is closed since it would contain all copies of its point. -/
theorem not_hasClosedPoint : ¬HasClosedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isClosed
  exact multiple x fun _ hz ↦ (hz.mem_closed_iff hx).mpr rfl

/-- Every open neighbourhood of a point contains a second copy of it. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact multiple x fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl

/-- The regular open basis on the sign triples pulls back to a regular open basis. -/
theorem semiregular : SemiregularSpace Space := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h)
    fun x U hx hu ↦ ?_
  obtain ⟨V, hv, rfl⟩ := inducing.isOpen_iff.mp hu
  obtain ⟨W, hw, hxw, hwv⟩ :=
    (semiregularSpace_iff_isRegularOpen.mp SignTriples.sheet_semiregular).exists_subset_of_mem_open
      (show proj x ∈ V from hx) hv
  exact ⟨proj ⁻¹' W, IsRegularOpen.preimage inducing.continuous open_proj hw, hxw,
    preimage_mono hwv⟩

/-- Projection and the section of index zero are homotopy inverses. -/
def equiv : ContinuousMap.HomotopyEquiv Space Sheet where
  toFun := ⟨proj, inducing.continuous⟩
  invFun := ⟨pick, inducing.continuous_iff.mpr continuous_id⟩
  left_inv := SpecializationContractions.homotopic_of_specializes fun x ↦
    (inseparable_iff.mpr (show proj (pick (proj x)) = proj x from rfl)).specializes
  right_inv := ContinuousMap.Homotopic.refl _

/-- The space is simply connected. -/
theorem simplyConnected : SimplyConnectedSpace Space :=
  equiv.simplyConnectedSpace_iff.mpr SignTriples.simplyConnected

/-- Integral homology is torsion-free in every degree. -/
theorem torsionFree : TorsionFreeHomologySpace Space :=
  (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv equiv).mpr
    SignTriples.sheet_torsionFree

/-- The higher homotopy obstruction of the sign triples persists. -/
theorem not_aspherical : ¬AsphericalSpace Space :=
  fun h ↦ SignTriples.not_aspherical ((CWComplexes.asphericalSpace_iff_of_homotopyEquiv equiv).mp h)

end TopologyByExample.MarkedSheet
