/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Homotopy.Product
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Operators.ConsolidatedPart04

/-!
# Countable powers and homotopy of ordered spaces

The countable power of the long ray is weakly contractible and has a basis of
simply connected open sets. Its neighbourhoods always have a free coordinate
on which any contraction would contract the long ray itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

/-- Weak contractibility passes both ways between a space and its countable power. -/
theorem weakContractible_power : WeakContractible (ℕ → X) ↔ WeakContractible X := by
  let i : C(X, ℕ → X) := ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩
  let r (n : ℕ) : C(ℕ → X, X) := ⟨fun f ↦ f n, continuous_apply n⟩
  constructor
  · intro h
    exact ⟨h.1.map (r 0), fun n f ↦ (h.2 n (i.comp f)).comp_right (r 0)⟩
  intro h
  refine ⟨h.1.map i, fun n f ↦ ?_⟩
  choose p hp using fun k ↦ h.2 n ((r k).comp f)
  let H (k : ℕ) := (hp k).some
  exact ⟨p, ⟨{
    toFun := fun u k ↦ H k u
    continuous_toFun := continuous_pi fun k ↦ (H k).continuous
    map_zero_left := fun v ↦ funext fun k ↦ (H k).apply_zero v
    map_one_left := fun v ↦ funext fun k ↦ (H k).apply_one v
  }⟩⟩

/-- Every neighbourhood of a constant sequence contains a full copy of the factor
in an unrestricted coordinate. -/
theorem semiContractible_power [Nonempty X] :
    SemiContractible (ℕ → X) ↔ ContractibleSpace X := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hv, hc⟩ := h fun _ ↦ x
    rw [nhds_pi, Filter.mem_pi] at hv
    obtain ⟨F, hF, U, hU, hsub⟩ := hv
    obtain ⟨n, hn⟩ := hF.exists_notMem
    let i (z : X) (m : ℕ) := if m = n then z else x
    have hi : Continuous i := by
      apply continuous_pi
      intro m
      by_cases hm : m = n
      · simp only [i, ite_eq_left hm]
        exact continuous_id
      simpa [i, hm] using (continuous_const : Continuous (fun _ : X ↦ x))
    have him (z : X) : i z ∈ V := by
      apply hsub
      intro m hm
      have he : m ≠ n := by rintro rfl; exact hn hm
      simpa [i, he] using mem_of_mem_nhds (hU m)
    let j : C(X, V) := ⟨fun z ↦ ⟨i z, him z⟩, hi.subtype_mk _⟩
    let r : C(ℕ → X, X) := ⟨fun f ↦ f n, continuous_apply n⟩
    apply (contractible_iff_id_nullhomotopic X).mpr
    convert! (hc.comp_left j).comp_right r using 1
    ext z
    exact (ite_eq_left (rfl : n = n)).symm
  intro h
  have := GapTransfers.contractibleSpace_power_iff.mpr h
  exact semi_of_weak weak_of_contractible

/-- A product of simply connected spaces is simply connected. -/
theorem simplyConnected_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, SimplyConnectedSpace (Y i)] : SimplyConnectedSpace (∀ i, Y i) := by
  apply simply_connected_iff_loops_nullhomotopic.mpr
  refine ⟨⟨inferInstance, fun x y ↦ Joined.pi fun i ↦ PathConnectedSpace.joined _ _⟩,
    fun x p ↦ ?_⟩
  exact ⟨Path.Homotopic.piHomotopy (fun i ↦ p.map (continuous_apply i))
    (fun i ↦ Path.refl (x i)) fun _ ↦ (SimplyConnectedSpace.paths_homotopic _ _).some⟩

