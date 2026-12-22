/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitControl
import TopologyByExample.Theorems.ProjectionGroupMatches
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Tactic.TypeStar

/-!
# Distinguishing a nonrigid component of a disjoint sum

A connected nonrigid summand cannot be interchanged with part of a
rigid summand. A point of the former with trivial stabilizer therefore
retains that property. This permits an independent choice of the group
when building disconnected finite models.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set Sum Topology HomeoGroups FastCap FastSum FiniteT0

namespace Separate

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X]

/-- An image of a nonrigid component in a rigid space would be a nonrigid
clopen subspace, contradicting extension by the identity. -/
theorem invariant (hx : ¬ RigidSpace X) (hy : RigidSpace Y)
    (e : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : e '' range inl = range inl := by
  classical
  have keep (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X) : f (inl x) ∈ range inl := by
    cases he : f (inl x) with
    | inl z => exact ⟨z, rfl⟩
    | inr y =>
      obtain ⟨U, V, hu, hv, h, hx', _⟩ :=
        (IndependentProjection.clopenMatch_iff x y).mpr ⟨f, he⟩
      obtain rfl := hu.eq_univ ⟨x, hx'⟩
      let pair : V ⊕ ↥(Vᶜ) ≃ₜ Y := (Equiv.Set.sumCompl V).toHomeomorphOfContinuousOpen
        (continuous_subtypeVal.sumElim continuous_subtypeVal)
        (hv.isOpen.isOpenMap_subtypeVal.sumElim hv.compl.isOpen.isOpenMap_subtypeVal)
      have hr : RigidSpace V := of_not_not fun hn ↦ PolishSpaces.sum_not_rigid_of_left hn
        ((Homeomorph.rigidSpace_iff pair).mpr hy)
      exact (hx ((Homeomorph.rigidSpace_iff (h.symm.trans (Homeomorph.Set.univ X))).mp hr)).elim
  refine Set.Subset.antisymm (Set.image_subset_iff.mpr ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact keep e x
  rintro _ ⟨x, rfl⟩
  exact ⟨_, keep e.symm x, e.apply_symm_apply _⟩

/-- A trivial stabilizer on the nonrigid component remains trivial. -/
theorem not_stabilizers (hx : ¬ RigidSpace X) (hy : RigidSpace Y)
    (hs : ¬ Stabilizers X) : ¬ Stabilizers (X ⊕ Y) := by
  intro h
  apply hs
  intro x
  obtain ⟨e, he, hn⟩ := h (inl x)
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv (invariant hx hy) e
  refine ⟨f, inl_injective he, fun hf ↦ hn ?_⟩
  rw [hf, hy.out g]
  exact Homeomorph.ext fun z ↦ by cases z <;> rfl

end Separate

/-- Sum a connected nonrigid space with a rigid space. When at least one
Euler characteristic vanishes, the two zero signs determine the sign of
the sum. -/
theorem sumRigid {r t : Slices.Row 32} {c : Bool} (hr : Realises r c false)
    (ht : t ∈ realisedRows) (hd : r 0 = false) (hd' : t 0 = false) (hg : r 6 = false)
    (hg' : t 6 = true) (hc : r 13 = true) (hz : r 31 = true ∨ t 31 = true) :
    Realises (pairRow r t (r 31 && t 31)) false false := by
  obtain ⟨X, _, _, _, h, _, hs⟩ := hr
  obtain ⟨Y, _, _, _, k⟩ := ht
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  have : Nonempty X := by
    by_contra! hx
    exact Bool.false_ne_true (hd.symm.trans ((h 0).mp (inferInstanceAs (DiscreteTopology X))))
  have : Nonempty Y := by
    by_contra! hy
    exact Bool.false_ne_true (hd'.symm.trans ((k 0).mp (inferInstanceAs (DiscreteTopology Y))))
  have : PreconnectedSpace X := (h 13).mpr hc
  have hx : ¬ RigidSpace X := fun hh ↦ Bool.false_ne_true (hg.symm.trans ((h 6).mp hh))
  have hy : RigidSpace Y := (k 6).mpr hg'
  have hn := Separate.not_stabilizers hx hy (fun hh ↦ Bool.false_ne_true (hs.mp hh))
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    pair_agrees h k ⟨hd, hd'⟩ (.inl (Separate.invariant hx hy)) ?_,
    iff_of_false (fun hh ↦ not_preconnectedSpace_sum hh.toPreconnectedSpace) Bool.false_ne_true,
    iff_of_false hn Bool.false_ne_true⟩
  have ha := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero X).symm.trans (h 31)
  have hb := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero Y).symm.trans (k 31)
  rw [← ha, ← hb] at hz
  rw [Bool.and_eq_true, ← ha, ← hb]
  omega

/-- Packed recipe for a disconnected space with a trivial stabilizer. The
second input is rigid. We replace the connected first input by a nonrigid
model and use the commutativity and semiregularity bits of the target. -/
theorem sumRigidWord {w u v : ℕ} (hr : wordRow32 w ∈ realisedRows)
    (ht : wordRow32 u ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = true ∧
      w.testBit 6 = true ∧ w.testBit 7 = true ∧ w.testBit 20 = true ∧
      u.testBit 0 = false ∧ u.testBit 6 = true ∧
      (w.testBit 31 = true ∨ u.testBit 31 = true) ∧
      (w.testBit 31 && u.testBit 31) = v.testBit 31 ∧
      Compact.pair (controlWord w false (v.testBit 7) (v.testBit 10) true) u v = v) :
    Realises (wordRow32 v) false false := by
  obtain ⟨hn, he, h13, hg, ha, hf, hd, hu, hz, hz', hv⟩ := hc
  have h := fromRigid (g := false) (a := v.testBit 7) hr hn he h13 hg ha hf
    (fun h ↦ (Bool.false_ne_true h).elim) (v.testBit 10) false
  have k := sumRigid h ht rfl hd rfl hu h13 hz
  have e : (FastCap.decoratedRow (wordRow32 w) false (v.testBit 7) (v.testBit 10)
      true 31 && wordRow32 u 31) = v.testBit 31 := hz'
  rwa [e, controlWord_eq, funext (Compact.pair_eq _ _ _), hv] at k

end TopologyByExample.FinitePoset.Extended
