/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The retracts for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal

universe u v

variable {X : Type u} [TopologicalSpace X] {I : Type v} {p : X → I}

namespace Rows

/-- A retract is represented by an endomorphism with range in the subspace
and fixing each point in it. -/
def Retract (S : Set X) : Prop :=
  ∃ r : ContinuousMap X X, (∀ x, r x ∈ S) ∧ EqOn r id S

/-- A set meeting as many rows as the whole space is a retract. -/
theorem retract (h : Rows p) {S : Set X} (hs : #(range p) ≤ #(p '' S)) : Retract S := by
  classical
  obtain ⟨e⟩ := hs
  choose a ha hb using (fun i : p '' S ↦ i.property : ∀ i : p '' S, ∃ x ∈ S, p x = i.val)
  let q := fun x ↦ a (e (rangeFactorization p x))
  let r := fun x ↦ if x ∈ S then x else q x
  have hr : Continuous r := by
    apply continuous_iff_isClosed.mpr
    intro C hc
    rcases (h.closed_iff _).mp hc with rfl | hf
    · simp
    let D := {i : range p | (e i).val ∈ p '' C}
    have hd : D.Finite := hf.preimage (Subtype.val_injective.comp e.injective).injOn
    apply h.closed
    refine (hf.union (hd.image Subtype.val)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    by_cases hx' : x ∈ S
    · exact Or.inl (mem_image_of_mem p (show x ∈ C from by simpa [r, hx'] using hx))
    · refine Or.inr ⟨rangeFactorization p x, ⟨q x, ?_, hb _⟩, rfl⟩
      simpa [r, hx'] using hx
  refine ⟨⟨r, hr⟩, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · change r x ∈ S
    by_cases hx : x ∈ S
    · simp [r, hx]
    · exact (show r x = _ from ite_eq_right hx).symm ▸ ha _
  exact ite_eq_left hx

private theorem infinite_labels (h : Rows p) (hi : (range p).Infinite) {S : Set X}
    (hn : S.Nontrivial) (hs : Retract S) : (p '' S).Infinite := by
  obtain ⟨r, hr, he⟩ := hs
  obtain ⟨x, hx, y, hy, hxy⟩ := hn
  intro hf
  have ht : ∀ A ⊆ S, (∃ z ∈ S, z ∉ A) → (p '' (r ⁻¹' A)).Finite := by
    rintro A ha ⟨z, hz, hnz⟩
    refine ((h.closed_iff _).mp ((h.closed (hf.subset (image_mono ha))).preimage
      r.continuous)).resolve_left (fun hu ↦ hnz ?_)
    have hz' : r z ∈ A := (show z ∈ r ⁻¹' A from hu.symm ▸ mem_univ z)
    rwa [show r z = z from he hz] at hz'
  have h₁ := ht {x} (singleton_subset_iff.mpr hx) ⟨y, hy, hxy.symm⟩
  have h₂ := ht (S \ {x}) sdiff_subset ⟨x, hx, fun hm ↦ hm.2 rfl⟩
  refine hi ((h₁.union h₂).subset ?_)
  rintro _ ⟨z, rfl⟩
  by_cases hz : r z = x
  · exact Or.inl ⟨z, hz, rfl⟩
  exact Or.inr ⟨z, ⟨hr z, hz⟩, rfl⟩

/-- A nonsingleton retract must meet as many rows as the whole space.
Each of its rows can account for only finitely many source rows. -/
theorem retract_iff (h : Rows p) (hi : (range p).Infinite) {S : Set X}
    (hn : S.Nontrivial) : Retract S ↔ #(range p) = #(p '' S) := by
  refine ⟨fun hs ↦ le_antisymm ?_ (mk_le_mk_of_subset (image_subset_range _ _)),
    fun he ↦ h.retract he.le⟩
  have hS := h.infinite_labels hi hn hs
  obtain ⟨r, hr, he⟩ := hs
  let F := fun i : p '' S ↦ p '' (r ⁻¹' (p ⁻¹' {i.val}))
  have hf : ∀ i, (F i).Finite := by
    intro i
    apply ((h.closed_iff _).mp ((h.row_closed i.val).preimage r.continuous)).resolve_left
    intro heq
    refine hS ((finite_singleton i.val).subset ?_)
    rintro _ ⟨x, hx, rfl⟩
    have hx' : p (r x) = i.val := (show x ∈ r ⁻¹' (p ⁻¹' {i.val}) by rw [heq]; trivial)
    rwa [show r x = x from he hx] at hx'
  have hcover : range p ⊆ ⋃ i, F i := by
    rintro _ ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨⟨_, mem_image_of_mem p (hr x)⟩, x, rfl, rfl⟩
  have := hS.to_subtype
  have hle : ℵ₀ ≤ #(p '' S) := aleph0_le_mk _
  refine (mk_le_mk_of_subset hcover).trans ((mk_iUnion_le F).trans ?_)
  refine le_trans (mul_le_mul_right (ciSup_le' fun i ↦ ?_) _) (mul_eq_self hle).le
  have := (hf i).countable.to_subtype
  exact mk_le_aleph0.trans hle

end Rows

end TopologyByExample.FiniteRows
