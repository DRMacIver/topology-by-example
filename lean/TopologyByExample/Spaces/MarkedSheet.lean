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

Replace each sign triple by a positive finite number of inseparable
copies. The projection and any section are homotopy inverses. In the
marked space the multiplicities are distinct and at least two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedSheet

open SignTriples (Sheet)

/-- Number the sign triples consecutively from zero. -/
def code (y : Sheet) : ℕ := (Fintype.equivFin Sheet y).val

/-- Distinct sign triples have distinct numbers. -/
theorem code_injective : Function.Injective code :=
  fun _ _ h ↦ (Fintype.equivFin Sheet).injective (Fin.ext h)

/-- Give each sign triple one distinguished copy and a prescribed number of extra copies. -/
def Copies (m : Sheet → ℕ) : Type := Σ y : Sheet, Fin (m y + 1)

namespace Copies

variable {m : Sheet → ℕ}

/-- Forget the copy index. -/
def proj : Copies m → Sheet := Sigma.fst

instance : TopologicalSpace (Copies m) := TopologicalSpace.induced proj inferInstance

/-- The topology is induced by projection to the sign triples. -/
theorem inducing : IsInducing (proj (m := m)) := ⟨rfl⟩

/-- The section choosing the first copy of each sign triple. -/
def pick (y : Sheet) : Copies m := ⟨y, 0⟩

/-- Since every triple has a copy, the inducing projection is open. -/
theorem open_proj : IsOpenMap (proj (m := m)) := by
  have h : Function.Surjective (proj (m := m)) := fun y ↦ ⟨pick y, rfl⟩
  exact inducing.isOpenMap (h.range_eq ▸ isOpen_univ)

/-- Every sign triple has a copy with index zero. -/
theorem nonempty : Nonempty (Copies m) := SignTriples.sheet_nonempty.map pick

/-- Each of the finitely many fibres is finite. -/
theorem finite : Finite (Copies m) := inferInstanceAs (Finite (Σ y : Sheet, Fin (m y + 1)))

/-- The inseparability classes are precisely the fibres of the projection. -/
theorem inseparable_iff {x y : Copies m} : Inseparable x y ↔ proj x = proj y :=
  inducing.inseparable_iff.symm.trans inseparable_iff_eq

private def copies (x : Copies m) :
    Fin (m (proj x) + 1) ≃ ↥{z : Copies m | Inseparable z x} := by
  let f (i : Fin (m (proj x) + 1)) : ↥{z : Copies m | Inseparable z x} :=
    ⟨⟨proj x, i⟩, inseparable_iff.mpr rfl⟩
  refine Equiv.ofBijective f ⟨?_, ?_⟩
  · intro i j h
    exact eq_of_heq (Sigma.mk.inj (congrArg Subtype.val h)).2
  · rintro ⟨⟨y, i⟩, h⟩
    have he : y = proj x := inseparable_iff.mp h
    subst y
    exact ⟨i, rfl⟩

/-- The fibre over each point is its full inseparability class. -/
theorem class_card (x : Copies m) :
    Nat.card ↥{z : Copies m | Inseparable z x} = m (proj x) + 1 :=
  (Nat.card_congr (copies x).symm).trans (Nat.card_fin _)

/-- Injective multiplicities distinguish the sign triples by class size. -/
theorem distinct (hm : Function.Injective m) : ClassSize.Distinct (Copies m) := by
  rintro x y ⟨e⟩
  have h := Nat.card_congr e
  rw [class_card, class_card] at h
  exact inseparable_iff.mpr (hm (Nat.add_right_cancel h))

/-- A class is a singleton exactly when no extra copies were made. -/
theorem singleton_iff (x : Copies m) :
    (∀ z, Inseparable z x → z = x) ↔ m (proj x) = 0 := by
  have he : m (proj x) = 0 ↔ Nat.card ↥{z : Copies m | Inseparable z x} = 1 := by
    rw [class_card, Nat.succ_inj]
  rw [he, Nat.card_eq_one_iff_exists]
  refine ⟨fun h ↦ ⟨⟨x, .rfl⟩, fun y ↦ Subtype.ext (h _ y.property)⟩, ?_⟩
  rintro ⟨y, hy⟩ z hz
  exact congrArg Subtype.val ((hy ⟨z, hz⟩).trans (hy ⟨x, .rfl⟩).symm)

