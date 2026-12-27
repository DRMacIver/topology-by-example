/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Left deletions from real neighbourhoods

At each point one may delete certain relatively closed sets on its
left. The axioms of the ideals ensure that intervals still have
points remaining and that increasing bi-Lipschitz matches lift to
homeomorphisms of the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

/-- Ideals of allowable deletions indexed by the distinguished point.
Their covariance is needed only for increasing maps with controlled
distortion. -/
structure Rule where
  /-- The test for smallness at a real point. -/
  small : ℝ → Set ℝ → Prop
  mono : ∀ {x F G}, F ⊆ G → small x G → small x F
  union : ∀ {x F G}, small x F → small x G → small x (F ∪ G)
  countable : ∀ {x F}, Set.Countable F → small x F
  proper : ∀ {x a}, a < x → ¬small x (Ioo a x)
  transport : ∀ {x F}, small x F → ∀ h : ℝ ≃ₜ ℝ, StrictMono h → LipschitzWith 2 h →
    LipschitzWith 2 h.symm → small (h x) (h '' F)

/-- One copy of the real line per rule. -/
@[ext]
structure Line (I : Rule) where
  /-- The underlying real coordinate. -/
  val : ℝ

variable {I : Rule}

/-- An allowed deletion below a point, relatively closed on its left. -/
structure Hole (I : Rule) (x : ℝ) (F : Set ℝ) : Prop where
  small : I.small x F
  left : F ⊆ Iio x
  closed : IsClosed (insert x F)

theorem Hole.avoids {x : ℝ} {F : Set ℝ} (h : Hole I x F) : x ∉ F :=
  fun hx ↦ lt_irrefl x (h.left hx)

theorem Hole.empty (I : Rule) (x : ℝ) : Hole I x ∅ :=
  ⟨I.countable countable_empty, empty_subset _, ((finite_empty).insert x).isClosed⟩

theorem Hole.union {x : ℝ} {F G : Set ℝ} (hf : Hole I x F) (hg : Hole I x G) :
    Hole I x (F ∪ G) := by
  refine ⟨I.union hf.small hg.small, union_subset hf.left hg.left, ?_⟩
  rw [show insert x (F ∪ G) = insert x F ∪ insert x G by ext; simp; tauto]
  exact hf.closed.union hg.closed

namespace Line

/-- The coordinate bijection onto the ordinary real line. -/
def coord (I : Rule) : Line I ≃ ℝ :=
  ⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance (I : Rule) : TopologicalSpace (Line I) where
  IsOpen U := ∀ x ∈ U, ∃ O : Set ℝ, IsOpen O ∧ x.val ∈ O ∧
    ∃ F : Set ℝ, Hole I x.val F ∧ val ⁻¹' (O \ F) ⊆ U
  isOpen_univ := fun x _ ↦
    ⟨univ, isOpen_univ, mem_univ _, ∅, Hole.empty _ _, subset_univ _⟩
  isOpen_inter U W hu hw x hx := by
    obtain ⟨O, ho, hm, F, hf, hs⟩ := hu x hx.1
    obtain ⟨P, hp, hn, G, hg, ht⟩ := hw x hx.2
    refine ⟨O ∩ P, ho.inter hp, ⟨hm, hn⟩, F ∪ G, hf.union hg, ?_⟩
    rintro y ⟨⟨hy, hy'⟩, h⟩
    exact ⟨hs ⟨hy, fun hf' ↦ h (Or.inl hf')⟩, ht ⟨hy', fun hg' ↦ h (Or.inr hg')⟩⟩
  isOpen_sUnion U hu x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨O, ho, hn, F, hf, hs⟩ := hu W hw x hm
    exact ⟨O, ho, hn, F, hf, hs.trans (subset_sUnion_of_mem hw)⟩

theorem open_iff {U : Set (Line I)} : IsOpen U ↔
    ∀ x ∈ U, ∃ O : Set ℝ, IsOpen O ∧ x.val ∈ O ∧
      ∃ F : Set ℝ, Hole I x.val F ∧ val ⁻¹' (O \ F) ⊆ U :=
  Iff.rfl

theorem continuous_val : Continuous (val : Line I → ℝ) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr fun x hx ↦ ?_
  exact ⟨U, hu, hx, ∅, Hole.empty _ _, preimage_mono sdiff_subset⟩

theorem basic {x : ℝ} {O F : Set ℝ} (ho : IsOpen O) (hf : Hole I x F) :
    IsOpen (val ⁻¹' (O \ F) : Set (Line I)) := by
  apply open_iff.mpr
  rintro y ⟨hy, hn⟩
  by_cases he : x = y.val
  · exact ⟨O, ho, hy, F, he ▸ hf, Subset.rfl⟩
  refine ⟨O \ insert x F, ho.sdiff hf.closed,
    ⟨hy, fun hm ↦ (mem_insert_iff.mp hm).elim (Ne.symm he) hn⟩, ∅, Hole.empty _ _, ?_⟩
  rintro z ⟨⟨hz, hs⟩, -⟩
  exact ⟨hz, fun h ↦ hs (mem_insert_of_mem _ h)⟩

end Line

end TopologyByExample.LeftDeletion
