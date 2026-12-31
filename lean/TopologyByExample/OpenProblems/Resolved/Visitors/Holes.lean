/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Stages
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# The missing points admit a countable closed cover

A limit point with a finite tag belongs to the associated compact block.
Missing points therefore arise either at the original point at infinity,
or at an infinite tag and a finite height.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


/-- Delete the coordinates added at stage n. -/
def trim (n : ℕ) (x : W) : W := node n x ∞ ∞

theorem continuous_trim (n : ℕ) : Continuous (trim n) :=
  (continuous_node n).comp (continuous_id.prodMk (continuous_const (y := ((∞ : A), (∞ : A)))))

theorem trim_level {n : ℕ} {x : W} (hx : x ∈ level (n + 1)) :
    trim n x ∈ closure (level n) := by
  rcases level_succ.mp hx with h | ⟨z, hz, h⟩
  · rw [trim, node_restore (level_support n h)]; exact subset_closure h
  have hm : z.1 ∈ closure (level n) := mem_closure_of_tendsto hz.2.2 (.of_forall hz.2.1)
  rcases h with rfl | ⟨j, rfl⟩
  · rw [trim, visitor, node_node, node_restore
      (closure_minimal (level_support _) (closed_support _) hm)]
    exact hm
  · rw [trim, step, node_node, node_restore (level_support _ (hz.2.1 j))]
    exact subset_closure (hz.2.1 j)

private theorem finite_tag {n : ℕ} {x : W} {d : D}
    (hx : x ∈ closure (level (n + 1))) (hd : x (2 * n + 1) = ↑d) : x ∈ level (n + 1) := by
  let U : Set W := {y | y (2 * n + 1) = ↑d}
  have ho : IsOpen U := (open_letter d).preimage
    (continuous_apply (A := fun _ : ℕ ↦ A) (2 * n + 1))
  have hh : x ∈ closure (U ∩ level (n + 1)) :=
    mem_closure_iff_nhds.mpr fun V hv ↦ by
      obtain ⟨y, ⟨hy, hyu⟩, hys⟩ :=
        mem_closure_iff_nhds.mp hx _ (inter_mem hv (ho.mem_nhds hd))
      exact ⟨y, hy, hyu, hys⟩
  have ex {y} (hy : y ∈ U ∩ level (n + 1)) :
      ∃ z, Good (level n) z ∧ y ∈ block n z ∧ code z = d := by
    rcases level_succ.mp hy.2 with h | ⟨z, hz, h⟩
    · exact (OnePoint.infty_ne_coe d ((level_tag h).symm.trans hy.1)).elim
    exact ⟨z, hz, h, OnePoint.coe_injective ((tag_block h).symm.trans hy.1)⟩
  obtain ⟨_, hy⟩ := closure_nonempty_iff.mp ⟨_, hh⟩
  obtain ⟨z, hz, -, he⟩ := ex hy
  refine level_succ.mpr (.inr ⟨z, hz, closure_minimal ?_ (closed_block n hz) hh⟩)
  intro y hy'
  obtain ⟨z', -, h, he'⟩ := ex hy'
  exact code.injective (he'.trans he.symm) ▸ h

/-- Indices for the closed pieces of the omitted set. -/
abbrev Hole := Option (ℕ × ℕ × ℕ)

/-- The point at infinity and the omitted finite-height limits. -/
def hole : Hole → Set W
  | none => {origin}
  | some (n, j, k) => support (n + 1) ∩ {x | x (2 * n + 1) = ∞} ∩
      {x | x (2 * n + 2) = ↑(height (j, k))}

theorem closed_hole (i : Hole) : IsClosed (hole i) := by
  rcases i with _ | ⟨n, j, k⟩
  · exact isClosed_singleton
  exact ((closed_support _).inter (isClosed_eq (continuous_apply _) continuous_const)).inter
    (isClosed_eq (continuous_apply _) continuous_const)

theorem out_hole {x : W} {i : Hole} (hx : x ∈ hole i) : x ∉ points := by
  rcases i with _ | ⟨n, j, k⟩
  · exact (show x = origin from hx).symm ▸ missing_origin
  intro h
  have hy : x ∈ level (n + 1) := cut ▸ (show _ ∈ points ∩ support (n + 1) from ⟨h, hx.1.1⟩)
  rcases level_succ.mp hy with h' | ⟨z, -, hz⟩
  · exact OnePoint.infty_ne_coe _ ((level_support _ h' (2 * n + 2) (by omega)).symm.trans hx.2)
  exact OnePoint.infty_ne_coe _ ((show x (2 * n + 1) = ∞ from hx.1.2).symm.trans (tag_block hz))

theorem in_hole {n : ℕ} {x : W} (hx : x ∈ closure (level n)) (hm : x ∉ level n) :
    ∃ i, x ∈ hole i := by
  induction n with
  | zero =>
    have hs := closure_minimal (level_support _) (closed_support _) hx
    have hz : x 0 = ∞ := by
      by_contra hn
      obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.mp hn
      apply hm
      refine ⟨d, ?_⟩
      funext i
      by_cases hi : i = 0
      · simpa [hi, letter] using hd
      simp [letter, hi, hs i (by omega)]
    exact ⟨none, show x = origin from funext fun i ↦ by
      rcases Nat.eq_zero_or_pos i with rfl | h
      · exact hz
      · exact hs i h⟩
  | succ n ih =>
    have ht : x (2 * n + 1) = ∞ := by
      by_contra hn
      obtain ⟨_, hd⟩ := OnePoint.ne_infty_iff_exists.mp hn
      exact hm (finite_tag hx hd.symm)
    by_cases hh : x (2 * n + 2) = ∞
    · have he : trim n x = x := by
        rw [trim, node, ← ht, update_eq_self, ht, ← hh, update_eq_self]
      apply ih _ (fun h ↦ hm (level_mono (Nat.le_succ _) h))
      rw [← he]
      exact closure_minimal (image_subset_iff.mpr (fun _ ↦ trim_level)) isClosed_closure
        (mem_closure_image (continuous_trim n).continuousAt hx)
    obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.mp hh
    have ho : IsOpen {y : W | y (2 * n + 2) = ↑d} :=
      (open_letter d).preimage (continuous_apply (A := fun _ : ℕ ↦ A) (2 * n + 2))
    obtain ⟨y, hy, hys⟩ := mem_closure_iff_nhds.mp hx _ (ho.mem_nhds hd.symm)
    have hy' : y (2 * n + 2) = x (2 * n + 2) := Eq.trans hy hd
    rcases level_succ.mp hys with h | ⟨z, -, h⟩
    · exact (hh (hy'.symm.trans (level_support _ h _ (by omega)))).elim
    rcases h with rfl | ⟨j, rfl⟩
    · exact (hh (hy'.symm.trans (node_height _ _ _ _))).elim
    exact ⟨some (n, j, z.2.2.1 j), ⟨closure_minimal (level_support _) (closed_support _) hx,
      ht⟩, hy'.symm.trans (node_height _ _ _ _)⟩


end

end TopologyByExample.OpenProblems.Resolved.Visitors
