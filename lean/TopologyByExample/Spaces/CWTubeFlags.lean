/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeBase
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03

/-!
# Chains of a finite order with extra vertices

Add vertices belonging to no face of the order complex. Taking the greatest
element of a nonempty face gives an order map to the original order.
Over a principal lower ideal its source contracts by adjoining the upper
bound, then shrinking to the singleton. The McCord–Quillen fibre theorem
therefore identifies the homotopy types of the two order complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology ContinuousMap

namespace TopologyByExample.CWTube

open FinitePoset McCord McCord.Realization CWComplexes

variable (P : Type) [PartialOrder P] (m : ℕ) (hm : 1 ≤ m)

/-- Chains of the original order, with extra vertices excluded from every face. -/
@[expose] def flags : Complex (P ⊕ Fin m) where
  face s := (∀ i : Fin m, Sum.inr i ∉ s) ∧ IsChain (· ≤ ·) s
  empty := ⟨fun _ ↦ notMem_empty _, IsChain.empty⟩
  lower h hs := ⟨fun i hi ↦ hs.1 i (h hi), hs.2.mono h⟩
  proper h := h.1 ⟨0, hm⟩ (mem_univ _)

/-- The second summand consists of ghosts. -/
theorem ghosts_flags : Ghosts (flags P m hm) m :=
  ⟨⟨Sum.inr, Sum.inr_injective⟩, fun i h ↦ h.1 i (mem_singleton _)⟩

namespace Flags

variable [Finite P]

private theorem greatest (s : Faces (flags P m hm)) :
    ∃ x : P, IsGreatest s.val (Sum.inl x) := by
  obtain ⟨a, ha⟩ := s.property.1
  obtain ⟨x, _, hx⟩ := Finite.exists_le_maximal (p := fun y ↦ y ∈ s.val) ha
  rcases x with x | i
  · refine ⟨x, hx.1, fun y hy ↦ ?_⟩
    by_cases he : y = Sum.inl x
    · exact le_of_eq he
    exact (s.property.2.2 hy hx.1 he).elim id (hx.2 hy)
  · exact (s.property.2.1 i hx.1).elim

private def last : Faces (flags P m hm) →o P where
  toFun s := (greatest P m hm s).choose
  monotone' s t h := Sum.inl_le_inl_iff.mp
    ((greatest P m hm t).choose_spec.2 (h (greatest P m hm s).choose_spec.1))

private theorem last_le (s : Faces (flags P m hm)) (p : P) :
    last P m hm s ≤ p ↔ ∀ x ∈ s.val, x ≤ Sum.inl p := by
  refine ⟨fun h x hx ↦ ?_, fun h ↦ Sum.inl_le_inl_iff.mp
    (h _ (greatest P m hm s).choose_spec.1)⟩
  exact ((greatest P m hm s).choose_spec.2 hx).trans (Sum.inl_le_inl_iff.mpr h)

