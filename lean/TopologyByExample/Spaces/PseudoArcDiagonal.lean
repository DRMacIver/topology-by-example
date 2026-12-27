/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcFoldFamilies

/-!
# Idempotent binary operations on the pseudo-arc

Suppose a continuous binary operation fixes each diagonal point and,
at some such point, neither the row nor the column is constant. Choose
a local fold in a small region moved off itself by two suitable
translations. Applying the operation to pairs of near pairs gives a
nonvanishing field on the square of the diagonal component. Its two
coordinate sections have logarithms, so the product does too. On the
diagonal this contradicts the winding obstruction.

This proof uses the fold in Deklan Webster's formalization of the
pseudo-contraction obstruction of Illanes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PseudoArcConstruction

variable {f : Space × Space → Space}

private theorem LocalFold.log_operation {B : Set Space} {δ η : ℝ} (L : LocalFold B δ η)
    (hf : Continuous f) (hle : δ ≤ η) (hd : 0 < δ)
    (hs : ∀ x y : Space × Space, dist x y < δ → dist (f x) (f y) < η)
    {y z : Space} (hy : ∀ s ∈ B, ∀ t ∈ B, η ≤ dist (f (s, y)) t)
    (hz : ∀ s ∈ B, ∀ t ∈ B, η ≤ dist (f (z, s)) t) :
    HasContinuousLog (fun w : L.D => L.W (f (L.left w, L.left w)) (f (L.right w, L.right w))) := by
  let F (w : L.D × L.D) :=
    L.W (f (L.left w.1, L.left w.2)) (f (L.right w.1, L.right w.2))
  have hF : Continuous F := L.continuous_W
    (hf.comp ((L.continuous_left.comp continuous_fst).prodMk
      (L.continuous_left.comp continuous_snd)))
    (hf.comp ((L.continuous_right.comp continuous_fst).prodMk
      (L.continuous_right.comp continuous_snd)))
  have hn (w : L.D × L.D) : F w ≠ 0 := by
    apply L.W_ne hle
    apply hs
    rw [Prod.dist_eq]
    exact max_lt (L.dist_lt_M w.1.val) (L.dist_lt_M w.2.val)
  let d : L.D := ⟨L.diag L.p, L.diag_mem_D _⟩
  have h₁ : HasContinuousLog (fun w => F (d, w)) :=
    L.log_family hf hle (fun t x u h => hs _ _ (by rw [Prod.dist_eq, dist_self]; exact max_lt hd h))
      z hz L.p
  have h₂ : HasContinuousLog (fun w => F (w, d)) :=
    L.log_family (H := fun w => f (w.2, w.1)) (hf.comp continuous_swap) hle
      (fun t x u h => hs _ _ (by rw [Prod.dist_eq, dist_self]; exact max_lt h hd)) y hy L.p
  exact (HasContinuousLog.product hF hn d d h₁ h₂).comp (continuous_id.prodMk continuous_id)

/-- At every diagonal point, either the whole row or the whole column
of a continuous idempotent operation on the pseudo-arc is constant. -/
theorem row_or_column (hf : Continuous f) (hi : ∀ x, f (x, x) = x) (x : Space) :
    (∀ y, f (x, y) = x) ∨ ∀ z, f (z, x) = x := by
  by_contra! h
  obtain ⟨⟨y, hy⟩, z, hz⟩ := h
  have hr : Continuous (fun s => f (s, y)) := hf.comp (continuous_id.prodMk continuous_const)
  have hc : Continuous (fun s => f (z, s)) := hf.comp (continuous_const.prodMk continuous_id)
  obtain ⟨B, η, hη, hk, hcB, ⟨s, hs, t, ht, hd⟩, hm, hn⟩ := moving_continuum hr hc hy hz
  obtain ⟨ε, hε, hscale⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hf) η hη
  obtain ⟨L⟩ := LocalFold.exists_of_dist hk hcB hs ht hd (lt_min hε hη) (min_le_right _ _)
  refine L.not_log_D ?_
  simpa only [hi] using L.log_operation hf (min_le_right _ _) (lt_min hε hη)
    (fun _ _ h => hscale (h.trans_le (min_le_left _ _))) hm hn

/-- Every continuous idempotent binary operation on the pseudo-arc
is one of the two projections. -/
theorem operation_eq_projection (hf : Continuous f) (hi : ∀ x, f (x, x) = x) :
    (∀ x y, f (x, y) = x) ∨ (∀ x y, f (x, y) = y) := by
  by_cases h : ∀ x y, f (x, y) = x
  · exact Or.inl h
  push Not at h
  obtain ⟨a, b, hab⟩ := h
  have ha := (row_or_column hf hi a).resolve_left fun h => hab (h b)
  refine Or.inr fun x y => ?_
  rcases row_or_column hf hi y with hy | hy
  · have he : y = a := (hy a).symm.trans (ha y)
    rw [he]
    exact ha x
  exact hy x

/-- The only retractions of the pseudo-arc square onto its diagonal
repeat one of the input coordinates. -/
theorem diagonal_retraction {r : Space × Space → Space × Space} (hr : Continuous r)
    (hd : ∀ z, (r z).1 = (r z).2) (hi : ∀ x, r (x, x) = (x, x)) :
    (∀ x y, r (x, y) = (x, x)) ∨ (∀ x y, r (x, y) = (y, y)) := by
  rcases operation_eq_projection hr.fst (fun x => congrArg Prod.fst (hi x)) with h | h
  · exact Or.inl fun x y => Prod.ext (h x y) ((hd _).symm.trans (h x y))
  exact Or.inr fun x y => Prod.ext (h x y) ((hd _).symm.trans (h x y))

end TopologyByExample.PseudoArcConstruction
