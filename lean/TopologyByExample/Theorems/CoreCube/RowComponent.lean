/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows

/-!
# Recognising clopen copies of individual rows

If a homeomorphism fixing the base sends a row root into a closed
attachment, it sends the entire row there. Its image is closed. It is
also open in that attachment because adjoining an initial segment of
one row to an open neighbourhood of the entire base preserves openness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube

/-- A clopen copy of the row branching at height `k`, with all its
initial segments open and its prescribed specialization relations. -/
structure RowComponent (X : Type) [TopologicalSpace X] (k : ℕ) where
  /-- The labelled points of the copy. -/
  point : Option ℕ ↪ X
  /-- The whole row is closed in the ambient space. -/
  closed : IsClosed (range point)
  /-- Every prescribed specialization holds in the copy. -/
  spec : ∀ i j, Below k i j → point i ⤳ point j
  /-- All lower sets give ambient open sets. -/
  open_lower : ∀ U : Set (Option ℕ), (∀ i j, Below k i j → j ∈ U → i ∈ U) →
    IsOpen (point '' U)

/-- The copy forms a clopen set. -/
theorem RowComponent.isClopen {X : Type} [TopologicalSpace X] {k : ℕ} (R : RowComponent X k) :
    IsClopen (range R.point) :=
  ⟨R.closed, by simpa only [image_univ] using R.open_lower univ (fun _ _ _ _ ↦ trivial)⟩

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem open_adjoin_row {V : Set (Space A S T)} (hv : IsOpen V)
    (hb : ∀ b, base b ∈ V) (r : A.Index) (U : Set (Option ℕ))
    (hl : ∀ i j, Below (A.code r) i j → j ∈ U → i ∈ U) :
    IsOpen (V ∪ row r '' U) := by
  have h := open_iff.mp hv
  refine open_iff.mpr ⟨?_, ?_, ?_, fun x _ ↦ Or.inl (hb _), ?_, ?_⟩
  · rw [show base ⁻¹' (V ∪ row r '' U) = univ from eq_univ_of_forall fun b ↦ Or.inl (hb b)]
    exact isOpen_univ
  · convert h.first using 1
    ext
    simp
  · convert h.second using 1
    ext
    simp
  · rintro s i j hij (hj | ⟨k, hk, he⟩)
    · exact Or.inl (h.lower _ _ _ hij hj)
    obtain ⟨rfl, rfl⟩ := row.inj he
    exact Or.inr (mem_image_of_mem _ (hl _ _ hij hk))
  · intro b _
    obtain ⟨W, hw, hm, n, hn⟩ := h.tails b (hb b)
    exact ⟨W, hw, hm, n, fun d hd h₁ h₂ j hj i ↦ Or.inl (hn d hd h₁ h₂ j hj i)⟩

/-- A root mapped into a closed attachment determines a clopen copy of its
entire labelled row in the attachment. -/
theorem component_of_root_image {X : Type} [TopologicalSpace X] {f : X → Space A S T}
    (hf : IsClosedEmbedding f) (hn : ∀ b, base b ∉ range f)
    (e : Space A S T ≃ₜ Space A S T) (hb : ∀ b, e (base b) = base b) {r : A.Index}
    (hr : e (row r (some 0)) ∈ range f) : Nonempty (RowComponent X (A.code r)) := by
  have hm (i : Option ℕ) : e (row r i) ∈ range f := by
    have h : (row r (some 0) : Space A S T) ⤳ row r i :=
      row_specializes.mpr (by cases i <;> exact Nat.zero_le _)
    exact (h.map e.continuous).mem_closed hf.isClosed_range hr
  choose g hg using hm
  have hinj : Injective g := by
    intro i j he
    exact (row.inj (e.injective ((hg i).symm.trans ((congrArg f he).trans (hg j))))).2
  let k : X → Space A S T := e.symm ∘ f
  have hk := e.symm.continuous.comp hf.continuous
  have he (i : Option ℕ) (x : X) : g i = x ↔ row r i = k x := by
    rw [← hf.injective.eq_iff, hg]
    exact e.eq_symm_apply.symm
  refine ⟨⟨⟨g, hinj⟩, ?_, ?_, ?_⟩⟩
  · have hh : range g = k ⁻¹' range (row r) := by
      ext x
      exact exists_congr fun i ↦ he i x
    exact hh.symm ▸ (closed_row r).preimage hk
  · intro i j hij
    apply hf.isInducing.specializes_iff.mp
    change f (g i) ⤳ f (g j)
    rw [hg, hg]
    exact (row_specializes.mpr hij).map e.continuous
  · intro U hl
    have hb' (b : A.B) : base b ∈ (e ⁻¹' range f)ᶜ := by
      change e (base b) ∉ range f
      rw [hb]
      exact hn _
    have ho := open_adjoin_row (hf.isClosed_range.preimage e.continuous).isOpen_compl
      hb' r U hl
    have hh : g '' U = k ⁻¹' ((e ⁻¹' range f)ᶜ ∪ row r '' U) := by
      ext x
      have hm : k x ∈ e ⁻¹' range f := by
        change e (e.symm (f x)) ∈ range f
        rw [e.apply_symm_apply]
        exact mem_range_self x
      rw [mem_preimage, mem_union, mem_compl_iff, or_iff_right (not_not.mpr hm)]
      exact exists_congr fun i ↦ and_congr_right fun _ ↦ he i x
    exact hh.symm ▸ ho.preimage hk

end Space

end TopologyByExample.CoreCube