/-- The regular open basis on the sign triples pulls back to a regular open basis. -/
theorem semiregular : SemiregularSpace (Copies m) := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h)
    fun x U hx hu ↦ ?_
  obtain ⟨V, hv, rfl⟩ := (inducing (m := m)).isOpen_iff.mp hu
  obtain ⟨W, hw, hxw, hwv⟩ :=
    (semiregularSpace_iff_isRegularOpen.mp SignTriples.sheet_semiregular).exists_subset_of_mem_open
      (show proj x ∈ V from hx) hv
  exact ⟨proj ⁻¹' W, IsRegularOpen.preimage inducing.continuous open_proj hw, hxw,
    preimage_mono hwv⟩

/-- Projection and the section of index zero are homotopy inverses. -/
def equiv : ContinuousMap.HomotopyEquiv (Copies m) Sheet where
  toFun := ⟨proj, inducing.continuous⟩
  invFun := ⟨pick, inducing.continuous_iff.mpr continuous_id⟩
  left_inv := SpecializationContractions.homotopic_of_specializes fun x ↦
    (inseparable_iff.mpr (show proj (pick (m := m) (proj x)) = proj x from rfl)).specializes
  right_inv := ContinuousMap.Homotopic.refl _

/-- The space is simply connected. -/
theorem simplyConnected : SimplyConnectedSpace (Copies m) :=
  equiv.simplyConnectedSpace_iff.mpr SignTriples.simplyConnected

/-- Integral homology is torsion-free in every degree. -/
theorem torsionFree : TorsionFreeHomologySpace (Copies m) :=
  (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv equiv).mpr
    SignTriples.sheet_torsionFree

/-- The higher homotopy obstruction of the sign triples persists. -/
theorem not_aspherical : ¬AsphericalSpace (Copies m) :=
  fun h ↦ SignTriples.not_aspherical ((CWComplexes.asphericalSpace_iff_of_homotopyEquiv equiv).mp h)

end Copies

/-- The copies of a sign triple numbered i have indices from zero to i+1. -/
abbrev Space := Copies (fun y ↦ code y + 1)

/-- Forget the copy index. -/
def proj : Space → Sheet := Copies.proj

/-- The topology is induced by projection to the sign triples. -/
theorem inducing : IsInducing proj := Copies.inducing

/-- The section choosing the first copy of each sign triple. -/
def pick : Sheet → Space := Copies.pick

/-- Every sign triple has a copy with index zero. -/
theorem nonempty : Nonempty Space := Copies.nonempty

/-- Each of the finitely many fibres is finite. -/
theorem finite : Finite Space := Copies.finite

/-- The inseparability classes are precisely the fibres of the projection. -/
theorem inseparable_iff {x y : Space} : Inseparable x y ↔ proj x = proj y :=
  Copies.inseparable_iff

/-- The cardinality of an inseparability class determines the sign triple. -/
theorem distinct : ClassSize.Distinct Space :=
  Copies.distinct fun _ _ h ↦ code_injective (Nat.add_right_cancel h)

/-- No singleton is closed since it would contain all copies of its point. -/
theorem not_hasClosedPoint : ¬HasClosedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isClosed
  exact Nat.succ_ne_zero _ ((Copies.singleton_iff x).mp
    fun _ hz ↦ (hz.mem_closed_iff hx).mpr rfl)

/-- Every open neighbourhood of a point contains a second copy of it. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact Nat.succ_ne_zero _ ((Copies.singleton_iff x).mp
    fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl)

/-- The regular open basis on the sign triples pulls back to a regular open basis. -/
theorem semiregular : SemiregularSpace Space := Copies.semiregular

/-- Projection and the section of index zero are homotopy inverses. -/
def equiv : ContinuousMap.HomotopyEquiv Space Sheet := Copies.equiv

/-- The space is simply connected. -/
theorem simplyConnected : SimplyConnectedSpace Space := Copies.simplyConnected

/-- Integral homology is torsion-free in every degree. -/
theorem torsionFree : TorsionFreeHomologySpace Space := Copies.torsionFree

/-- The higher homotopy obstruction of the sign triples persists. -/
theorem not_aspherical : ¬AsphericalSpace Space := Copies.not_aspherical

end TopologyByExample.MarkedSheet