private abbrev Below (p : P) := ↥(last P m hm ⁻¹' Iic p)

private def point (p : P) : Below P m hm p := by
  let s : Faces (flags P m hm) :=
    ⟨{Sum.inl p}, singleton_nonempty _, ⟨fun _ ↦ by simp, IsChain.singleton⟩⟩
  exact ⟨s, (last_le P m hm s p).mpr fun _ h ↦ le_of_eq (eq_of_mem_singleton h)⟩

private def adjoin (p : P) : Below P m hm p →o Below P m hm p where
  toFun s := by
    have hs := (last_le P m hm s.val p).mp s.property
    let t : Faces (flags P m hm) :=
      ⟨insert (Sum.inl p) s.val.val, insert_nonempty _ _,
        fun i h ↦ (mem_insert_iff.mp h).elim (by simp) (s.val.property.2.1 i),
        s.val.property.2.2.insert fun x hx _ ↦ Or.inr (hs x hx)⟩
    exact ⟨t, (last_le P m hm t p).mpr fun x h ↦
      (mem_insert_iff.mp h).elim le_of_eq (hs x)⟩
  monotone' _ _ h := insert_subset_insert h

private theorem contract (p : P) :
    ContractibleSpace (OfFinite (last P m hm ⁻¹' Iic p)) := by
  let : Fintype (Below P m hm p) := Fintype.ofFinite _
  let X := WithUpperSet (Below P m hm p)
  let z : X := WithUpperSet.toUpperSet (point P m hm p)
  let f : C(X, X) :=
    ⟨fun s ↦ WithUpperSet.toUpperSet (adjoin P m hm p (WithUpperSet.ofUpperSet s)),
      Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ h ↦ (adjoin P m hm p).monotone h⟩
  have h₁ : f.Homotopic (ContinuousMap.id X) :=
    (homotopicRel_of_le (f := ContinuousMap.id X) (g := f)
      fun _ ↦ subset_insert _ _).homotopic
  have h₂ : f.Homotopic (ContinuousMap.const X z) :=
    (homotopicRel_of_le (f := ContinuousMap.const X z) (g := f)
      fun _ ↦ singleton_subset_iff.mpr (mem_insert _ _)).homotopic
  have : ContractibleSpace X :=
    (contractible_iff_id_nullhomotopic X).mpr ⟨z, h₁.symm.trans h₂⟩
  exact contractibleSpace_of_upperSet

private def relabel (X : Type) [PartialOrder X] [Fintype X] :
    Realization X ≃ₜ OfFinite X :=
  @Realization.congr X X _ _ _ (Fintype.ofFinite X) (Equiv.refl X) fun _ _ ↦ Iff.rfl

end Flags

variable [Fintype P]

/-- Taking chains and allowing extra unused vertices preserves the homotopy type. -/
def flagsEquiv : Realization (Faces (flags P m hm)) ≃ₕ Realization P :=
  (Flags.relabel _).toHomotopyEquiv.trans
    ((FibreTheorem.homotopyEquiv (Flags.last P m hm) (Flags.contract P m hm)).trans
      (Flags.relabel P).symm.toHomotopyEquiv)

/-- The finite space of nonempty faces is path connected when the starting complex is. -/
theorem flags_pathConnected [PathConnectedSpace (Realization P)] :
    PathConnectedSpace (WithUpperSet (Faces (flags P m hm))) :=
  Realization.pathConnectedSpace_iff.mp (pathConnectedSpace_of_homotopyEquiv (flagsEquiv P m hm))

/-- Every fundamental group of the finite face space occurs on the original order complex. -/
theorem flags_pi (x : WithUpperSet (Faces (flags P m hm))) :
    ∃ p : Realization P, Nonempty
      (FundamentalGroup (WithUpperSet (Faces (flags P m hm))) x ≃*
        FundamentalGroup (Realization P) p) := by
  let c := Realization.weakComparison (α := Faces (flags P m hm))
  obtain ⟨z, rfl⟩ := c.surjective x
  exact ⟨flagsEquiv P m hm z, ⟨(c.fundamentalGroupEquiv z).symm.trans
    (homotopyEquivFundamentalGroupMulEquiv (flagsEquiv P m hm) z)⟩⟩

/-- Acyclicity is unchanged on passing to the nonempty face order. -/
theorem flags_acyclic :
    AcyclicSpace (Realization (Faces (flags P m hm))) ↔ AcyclicSpace (Realization P) :=
  acyclicSpace_iff_of_homotopyEquiv (flagsEquiv P m hm)

/-- Euler characteristic vanishes exactly when it vanishes on the original complex. -/
theorem flags_euler : EulerCharacteristicZeroSpace (Realization (Faces (flags P m hm))) ↔
    EulerCharacteristicZeroSpace (Realization P) :=
  eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (flagsEquiv P m hm)

end TopologyByExample.CWTube
