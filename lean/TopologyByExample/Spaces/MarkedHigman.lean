/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanAspherical
public import TopologyByExample.Theorems.ClassSize
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Spaces.BeadHigman
import TopologyByExample.Spaces.HigmanDismantling
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# Distinct multiplicities on the 161-point Higman order

Replace the point numbered i by i+2 inseparable copies. The distinct class
sizes identify the points of the order, and projection to the order is a
homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.MarkedHigman

open CWComplexes FinitePoset.HigmanAspherical

/-- Each point of the four-block order has at least two copies. -/
def Space : Type := Σ x : hopCode.Space, Fin (x.val + 2)

/-- Forget the copy index. -/
def proj : Space → hopCode.Space := Sigma.fst

instance : TopologicalSpace Space := TopologicalSpace.induced proj inferInstance

theorem inducing : IsInducing proj := ⟨rfl⟩

/-- The section selecting copy zero. -/
def pick (x : hopCode.Space) : Space := ⟨x, 0⟩

theorem nonempty : Nonempty Space := ⟨pick hopPoint⟩

theorem finite : Finite Space :=
  inferInstanceAs (Finite (Σ x : hopCode.Space, Fin (x.val + 2)))

/-- Inseparability is equality after projecting to the T₀ order. -/
theorem inseparable_iff {x y : Space} : Inseparable x y ↔ proj x = proj y :=
  inducing.inseparable_iff.symm.trans inseparable_iff_eq

private def copies (x : Space) :
    Fin ((proj x).val + 2) ≃ ↥{z : Space | Inseparable z x} := by
  refine Equiv.ofBijective (fun i ↦ ⟨⟨proj x, i⟩, inseparable_iff.mpr rfl⟩) ⟨?_, ?_⟩
  · intro i j h
    exact eq_of_heq (Sigma.mk.inj (congrArg Subtype.val h)).2
  · rintro ⟨⟨y, i⟩, h⟩
    have he : y = proj x := inseparable_iff.mp h
    subst y
    exact ⟨i, rfl⟩

/-- The fibre over label i is an inseparability class of size i+2. -/
theorem class_card (x : Space) :
    Nat.card ↥{z : Space | Inseparable z x} = (proj x).val + 2 :=
  (Nat.card_congr (copies x).symm).trans (Nat.card_fin _)

/-- An equivalence of two classes forces their points to have the same label. -/
theorem distinct : ClassSize.Distinct Space := by
  rintro x y ⟨e⟩
  have h := Nat.card_congr e
  rw [class_card, class_card] at h
  exact inseparable_iff.mpr (FinitePoset.Code.Space.ext (Nat.add_right_cancel h))

private theorem not_singleton (x : Space) (h : ∀ z, Inseparable z x → z = x) : False := by
  have he : Nat.card ↥{z : Space | Inseparable z x} = 1 :=
    Nat.card_eq_one_iff_exists.mpr ⟨⟨x, .rfl⟩, fun z ↦ Subtype.ext (h _ z.property)⟩
  rw [class_card] at he
  omega

/-- A closed singleton would contain the entire class of its point. -/
theorem not_hasClosedPoint : ¬HasClosedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isClosed
  exact not_singleton x fun _ hz ↦ (hz.mem_closed_iff hx).mpr rfl

/-- An open singleton would contain the entire class of its point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact not_singleton x fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl

/-- Replacing every point by copy zero is homotopic to the identity. -/
def equiv : ContinuousMap.HomotopyEquiv Space hopCode.Space where
  toFun := ⟨proj, inducing.continuous⟩
  invFun := ⟨pick, inducing.continuous_iff.mpr continuous_id⟩
  left_inv := SpecializationContractions.homotopic_of_specializes fun x ↦
    (inseparable_iff.mpr (show proj (pick (proj x)) = proj x from rfl)).specializes
  right_inv := ContinuousMap.Homotopic.refl _

theorem acyclic : AcyclicSpace Space :=
  (acyclicSpace_iff_of_homotopyEquiv equiv).mpr hop_acyclic

theorem aspherical : AsphericalSpace Space :=
  (asphericalSpace_iff_of_homotopyEquiv equiv).mpr asphericalSpace_hop

theorem nonabelian : ¬AbelianFundamentalGroupSpace Space :=
  fun h ↦ hop_nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mpr
    FinitePoset.torsionFreeFundamentalGroupSpace_of_aspherical

end TopologyByExample.MarkedHigman
