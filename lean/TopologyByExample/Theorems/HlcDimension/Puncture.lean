/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Quasi
public import TopologyByExample.Theorems.HlcDimension.Saturation
import Mathlib.Tactic.TypeStar

/-!
# Countable deletion and local cut points

A component in the remaining space has no local cut point outside
the protected set. Indeed, both sides of a punctured separation
would approach the point, and would still be connected through a
smaller basic neighborhood by stability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

/-- No point disconnects any connected open neighborhood. -/
def NoLocalCuts (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → IsConnected U → ∀ p, IsPreconnected (U \ {p})

private theorem both_approach [T1Space X] {p : X} (hc : IsConnected A) (hu : IsOpen U)
    (hv : IsOpen V) (h : A \ {p} ⊆ U ∪ V) (hm : (A \ {p} ∩ U).Nonempty)
    (hn : (A \ {p} ∩ V).Nonempty) (hd : ¬(A \ {p} ∩ (U ∩ V)).Nonempty) :
    p ∈ closure (A \ {p} ∩ U) := by
  by_contra hcl
  have hs : A ⊆ (closure (A \ {p} ∩ U))ᶜ ∪ (U \ {p}) := by
    intro z hz
    by_cases he : z = p
    · exact Or.inl (he.symm ▸ hcl)
    have hza : z ∈ A \ {p} := ⟨hz, he⟩
    rcases h hza with hz' | hz'
    · exact Or.inr ⟨hz', he⟩
    refine Or.inl fun hh ↦ ?_
    obtain ⟨y, hyv, hya, hyu⟩ := mem_closure_iff.mp hh V hv hz'
    exact hd ⟨y, hya, hyu, hyv⟩
  obtain ⟨y, hy, hyu⟩ := hm
  obtain ⟨z, hz, hzv⟩ := hn
  have hz' := (hs hz.1).resolve_right (fun hzu ↦ hd ⟨z, hz, hzu.1, hzv⟩)
  obtain ⟨w, hw, hwc, hwu, he⟩ := hc.2 _ _ isClosed_closure.isOpen_compl
    (hu.sdiff isClosed_singleton) hs ⟨z, hz.1, hz'⟩ ⟨y, hy.1, hyu, hy.2⟩
  exact hwc (subset_closure ⟨⟨hw, he⟩, hwu⟩)

/-- To rule out a cut, it suffices to connect every pair of surviving
points from a neighborhood of the potential cut. -/
theorem puncture_of_near [T1Space X] {p : X} (hc : IsConnected A)
    (ho : IsOpen B) (hp : p ∈ B) (hk : ∀ y ∈ A \ {p}, y ∈ B →
      ∀ z ∈ A \ {p}, z ∈ B → z ∈ connectedComponentIn (A \ {p}) y) :
    IsPreconnected (A \ {p}) := by
  intro U V hu hv h hm hn
  by_contra hd
  have hpu := both_approach hc hu hv h hm hn hd
  have hpv := both_approach hc hv hu (h.trans_eq (union_comm _ _)) hn hm
    (by rwa [inter_comm V U])
  obtain ⟨y, hyb, hy, hyu⟩ := mem_closure_iff.mp hpu _ ho hp
  obtain ⟨z, hzb, hz, hzv⟩ := mem_closure_iff.mp hpv _ ho hp
  obtain ⟨w, hw, hwu, hwv⟩ := isPreconnected_connectedComponentIn _ _ hu hv
    ((connectedComponentIn_subset (A \ {p}) y).trans h)
    ⟨y, mem_connectedComponentIn hy, hyu⟩ ⟨z, hk y hy hyb z hz hzb, hzv⟩
  exact hd ⟨w, connectedComponentIn_subset _ _ hw, hwu, hwv⟩

variable [T1Space X] [CompletelyNormalSpace X] [LocallyConnectedSpace X]
  [SecondCountableTopology X] {F D : Set X}

/-- Relative open connected sets in a remaining component cannot be
disconnected by deleting an unprotected point. -/
theorem Hereditary.stable_puncture (h : Hereditary X) (hd : D.Countable)
    (hf : Disjoint D F) (hs : ∀ W ∈ countableBasis X, Stable F D W)
    (ha : A = connectedComponentIn Dᶜ x ∩ U) (hu : IsOpen U) (hc : IsConnected A)
    {p : X} (hp : p ∈ A) (hpf : p ∉ F) : IsPreconnected (A \ {p}) := by
  subst A
  obtain ⟨W, hw, hpw, hwu⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hp.2 hu
  obtain ⟨Z, hz, hpz, hzw, hcz⟩ := h.shrink hc hp (isOpen_of_mem_countableBasis hw) hpw
  apply puncture_of_near hc hz hpz
  intro y hy hyz z hz' hzz
  let S := connectedComponentIn Dᶜ x
  let E := insert p D
  have hE : E.Countable := hd.insert p
  have hEF : Disjoint E F := disjoint_left.mpr fun _ ha' ↦
    ha'.elim (fun he ↦ he.symm ▸ hpf) fun he ↦ disjoint_left.mp hf he
  have hws : (S ∩ U) ∩ Z ⊆ W \ D := fun _ he ↦
    ⟨hzw he.2, connectedComponentIn_subset Dᶜ x he.1.1⟩
  have hy' : y ∈ W \ E := ⟨hzw hyz,
    fun hm ↦ hm.elim hy.2 (connectedComponentIn_subset Dᶜ x hy.1.1)⟩
  have hz'' : z ∈ W \ E := ⟨hzw hzz,
    fun hm ↦ hm.elim hz'.2 (connectedComponentIn_subset Dᶜ x hz'.1.1)⟩
  have hl := linked_of_preconnected hcz.2 hws ⟨hy.1, hyz⟩ ⟨hz'.1, hzz⟩
  have hm := h.component hy' hz''
    (hs W hw E hE hEF (subset_insert _ _) _ hy' _ hz'' hl)
  have hsub : connectedComponentIn (W \ E) y ⊆ S := by
    unfold S
    rw [connectedComponentIn_eq hy.1.1]
    exact isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn hy')
      (fun _ he hd' ↦ (connectedComponentIn_subset _ _ he).2 (Or.inr hd'))
  have hcap : connectedComponentIn (W \ E) y ⊆ (S ∩ U) \ {p} := fun _ he ↦
    ⟨⟨hsub he, hwu (connectedComponentIn_subset _ _ he).1⟩,
      fun h' ↦ (connectedComponentIn_subset _ _ he).2 (Or.inl h')⟩
  exact isPreconnected_connectedComponentIn.subset_connectedComponentIn
    (mem_connectedComponentIn hy') hcap hm

end TopologyByExample.HlcDimension
