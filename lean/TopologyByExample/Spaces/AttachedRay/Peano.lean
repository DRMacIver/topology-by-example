/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Higman
import TopologyByExample.Spaces.DyadicTelescope.Peano

/-!
# Proper surjections onto rays with CW attachments

Traverse each copy by a loop through its vertex, then follow the
spine to the vertex of the next copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.AttachedRay

private def along (A : Attachment) (n : ℕ) :
    Path (includeAt (vertex A) n (vertex A)) (includeAt (vertex A) (n + 1) (vertex A)) where
  toFun t := ⟨((n : ℝ) + t.val, vertex A), add_nonneg (Nat.cast_nonneg _) t.property.1,
    Or.inl rfl⟩
  continuous_toFun := by fun_prop
  source' := Subtype.ext (Prod.ext (add_zero _) rfl)
  target' := Subtype.ext (Prod.ext (Nat.cast_succ n).symm rfl)

/-- Any ray of compact path-connected CW attachments admits a proper
surjection from the closed half-line. -/
theorem proper_ray (A : Attachment) :
    ∃ f : C(Ici (0 : ℝ), ray A), IsProperMap f ∧ Surjective f := by
  have := CWComplexes.cw_locallyPathConnected (X := A.carrier)
  have := CWComplexes.cw_compact_metrizable (X := A.carrier)
  obtain ⟨loop, onto⟩ := Peano.onto_path (vertex A) (vertex A)
  let walk (n : ℕ) := (loop.map (includeAt (vertex A) n).continuous).trans (along A n)
  let h : C(ray A, ℝ) := ⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩
  refine Peano.proper_ray h (fun n ↦ (walk n).toContinuousMap)
    (fun n ↦ (walk n).target.trans (walk (n + 1)).source.symm) (fun x ↦ ?_) (fun n t ↦ ?_)
  · change ∃ n, x ∈ range (walk n)
    rcases x.property.2 with hx | ⟨n, hn⟩
    · let n := ⌊x.val.1⌋₊
      let t : I := ⟨x.val.1 - n, sub_nonneg.mpr (Nat.floor_le x.property.1),
        by dsimp [n]; linarith [Nat.lt_floor_add_one x.val.1]⟩
      refine ⟨n, ?_⟩
      unfold walk
      rw [Path.trans_range]
      refine Or.inr ⟨t, Subtype.ext (Prod.ext ?_ hx.symm)⟩
      change (n : ℝ) + (x.val.1 - n) = x.val.1
      abel
    · obtain ⟨t, ht⟩ := onto x.val.2
      refine ⟨n, ?_⟩
      unfold walk
      rw [Path.trans_range]
      exact Or.inl ⟨t, Subtype.ext (Prod.ext hn.symm ht)⟩
  · have hm : walk n t ∈ range (walk n) := mem_range_self t
    change (n : ℝ) ≤ (walk n t).val.1
    unfold walk at hm
    rw [Path.trans_range] at hm
    rcases hm with ⟨s, hs⟩ | ⟨s, hs⟩
    · rw [← hs]
      exact le_rfl
    · rw [← hs]
      exact le_add_of_nonneg_right s.property.1

/-- The half-line maps properly onto the ray of Higman complexes. -/
theorem higman_proper_ray :
    ∃ f : C(Ici (0 : ℝ), ray higman), IsProperMap f ∧ Surjective f :=
  proper_ray higman

end TopologyByExample.AttachedRay
