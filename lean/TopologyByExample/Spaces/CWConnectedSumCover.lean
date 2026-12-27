/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumBase
public import Mathlib.Topology.LocalAtTarget

/-!
# The two punctured summands of a connected sum

The coordinate projections identify the open sets in the canonical cover
with the two punctured spaces. Each retracts by deformation to its lower
skeleton, while the intersection has the homotopy type of the boundary sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWConnectedSum

open CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {A : Set X} {B : Set Y}

section Charts

variable {n : ℕ} (a : CellAttach X A n) (b : CellAttach Y B n)

/-- Projection onto the first summand. -/
def fst : C(Space a b, X) := ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- Projection onto the second summand. -/
def snd : C(Space a b, Y) := ⟨fun z ↦ z.val.2, continuous_snd.comp continuous_subtypeVal⟩

/-- The open subset corresponding to the punctured first summand. -/
def left : Set (Space a b) := fst a b ⁻¹' {a.center}ᶜ

/-- The open subset corresponding to the punctured second summand. -/
def right : Set (Space a b) := snd a b ⁻¹' {b.center}ᶜ

/-- The first open set is the complement of a closed fibre. -/
theorem open_left [T1Space X] : IsOpen (left a b) :=
  isClosed_singleton.isOpen_compl.preimage (fst a b).continuous

/-- The second open set is the complement of a closed fibre. -/
theorem open_right [T1Space Y] : IsOpen (right a b) :=
  isClosed_singleton.isOpen_compl.preimage (snd a b).continuous

/-- The two punctured spaces cover the connected sum. -/
theorem cover : left a b ∪ right a b = univ := by
  apply eq_univ_of_forall
  intro z
  by_cases hx : z.val.1 = a.center
  · exact Or.inr fun hy ↦ a.center_mem_compl (hx ▸ (fst_mem_iff a b z).mpr hy)
  · exact Or.inl hx

variable [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]

/-- Off the centre, the first projection identifies the entire preimage of
each set with that set. -/
def restrictFst (s : Set X) (hs : a.center ∉ s) :
    ((fst a b ⁻¹' s : Set (Space a b)) : Type) ≃ₜ s := by
  have := compact a b
  have hb : Function.Bijective (s.restrictPreimage (fst a b)) := by
    constructor
    · intro p q he
      have hp : p.val.val.1 ∈ s := p.property
      exact Subtype.ext (fst_injective_off_center a b (fun h ↦ hs (h ▸ hp))
        (congrArg Subtype.val he))
    · rintro ⟨x, hx⟩
      by_cases ha : x ∈ A
      · exact ⟨⟨⟨(x, b.center), Or.inl (Or.inl ⟨ha, rfl⟩)⟩, hx⟩, rfl⟩
      obtain ⟨u, t, ht⟩ := exists_ray a ha (fun h ↦ hs (h ▸ hx))
      subst x
      exact ⟨⟨⟨bridge a b (u, t), Or.inr (mem_range_self _)⟩, hx⟩, rfl⟩
  exact (Equiv.ofBijective _ hb).toHomeomorphOfContinuousClosed
    (fst a b).continuous.restrictPreimage ((fst a b).continuous.isClosedMap.restrictPreimage s)

/-- The first punctured summand projects homeomorphically to the first space
minus the centre of its disk. -/
def leftHomeomorph : left a b ≃ₜ ({a.center}ᶜ : Set X) :=
  restrictFst a b _ (fun h ↦ h rfl)

/-- The second punctured summand projects homeomorphically to the second
space minus the centre of its disk. -/
def rightHomeomorph : right a b ≃ₜ ({b.center}ᶜ : Set Y) :=
  ((swap a b).subtype fun _ ↦ Iff.rfl).trans (leftHomeomorph b a)

/-- The overlap projects to the open cell with the centre removed. -/
def interHomeomorph : (left a b ∩ right a b : Set (Space a b)) ≃ₜ ({a.center}ᶜ ∩ Aᶜ : Set X) := by
  have h : left a b ∩ right a b = fst a b ⁻¹' ({a.center}ᶜ ∩ Aᶜ : Set X) := by
    ext z
    exact and_congr_right fun _ ↦ (fst_mem_iff a b z).not.symm
  exact (Homeomorph.setCongr h).trans (restrictFst a b _ (fun h ↦ h.1 rfl))

end Charts

section Equivalences

variable [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]
  {k : ℕ} (a : CellAttach X A (k + 1)) (b : CellAttach Y B (k + 1))

/-- Push the punctured first cell onto its attaching locus. -/
def leftEquiv : ContinuousMap.HomotopyEquiv (left a b) A :=
  (leftHomeomorph a b).toHomotopyEquiv.trans a.puncturedHomotopyEquiv

/-- Push the punctured second cell onto its attaching locus. -/
def rightEquiv : ContinuousMap.HomotopyEquiv (right a b) B :=
  (rightHomeomorph a b).toHomotopyEquiv.trans b.puncturedHomotopyEquiv

omit [T2Space Y] in
/-- The inclusion of the first lower skeleton has its original first coordinate. -/
theorem leftEquiv_invFun (x : A) :
    fst a b ((leftEquiv a b).invFun x).val = x.val :=
  congrArg Subtype.val ((leftHomeomorph a b).apply_symm_apply
    (a.puncturedHomotopyEquiv.invFun x))

omit [T2Space X] in
/-- The inclusion of the second lower skeleton has its original second coordinate. -/
theorem rightEquiv_invFun (x : B) :
    snd a b ((rightEquiv a b).invFun x).val = x.val :=
  congrArg Subtype.val ((rightHomeomorph a b).apply_symm_apply
    (b.puncturedHomotopyEquiv.invFun x))

/-- The open intersection is homotopy equivalent to a sphere. -/
def interEquiv :
    ContinuousMap.HomotopyEquiv (left a b ∩ right a b : Set (Space a b)) (EuclSphere k) :=
  ((interHomeomorph a b).trans a.interHomeomorphPuncturedBall).toHomotopyEquiv.trans
    ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)

end Equivalences

variable [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]
  {k : ℕ} (a : CellAttach X A (k + 2)) (b : CellAttach Y B (k + 2))

omit [T2Space Y] in
/-- In dimension at least two the two pieces have path-connected overlap. -/
theorem pathConnected_inter : PathConnectedSpace (left a b ∩ right a b : Set (Space a b)) := by
  have := euclSphere_pathConnected k
  exact pathConnectedSpace_of_homotopyEquiv (interEquiv a b)

/-- Path connected lower skeleta give a path connected sum. -/
theorem pathConnected [PathConnectedSpace A] [PathConnectedSpace B] :
    PathConnectedSpace (Space a b) := by
  have hu := isPathConnected_iff_pathConnectedSpace.mpr
    (pathConnectedSpace_of_homotopyEquiv (leftEquiv a b))
  have hv := isPathConnected_iff_pathConnectedSpace.mpr
    (pathConnectedSpace_of_homotopyEquiv (rightEquiv a b))
  rw [pathConnectedSpace_iff_univ, ← cover a b]
  exact hu.union hv ((isPathConnected_iff_pathConnectedSpace.mpr
    (pathConnected_inter a b)).nonempty)

end TopologyByExample.CWConnectedSum
