/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Stages
public import TopologyByExample.Theorems.CountablyParacompactRelative

/-!
# Small point-countable covers by relatively compact opens

Index the nonempty members of a point-countable refinement by ω₁ using
a dense set and the fact that each of its points marks only countably
many members. Empty sets are allowed at unused indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

open DiamondMetaLindelof

/-- An open cover indexed by the countable ordinals. Each point belongs to at most
countably many sets at some level of a sequence of indexed refinements. -/
structure Cover (X : Type u) [TopologicalSpace X] where
  /-- The family of opens. -/
  v : Stage → Set X
  /-- All members are open. -/
  op : ∀ i, IsOpen (v i)
  /-- Each member has compact closure. -/
  compact : ∀ i, IsCompact (closure (v i))
  /-- The family covers the space. -/
  covers : ∀ x, ∃ i, x ∈ v i
  /-- In each refinement, the open sets with index `i` lie in the original `v i`. -/
  levels : ∃ U : ℕ → Stage → Set X, (∀ n i, IsOpen (U n i)) ∧ (∀ n i, U n i ⊆ v i) ∧
    (∀ n x, ∃ i, x ∈ U n i) ∧ ∀ x, ∃ n, {i | x ∈ U n i}.Countable

/-- A point-countable cover can be used at every level. -/
def Cover.ofPointCountable (v : Stage → Set X) (ho : ∀ i, IsOpen (v i))
    (hc : ∀ i, IsCompact (closure (v i))) (hu : ∀ x, ∃ i, x ∈ v i)
    (hp : ∀ x, {i | x ∈ v i}.Countable) : Cover X :=
  ⟨v, ho, hc, hu, fun _ ↦ v, fun _ ↦ ho, fun _ _ ↦ Subset.rfl, fun _ ↦ hu, fun x ↦ ⟨0, hp x⟩⟩

/-- Index a family of open sets with closures in compact sets by ω₁. -/
theorem cover_of_dense [hm : MetaLindelofSpace X] [hl : LocallyRelativelyCompactSpace X]
    {d : Stage → X} (hd : DenseRange d) : Nonempty (Cover X) := by
  let U := {u : Set X | IsOpen u ∧ IsCompact (closure u)}
  have hcov : ⋃₀ U = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, ho, hx, hc⟩ := hl.exists_isOpen_isCompact_closure x
    exact ⟨v, ⟨ho, hc⟩, hx⟩
  obtain ⟨V, hv, hp⟩ := hm.refineCover U (fun _ h ↦ h.1) hcov
  let I := {v ∈ V 0 | v.Nonempty}
  have hC (x : X) : {i : I | x ∈ i.val}.Countable := by
    have h₁ : {u ∈ V 0 | x ∈ u}.Countable := hp x
    have h₂ : {i : I | i.val ∈ V 0 ∧ x ∈ i.val}.Countable :=
      h₁.preimage (f := Subtype.val) Subtype.val_injective
    refine Set.Countable.mono ?_ h₂
    intro i hi
    exact And.intro i.property.1 hi
  choose r hr using fun i : I ↦ hd.exists_mem_open ((hv 0).isOpen i i.property.1) i.property.2
  obtain ⟨e⟩ := embed_of_countable_fibres r fun a ↦
    (hC (d a)).mono (show {i | r i = a} ⊆ _ from fun i hi ↦
      show d a ∈ i.val by rw [← show r i = a from hi]; exact hr i)
  let W (a : Stage) := ⋃ i : {i : I // e i = a}, i.val.val
  refine ⟨Cover.ofPointCountable W (fun a ↦ isOpen_iUnion fun i ↦
    (hv 0).isOpen _ i.val.property.1) (fun a ↦ ?_) (fun x ↦ ?_) (fun x ↦ ?_)⟩
  · by_cases ha : ∃ i, e i = a
    · obtain ⟨i, rfl⟩ := ha
      obtain ⟨u, hu, hs⟩ := (hv 0).refines i i.property.1
      refine hu.2.of_isClosed_subset isClosed_closure (closure_mono ?_)
      refine iUnion_subset fun j ↦ ?_
      rw [e.injective j.property]
      exact hs
    · have he : W a = ∅ := eq_empty_of_forall_notMem fun x hx ↦ by
        obtain ⟨i, -⟩ := mem_iUnion.mp hx
        exact ha ⟨i.val, i.property⟩
      simp [he]
  · obtain ⟨v, hv', hx⟩ := Refinements.member (hv 0).cover x
    let i : I := ⟨v, hv', x, hx⟩
    exact ⟨e i, mem_iUnion.mpr ⟨⟨i, rfl⟩, hx⟩⟩
  · refine ((hC x).image e).mono fun a ha ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp ha
    exact ⟨i.val, hi, i.property⟩

/-- The small density hypothesis provides a cover indexed by ω₁. -/
theorem cover_of_density [MetaLindelofSpace X] [LocallyRelativelyCompactSpace X]
    (h : AllGuesses) (hs : Cardinals.density X ≤ 𝔠) : Nonempty (Cover X) := by
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨Cover.ofPointCountable (fun _ ↦ ∅) (fun _ ↦ isOpen_empty) (fun _ ↦ by simp)
      (fun x ↦ he.elim x) (fun x ↦ he.elim x)⟩
  obtain ⟨D, hd, hd'⟩ := Cardinals.exists_dense_mk_le_density X
  have hch : (𝔠 : Cardinal.{u}) ≤ ℵ₁ := by
    simpa using lift_le_aleph_one.{0, u}.mpr (ch_of_guesses h)
  have : Nonempty D := hd.nonempty.to_subtype
  obtain ⟨e⟩ : Nonempty (D ↪ Stage) := by
    rw [← lift_mk_le', stages]
    simpa using hd'.trans (hs.trans hch)
  refine cover_of_dense (d := fun a ↦ (Function.invFun e a : D))
    (hd.mono fun x hx ↦ ⟨e ⟨x, hx⟩, ?_⟩)
  simp only [Function.leftInverse_invFun e.injective _]

end TopologyByExample.DiamondCovers