private theorem simplyConnected_box (V : ℕ → Set X) (hv : ∀ n, SimplyConnectedSpace (V n)) :
    SimplyConnectedSpace {x : ℕ → X | ∀ n, x n ∈ V n} := by
  let e : {x : ℕ → X | ∀ n, x n ∈ V n} ≃ₜ (∀ i, V i) := {
    toFun := fun x i ↦ ⟨x.val i, x.property i⟩
    invFun := fun y ↦ ⟨fun i ↦ (y i).val, fun i ↦ (y i).property⟩
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl
    continuous_toFun := continuous_pi fun i ↦
      ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
    continuous_invFun := (continuous_pi fun i ↦
      continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _
  }
  exact e.toHomotopyEquiv.simplyConnectedSpace_iff.mpr simplyConnected_pi

/-- Simply connected factors with a simply connected open basis have the same
kind of basis in their countable power. -/
theorem localSimple_power [SimplyConnectedSpace X] (h : LocalSimple X) : LocalSimple (ℕ → X) := by
  classical
  intro x U hu
  obtain ⟨W, hwu, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hV (n : ℕ) : ∃ S : Set X, x n ∈ S ∧ IsOpen S ∧ (n ∈ F → S ⊆ V n) ∧
      (n ∉ F → S = univ) ∧ SimplyConnectedSpace S := by
    by_cases hn : n ∈ F
    · obtain ⟨S, hm, ho, hs, hc⟩ := h _ _ ((hv n hn).1.mem_nhds (hv n hn).2)
      exact ⟨S, mem_of_mem_nhds hm, ho, fun _ ↦ hs, fun he ↦ (he hn).elim, hc⟩
    exact ⟨univ, trivial, isOpen_univ, fun he ↦ (hn he).elim, fun _ ↦ rfl,
      (Homeomorph.Set.univ X).toHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance⟩
  choose S hm ho hsub he hc using hV
  have hop : IsOpen {x : ℕ → X | ∀ n, x n ∈ S n} := by
    have eq : {x : ℕ → X | ∀ n, x n ∈ S n} = (F : Set ℕ).pi S := by
      ext y
      refine ⟨fun h n _ ↦ h n, fun h n ↦ ?_⟩
      by_cases hn : n ∈ F
      · exact h n hn
      simp [he n hn]
    rw [eq]
    exact isOpen_set_pi F.finite_toSet fun n _ ↦ ho n
  exact ⟨_, hop.mem_nhds hm, hop, fun y hy ↦ hwu (hs fun n hn ↦ hsub n hn (hy n)),
    simplyConnected_box S hc⟩

/-- A locally path connected GO-space has a basis of simply connected open sets. -/
theorem localSimple_of_go [GeneralizedOrderedSpace X] [LocallyPathConnectedSpace X] :
    LocalSimple X := by
  intro x U hu
  obtain ⟨V, ⟨hv, hx, hc⟩, hs⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hu
  have := isPathConnected_iff_pathConnectedSpace.mp hc
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have := finite_of_go (X := V)
  have := torsionFree_of_go (X := V)
  exact ⟨V, hv.mem_nhds hx, hv, hs, CWComplexes.pathConnected_finite_torsionFree_simplyConnected⟩

/-- Compact cube ranges in a GO-space carry an order topology, so all its higher
homotopy groups vanish. -/
theorem aspherical_of_go [GeneralizedOrderedSpace X] : AsphericalSpace X := by
  constructor
  intro x n hn
  have : NeZero n := ⟨by omega⟩
  have hc (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
    let S := range p.val
    have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_range p.val.continuous)
    have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
    have hx : x ∈ S := ⟨0, p.property _ ⟨0, Or.inl rfl⟩⟩
    let y : S := ⟨x, hx⟩
    let q : GenLoop (Fin n) S y :=
      ⟨⟨fun t ↦ ⟨p t, mem_range_self t⟩, p.val.continuous.subtype_mk _⟩,
        fun t ht ↦ Subtype.ext (p.property _ ht)⟩
    have hs := linearlyOrderable_subsingleton_homotopyGroup orderable_of_compact_go y n
    have hh : GenLoop.Homotopic q GenLoop.const := Quotient.exact (hs.elim ⟦q⟧ ⟦GenLoop.const⟧)
    obtain ⟨H⟩ := hh
    exact ⟨H.compContinuousMap (⟨Subtype.val, continuous_subtypeVal⟩ : C(S, X))⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
  exact (Quotient.sound (hc p)).trans (Quotient.sound (hc q)).symm

/-- The long ray has a basis of simply connected open sets. -/
theorem longRay_local : LocalSimple LongRay := by
  have := locallyPathConnectedSpace_of_exists_linearOrder (X := LongRay)
    ⟨inferInstance, inferInstance⟩
  have := generalizedOrdered_of_orderable (X := LongRay) ⟨inferInstance, inferInstance⟩
  exact localSimple_of_go

/-- Sphere maps into the countable power of the long ray contract coordinatewise. -/
theorem longRay_power_weak : WeakContractible (ℕ → LongRay) :=
  weakContractible_power.mpr longRay_weak

/-- Boxes on the long ray provide a simply connected basis in the power. -/
theorem longRay_power_local : LocalSimple (ℕ → LongRay) := by
  have := HomotopyMore.longRaySimple
  exact localSimple_power longRay_local

/-- No neighbourhood of a constant sequence contracts in the whole power. -/
theorem longRay_power_not_semi : ¬ SemiContractible (ℕ → LongRay) :=
  fun h ↦ HomotopyMore.longRay (semiContractible_power.mp h)

end TopologyByExample.LocalHomotopy
