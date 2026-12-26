/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContractibleAttachmentPiOne
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.SparseTwin012
import all TopologyByExample.Theorems.MetrizableLiftGroups

/-!
# Injectivity on homotopy groups for an open attachment

Suppose two open sets cover a space and have contractible intersection.
A homotopy between maps into the first open set can be replaced by one
inside that set, relative to any prescribed closed subset, if the parameter
cylinder is normal. Thus both open inclusions induce injections on all
homotopy groups. An open subspace with a contractible puncture gives an
application in arbitrary T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ContractibleAttachment

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {j : C(X, Y)}

/-- A relative homotopy between maps into one part of an open cover with
contractible intersection can be realized within that part. -/
theorem homotopicRel (hj : IsOpenEmbedding j) {B : Set Y}
    (hb : IsOpen B) (hc : range j ∪ B = univ) [ContractibleSpace (j ⁻¹' B)]
    {Z : Type*} [TopologicalSpace Z] [NormalSpace (I × Z)] {A : Set Z} (ha : IsClosed A)
    {f g : C(Z, X)} (h : (j.comp f).HomotopicRel (j.comp g) A) :
    f.HomotopicRel g A := by
  obtain ⟨H⟩ := h
  have : ContractibleSpace (range j ∩ B : Set Y) := by
    rw [inter_comm, ← image_preimage_eq_inter_range]
    exact (hj.isEmbedding.homeomorphImage _).contractibleSpace_iff.mp inferInstance
  let S := Prod.fst ⁻¹' ({0, 1} : Set I) ∪ Prod.snd ⁻¹' A
  have hs : IsClosed S :=
    ((toFinite _).isClosed.preimage continuous_fst).union (ha.preimage continuous_snd)
  have hm : MapsTo H S (range j) := by
    rintro ⟨t, z⟩ ((h₀ | h₁) | hA)
    · rw [show t = 0 from h₀, H.apply_zero]
      exact mem_range_self (f z)
    · rw [show t = 1 from h₁, H.apply_one]
      exact mem_range_self (g z)
    rw [H.eq_fst t hA]
    exact mem_range_self (f z)
  obtain ⟨u, hu⟩ := ContractibleAttachmentPiOne.replaceMap hj.isOpen_range hb hc
    hs H.continuous hm
  let e := hj.isEmbedding.toHomeomorph
  let v := e.symm.toContinuousMap.comp u
  have hv (z : I × Z) (hz : z ∈ S) : j (v z) = H z :=
    (congrArg Subtype.val (e.apply_symm_apply (u z))).trans (hu z hz)
  exact ⟨{
    toContinuousMap := v
    map_zero_left := fun z ↦ hj.injective
      ((hv (0, z) (.inl (.inl rfl))).trans (H.apply_zero z))
    map_one_left := fun z ↦ hj.injective
      ((hv (1, z) (.inl (.inr rfl))).trans (H.apply_one z))
    prop' := fun t z hz ↦ hj.injective ((hv (t, z) (.inr hz)).trans (H.eq_fst t hz)) }⟩

/-- An open embedding covered on the other side by an open set with
contractible overlap induces an injection on all cubical homotopy groups. -/
theorem homotopyGroupMap_injective (hj : IsOpenEmbedding j) {B : Set Y}
    (hb : IsOpen B) (hc : range j ∪ B = univ) [ContractibleSpace (j ⁻¹' B)]
    (N : Type) [Finite N] (x : X) :
    Function.Injective (homotopyGroupMap (N := N) j x) := by
  intro a b
  refine Quotient.inductionOn₂ a b fun p q hpq ↦ Quotient.sound ?_
  have hh : GenLoop.Homotopic (genLoopMap j x p) (genLoopMap j x q) := Quotient.exact hpq
  exact homotopicRel hj hb hc (LiftsMetrizablePairs.cube_closed N) hh

/-- Asphericity passes to either member of an open cover by two sets
with contractible intersection. -/
theorem aspherical (hj : IsOpenEmbedding j) {B : Set Y}
    (hb : IsOpen B) (hc : range j ∪ B = univ) [ContractibleSpace (j ⁻¹' B)]
    [h : AsphericalSpace Y] : AsphericalSpace X := by
  constructor
  intro x n hn
  have := h.out (j x) n hn
  exact (homotopyGroupMap_injective hj hb hc (Fin n) x).subsingleton

/-- An open subspace of a T₁ space with a contractible puncture injects
on all cubical homotopy groups. -/
theorem injective_of_puncture [T1Space Y] (hj : IsOpenEmbedding j) (p : X)
    [ContractibleSpace ({p}ᶜ : Set X)] (N : Type) [Finite N] (x : X) :
    Function.Injective (homotopyGroupMap (N := N) j x) := by
  have : ContractibleSpace (j ⁻¹' {j p}ᶜ) := by
    rw [preimage_compl, show j ⁻¹' {j p} = {p} by ext; exact hj.injective.eq_iff]
    infer_instance
  refine homotopyGroupMap_injective hj (B := {j p}ᶜ) isClosed_singleton.isOpen_compl ?_ N x
  apply eq_univ_of_forall
  intro y
  by_cases h : y = j p
  · exact .inl ⟨p, h.symm⟩
  exact .inr h

/-- In an aspherical T₁ space every open subspace with a contractible
puncture is aspherical. -/
theorem aspherical_of_puncture [T1Space Y] (hj : IsOpenEmbedding j) (p : X)
    [ContractibleSpace ({p}ᶜ : Set X)] [h : AsphericalSpace Y] : AsphericalSpace X := by
  constructor
  intro x n hn
  have := h.out (j x) n hn
  exact (injective_of_puncture hj p (Fin n) x).subsingleton

end TopologyByExample.ContractibleAttachment
