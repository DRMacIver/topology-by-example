/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Holes
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A countable closed discrete decomposition

Split the new representatives according to closed sets covering the holes.
At finite heights a fixed height already suffices. In either case the tag
separates every point of a piece from the others.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


private abbrev Kind := Hole ⊕ ℕ × ℕ
private abbrev Piece := Option (ℕ × Kind)

private def selected (n : ℕ) : Kind → Set W
  | .inl i => {x | x (2 * n + 2) = ∞} ∩ trim n ⁻¹' hole i
  | .inr a => {x | x (2 * n + 2) = ↑(height a)}

private theorem closed_selected (n : ℕ) (b : Kind) : IsClosed (selected n b) := by
  cases b with
  | inl i =>
    exact (isClosed_eq (continuous_apply _) continuous_const).inter
      ((closed_hole i).preimage (continuous_trim n))
  | inr a => exact isClosed_eq (continuous_apply _) continuous_const

private def recover (n : ℕ) (z : Data) : Kind → W
  | .inl _ => visitor n z
  | .inr a => step n z a.1

private theorem exists_recover {n : ℕ} {b : Kind} {x : W}
    (hx : x ∈ level (n + 1)) (hs : x ∈ selected n b) :
    ∃ z, x (2 * n + 1) = ↑(code z) ∧ x = recover n z b := by
  rcases level_succ.mp hx with h | ⟨z, -, h⟩
  · rcases b with i | a
    · have hi : trim n x ∈ hole i := hs.2
      rw [trim, node_restore (level_support _ h)] at hi
      exact (out_hole hi (level_le _ h)).elim
    · have he : x (2 * n + 2) = ↑(height a) := hs
      rw [level_support _ h _ (by omega)] at he
      simp at he
  refine ⟨z, tag_block h, ?_⟩
  rcases b with i | a
  · have he : x (2 * n + 2) = ∞ := hs.1
    rcases h with rfl | ⟨j, rfl⟩
    · rfl
    simp [step] at he
  · have he : x (2 * n + 2) = ↑(height a) := hs
    rcases h with rfl | ⟨j, rfl⟩
    · simp [visitor] at he
    have ha := height.injective (OnePoint.coe_injective ((node_height _ _ _ _).symm.trans he))
    rw [← ha]
    rfl

private def row : Piece → Set W
  | none => support 0
  | some (n, b) => support (n + 1) ∩ selected n b

private theorem closed_row (i : Piece) : IsClosed (row i) := by
  rcases i with _ | ⟨n, b⟩
  · exact closed_support _
  exact (closed_support _).inter (closed_selected _ _)

private theorem covers {x : W} (hx : x ∈ points) : ∃ i, x ∈ row i := by
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  induction n with
  | zero => exact ⟨none, level_support _ hn⟩
  | succ n ih =>
    have h := level_support _ hn
    rcases level_succ.mp hn with h' | ⟨z, hz, h'⟩
    · exact ih h'
    rcases h' with rfl | ⟨j, rfl⟩
    · have hm : z.1 ∈ closure (level n) := mem_closure_of_tendsto hz.2.2 (.of_forall hz.2.1)
      obtain ⟨i, hi⟩ := in_hole hm hz.1
      refine ⟨some (n, .inl i), h, node_height _ _ _ _, ?_⟩
      change trim n (visitor n z) ∈ hole i
      rw [trim, visitor, node_node, node_restore
        (closure_minimal (level_support _) (closed_support _) hm)]
      exact hi
    exact ⟨some (n, .inr (j, z.2.2.1 j)), h, node_height _ _ _ _⟩

private theorem isolate {x : W} {i : Piece} (hx : x ∈ points) (hr : x ∈ row i) :
    ∃ (j : ℕ) (d : D), x j = ↑d ∧ ∀ y ∈ points, y ∈ row i → y j = ↑d → y = x := by
  rcases i with _ | ⟨n, b⟩
  · obtain ⟨d, rfl⟩ := cut (n := 0) ▸ (show x ∈ points ∩ support 0 from ⟨hx, hr⟩)
    refine ⟨0, d, by simp [letter], fun y hy hr' he ↦ ?_⟩
    obtain ⟨e, rfl⟩ := cut (n := 0) ▸ (show y ∈ points ∩ support 0 from ⟨hy, hr'⟩)
    simpa [letter] using congrArg letter (show e = d from by simpa [letter] using he)
  · obtain ⟨z, hz, hzx⟩ :=
      exists_recover (n := n) (b := b) (cut ▸ ⟨hx, hr.1⟩) hr.2
    refine ⟨_, _, hz, fun y hy hr' he ↦ ?_⟩
    obtain ⟨v, hv, hvy⟩ :=
      exists_recover (n := n) (b := b) (cut ▸ ⟨hy, hr'.1⟩) hr'.2
    rw [hvy, hzx, code.injective (OnePoint.coe_injective (hv.symm.trans he))]

theorem sigma_pieces {Y : Type} [TopologicalSpace Y] {f : Y → W}
    (hf : Continuous f) (hi : Injective f) (hs : ∀ y, f y ∈ points) :
    ArhangelskiiTkachenkoGroups2.IsStronglySigmaDiscreteSpace Y := by
  obtain ⟨g, hg⟩ := exists_surjective_nat Piece
  refine ⟨fun n ↦ f ⁻¹' row (g n), eq_univ_of_forall fun y ↦ ?_, fun n ↦
    ⟨(closed_row _).preimage hf, isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ?_⟩⟩
  · obtain ⟨i, hi⟩ := covers (hs y)
    obtain ⟨n, rfl⟩ := hg i
    exact mem_iUnion.mpr ⟨n, hi⟩
  obtain ⟨j, d, hd, he⟩ := isolate (hs y) (i := g n) hy
  refine ⟨_, (open_letter d).preimage ((continuous_apply j).comp hf), ?_⟩
  exact eq_singleton_iff_unique_mem.mpr
    ⟨⟨hd, hy⟩, fun z hz ↦ hi (he _ (hs z) hz.2 hz.1)⟩

end

end TopologyByExample.OpenProblems.Resolved.Visitors
