/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Restriction of an internal relation to a domain

Restricting an arbitrary graph discards non-pairs. This operation has a
first-order graph even when the domain varies in a comprehension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- Internal characterization of a relation restricted to A. -/
def Restriction (M : MembershipModel.{u}) (f A g : M.Domain) : Prop :=
  ∀ p, p ∈ g ↔ p ∈ f ∧ ∃ i ∈ A, ∃ x, M.Ordered i x p

derive_membership Restriction

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .separation]
  {A B C f g i x : M.Domain}

variable (M) in
/-- Keep the pairs in f whose first coordinate lies in A. -/
def restrictTo (f A : M.Domain) : M.Domain :=
  M.cut f fun p => ∃ i ∈ A, ∃ x, p = M.pair i x

theorem mem_restrict {p : M.Domain} :
    p ∈ M.restrictTo f A ↔ p ∈ f ∧ ∃ i ∈ A, ∃ x, p = M.pair i x := mem_cut

theorem restrictTo.graph_iff : M.Restriction f A g ↔ g = M.restrictTo f A := by
  unfold Restriction
  simp only [ordered_iff, ← mem_restrict]
  exact ⟨fun h => ext h, fun e _ => e ▸ Iff.rfl⟩

@[simp] theorem edge_restrict : M.Edge (M.restrictTo f A) i x ↔ i ∈ A ∧ M.Edge f i x := by
  rw [edge_iff, edge_iff, restrictTo, mem_cut]
  constructor
  · rintro ⟨h, j, hj, y, e⟩
    obtain ⟨rfl, rfl⟩ := pair_injective e
    exact ⟨hj, h⟩
  · exact fun ⟨hi, e⟩ => ⟨e, i, hi, x, rfl⟩

theorem restrict_restrict (h : A ⊆ B) :
    M.restrictTo (M.restrictTo f B) A = M.restrictTo f A := by
  apply ext
  intro p
  change p ∈ M.restrictTo (M.restrictTo f B) A ↔ p ∈ M.restrictTo f A
  simp only [mem_restrict]
  refine ⟨fun ⟨⟨e, _⟩, t⟩ => ⟨e, t⟩, ?_⟩
  rintro ⟨e, i, hi, x, rfl⟩
  exact ⟨⟨e, i, h _ hi, x, rfl⟩, i, hi, x, rfl⟩

theorem Maps.restrict (h : M.Maps B C f) (hs : A ⊆ B) : M.Maps A C (M.restrictTo f A) := by
  apply maps_iff.mpr
  refine ⟨?_, fun i hi => ?_, fun {_ _ _} _ _ _ e d => ?_⟩
  · intro p hp
    obtain ⟨e, i, hi, x, rfl⟩ := mem_cut.mp hp
    exact ⟨i, hi, x, h.target (edge_iff.mpr e), rfl⟩
  · obtain ⟨x, hx, e⟩ := h.total (hs _ hi)
    exact ⟨x, hx, edge_iff.mp (edge_restrict.mpr ⟨hi, e⟩)⟩
  · exact h.unique (edge_restrict.mp (edge_iff.mpr e)).2 (edge_restrict.mp (edge_iff.mpr d)).2

omit [M.Has .separation] in
theorem Maps.retarget (h : M.Maps A B f) (ht : ∀ i x, M.Edge f i x → x ∈ C) : M.Maps A C f := by
  apply maps_iff.mpr
  refine ⟨?_, fun i hi => ?_, fun {_ _ _} _ _ _ e d => h.unique (edge_iff.mpr e) (edge_iff.mpr d)⟩
  · intro p hp
    obtain ⟨i, hi, x, _, rfl⟩ := (maps_iff.mp h).proper _ hp
    exact ⟨i, hi, x, ht i x (edge_iff.mpr hp), rfl⟩
  · obtain ⟨x, _, e⟩ := h.total hi
    exact ⟨x, ht i x e, edge_iff.mp e⟩

end TopologyByExample.Forcing.MembershipModel
