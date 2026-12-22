/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedCapLength
public import TopologyByExample.Theorems.ArtinianMarkedCutControl
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
public import TopologyByExample.Theorems.ArtinianClosedTriple
import TopologyByExample.Theorems.ArtinianMarkedLayers
import TopologyByExample.Theorems.ArtinianMinNormal
import TopologyByExample.Theorems.LeafBundle025

/-!
# Making all closed points into cut points

Attach finite chains below all the closed points. A suitable common
length preserves the group action. The attachment has a cut at
every closed point, so any total space over it with a closed point
has a cut as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ChainAttachment

open MarkedFibres.InfiniteBase

universe u

variable {X ι Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {a : ι → X} {n : ℕ}

/-- In the absence of closed points all cuts are isolated. -/
theorem isolated_cuts_no_closed [PreconnectedSpace X] (h : ¬HasClosedPoint X) :
    IsolatedCuts X :=
  fun x hx ↦ ⟨(isClosed_or_isOpen_of_cut hx).resolve_left fun hc ↦ h ⟨x, hc⟩,
    fun hc ↦ h ⟨x, hc⟩⟩

private theorem puncture_below [Nontrivial X] (i : ι) (hi : IsClosed ({a i} : Set X)) :
    ¬IsPreconnected ({old (a i)}ᶜ : Set (ChainAttachment a (⊤ : Fin (n + 1)))) := by
  obtain ⟨x, hx⟩ := exists_ne (a i)
  let U := range (arm i : _ → ChainAttachment a (⊤ : Fin (n + 1)))
  let V := Uᶜ ∩ ({old (a i)} : Set (ChainAttachment a (⊤ : Fin (n + 1))))ᶜ
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show old ⁻¹' V = {a i}ᶜ by ext; simp [V, U]]
      exact hi.isOpen_compl
    · intro l j k _ hk
      have hn : i ≠ l := fun he ↦ hk.1 ⟨k, he ▸ rfl⟩
      simp [V, U, hn]
    intro l hl
    have hn : i ≠ l := fun h ↦ hl.2 (h ▸ rfl)
    simp [V, U, hn]
  intro hp
  obtain ⟨z, _, hu, ht⟩ := hp U V (open_arm _) hv
    (fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨h, hz⟩)
    ⟨arm i 0, by simp, mem_range_self _⟩ ⟨old x, by simp [hx], by simp [V, U, hx]⟩
  exact ht.1 hu

private theorem cut_of_closed [PreconnectedSpace X] (e : SeparationQuotient Y ≃ₜ X)
    (hc : ∀ x : X, IsClosed ({x} : Set X) → ¬IsPreconnected ({x}ᶜ : Set X))
    (hy : HasClosedPoint Y) : HasCutPoint Y := by
  let p := e ∘ SeparationQuotient.mk
  have h : IndiscreteFibres (fun x ↦ #{y : Y // p y = x}) p :=
    ⟨e.isInducing.comp SeparationQuotient.isInducing_mk,
      e.surjective.comp SeparationQuotient.surjective_mk, fun _ ↦ rfl⟩
  obtain ⟨x, hx, hm⟩ := h.endpoints.2.mp hy
  exact h.cut_iff.mpr ⟨inferInstance, x, hc x hx, hm⟩

/-- Attach finite chains below every closed point. Each closed point
becomes a cut, including after replacement by indiscrete fibres whenever
at least one closed point remains. -/
theorem all_closed_cuts [T0Space X] [ArtinianSpace X] [Infinite X]
    [PreconnectedSpace X] [HasClosedPoint X] :
    ∃ (E : Type u) (_ : TopologicalSpace E), Agreement E X ∧ HasClosedPoint E ∧
      HasCutPoint E ∧ ¬ExtremallyDisconnected E ∧
      (NormalSpace E ↔ NormalSpace X) ∧ (PseudonormalSpace E ↔ PseudonormalSpace X) ∧
      (CompletelyNormalSpace E ↔ CompletelyNormalSpace X) ∧
      (CollectionwiseHausdorffSpace E ↔ CollectionwiseHausdorffSpace X) ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace X) ∧
      (Controlled (Set.univ : Set X) → Controlled (Set.univ : Set E)) ∧
      (ClosedTriple X → ClosedTriple E) ∧
      (∀ x : E, IsClosed ({x} : Set E) → ¬IsPreconnected ({x}ᶜ : Set E)) ∧
      (∀ (Y : Type u) (_ : TopologicalSpace Y), Nonempty (SeparationQuotient Y ≃ₜ E) →
        HasClosedPoint Y → HasCutPoint Y) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : Finite (closedPoints X) := finite_closed
  let a := (Subtype.val : closedPoints X → X)
  obtain ⟨n, hi⟩ := exists_length (a := a) (fun i ↦ i.property)
  let E := ChainAttachment a (⊤ : Fin (n + 1))
  have h₁ (i j : closedPoints X) (h : a i ⤳ a j) : i = j :=
    Subtype.ext (show a j = a i from h.mem_closed i.property (mem_singleton _)).symm
  have h₂ (f : X ≃ₜ X) : ∃ s : Equiv.Perm (closedPoints X), ∀ i, f (a i) = a (s i) :=
    ⟨closedPerm f, fun _ ↦ rfl⟩
  have hp (x : E) (hx : IsClosed ({x} : Set E)) : ¬IsPreconnected ({x}ᶜ : Set E) := by
    cases x with
    | old x =>
      have hc := old_isClosed.mp hx
      exact puncture_below (a := a) (n := n) ⟨x, hc⟩ hc
    | arm i j => exact ((arm_isClosed.mp hx).2.ne rfl).elim
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  have : PreconnectedSpace E := preconnected
  have hcl : IsClosed ({old x} : Set E) := old_isClosed.mpr hx
  refine ⟨E, inferInstance, agreement hi h₁ h₂, ⟨old x, hcl⟩, ⟨old x, hp _ hcl⟩, ?_,
    normal_iff rfl, pseudonormal_iff rfl, completelyNormal_iff rfl, collectionwise_iff rfl,
    ⟨fun h ↦ ⟨(dimension_iff rfl).mp h.out⟩, fun h ↦ ⟨(dimension_iff rfl).mpr h.out⟩⟩,
    controlled_attachment hi h₁ h₂, (fun h ↦ h.attachment), hp,
    fun Y _ h ↦ cut_of_closed h.some hp⟩
  intro h
  have ho := isolated_mark (a := a) (m := (⊤ : Fin (n + 1))) ⟨x, hx⟩
  exact MarkedFibres.InfiniteBase.no_clopen x ⟨hx, ho⟩

end TopologyByExample.ChainAttachment
