/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiHClosedCutPoints
import TopologyByExample.Theorems.SparseTwin083

/-!
# Nested closed sets and disjoint bands

The closed sides obtained from cuts form a chain with empty intersection
whose strict inclusions are interior inclusions. Maximal disjoint families
of open bands with a prescribed property inherit cofinality along the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A nonempty chain of closed sets with nonempty interiors, nested
strictly inside one another and with empty intersection. -/
structure NestedSides (X : Type*) [TopologicalSpace X] where
  /-- The closed sides. -/
  sides : Set (Set X)
  /-- Any two sides are comparable. -/
  chain : IsChain (· ⊆ ·) sides
  /-- There is at least one side. -/
  inhabited : sides.Nonempty
  /-- Each side is closed and has nonempty interior. -/
  closed : ∀ F ∈ sides, IsClosed F ∧ (interior F).Nonempty
  /-- Strictly smaller sides lie in the interior. -/
  inside : ∀ F ∈ sides, ∀ G ∈ sides, F ⊂ G → F ⊆ interior G
  /-- No point belongs to all sides. -/
  empty : ⋂₀ sides = ∅

variable {X : Type*} [TopologicalSpace X]

/-- Every cut-point space has nested closed sides. -/
theorem CutPointSpace.nestedSides [CutPointSpace X] : Nonempty (NestedSides X) := by
  obtain ⟨c, hc, hn, hf, hi, he⟩ := ForbiddenTriples.cutPointSpace_chain (X := X)
  exact ⟨c, hc, hn, hf, hi, he⟩

namespace NestedSides

variable (s : NestedSides X)

/-- Some side omits any given point. -/
theorem misses (x : X) : ∃ F ∈ s.sides, x ∉ F := by
  by_contra! h
  exact notMem_empty x (s.empty ▸ mem_sInter.mpr h)

/-- The chain has no smallest member. -/
theorem smaller (F : Set X) (hF : F ∈ s.sides) : ∃ G ∈ s.sides, G ⊂ F := by
  obtain ⟨x, hx⟩ := (s.closed _ hF).2
  obtain ⟨G, hg, hxg⟩ := s.misses x
  have hn : ¬ F ⊆ G := fun h ↦ hxg (h (interior_subset hx))
  exact ⟨G, hg, (s.chain.total hg hF).resolve_right hn, hn⟩

/-- A descending sequence can be chosen below prescribed sides. -/
theorem descending (A : ℕ → s.sides) :
    ∃ F : ℕ → Set X, (∀ n, F n ∈ s.sides) ∧ (∀ n, F (n + 1) ⊂ F n) ∧
      ∀ n, F (n + 1) ⊆ (A n).val := by
  have next (n : ℕ) (i : s.sides) : ∃ j : s.sides,
      j.val ⊂ i.val ∧ j.val ⊆ (A n).val := by
    rcases s.chain.total i.property (A n).property with h | h
    · obtain ⟨j, hj, hs⟩ := s.smaller _ i.property
      exact ⟨⟨j, hj⟩, hs, hs.1.trans h⟩
    obtain ⟨j, hj, hs⟩ := s.smaller _ (A n).property
    exact ⟨⟨j, hj⟩, ⟨hs.1.trans h, fun he ↦ hs.2 (h.trans he)⟩, hs.1⟩
  choose g hg hg' using next
  let u : ℕ → s.sides := Nat.rec (A 0) g
  exact ⟨fun n ↦ (u n).val, fun n ↦ (u n).property, fun n ↦ hg n (u n),
    fun n ↦ hg' n (u n)⟩

/-- Any property realised by bands inside every side is realised by
pairwise disjoint bands inside every side. -/
theorem bands (P : Set X → Prop)
    (far : ∀ F ∈ s.sides, ∃ G ∈ s.sides, P (interior F \ G)) :
    ∃ M : Set (Set X), M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ (∃ F ∈ s.sides, Disjoint U F) ∧ P U) ∧
      ∀ F ∈ s.sides, ∃ U ∈ M, U ⊆ F := by
  classical
  let good := {U : Set X | (∃ F ∈ s.sides, ∃ G ∈ s.sides, U = interior F \ G) ∧ P U}
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily good
  have bounded (U : Set X) (hu : U ∈ M) : IsOpen U ∧ ∃ F ∈ s.sides, Disjoint U F := by
    obtain ⟨A, -, B, hb, rfl⟩ := (hm hu).1
    exact ⟨isOpen_interior.sdiff (s.closed B hb).1, B, hb, disjoint_sdiff_left⟩
  refine ⟨M, hd, fun U hu ↦ ⟨(bounded U hu).1, (bounded U hu).2, (hm hu).2⟩, fun F hF ↦ ?_⟩
  by_contra! hnone
  obtain ⟨G, hg, hgf⟩ := s.smaller F hF
  obtain ⟨z, hzf, hzg⟩ := exists_of_ssubset hgf
  have hit (K : Set X) (hk : K ∈ s.sides) (hkg : K ⊆ G) : ∃ U ∈ M, (U ∩ K).Nonempty := by
    obtain ⟨H, hh, hp⟩ := far K hk
    have hv : interior K \ H ∈ good := ⟨⟨K, hk, H, hh, rfl⟩, hp⟩
    by_contra! hmiss
    have hvk : interior K \ H ⊆ K := sdiff_subset.trans interior_subset
    have hm' := hmax _ hv fun U hu ↦ disjoint_left.mpr fun y hy hyu ↦
      eq_empty_iff_forall_notMem.mp (hmiss U hu) y ⟨hyu, hvk hy⟩
    exact hnone _ hm' ((hvk.trans hkg).trans hgf.1)
  have crosses (U : Set X) (hu : U ∈ M) (hint : (U ∩ G).Nonempty) : z ∈ U := by
    have hnf := hnone U hu
    obtain ⟨A, ha, B, hb, rfl⟩ := (hm hu).1
    have hfa : F ⊂ A := by
      have hna : ¬ A ⊆ F := fun h ↦ hnf ((sdiff_subset.trans interior_subset).trans h)
      exact ⟨(s.chain.total hF ha).resolve_right hna, hna⟩
    obtain ⟨y, hy, hyg⟩ := hint
    have hbg := (s.chain.total hb hg).resolve_right fun h ↦ hy.2 (h hyg)
    exact ⟨s.inside F hF A ha hfa hzf, fun hz ↦ hzg (hbg hz)⟩
  obtain ⟨U, hu, hint⟩ := hit G hg Subset.rfl
  obtain ⟨L, hl, hdj⟩ := (bounded _ hu).2
  have hlg := (s.chain.total hl hg).resolve_right fun h ↦
    disjoint_left.mp hdj hint.choose_spec.1 (h hint.choose_spec.2)
  obtain ⟨V, hv, y, hyv, hyl⟩ := hit L hl hlg
  have hne : U ≠ V := fun h ↦ disjoint_left.mp hdj (h.symm ▸ hyv) hyl
  exact disjoint_left.mp (hd hu hv hne) (crosses _ hu hint) (crosses _ hv ⟨y, hyv, hlg hyl⟩)

end NestedSides

end TopologyByExample
