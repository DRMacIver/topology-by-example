/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# Fixed points on a compact tree of pseudo-arcs

Let a continuous self-map be given. Inductively find a point equal to its image
truncated to the first n coordinates. If the next coordinate of the image is the
basepoint, the same point works for the next stage. Otherwise the image at that
stage lies on the newly attached piece, and the old point is its attachment point.
Restrict the map to that piece and project onto its varying coordinate. This self-map
of the factor moves the basepoint, so a fixed point of the factor map has an active
coordinate and gives the required point at the next stage.

The closed sets of points agreeing with their images on the first n coordinates
are therefore nonempty and nested. Compactness gives a fixed point. This applies
to the rigid tree because the pseudo-arc has the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RigidPseudoArcTree

variable {P : Type*} [TopologicalSpace P] {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

local notation "T" => Attached o parent attachment

omit [TopologicalSpace P] in
private theorem trunc_succ_of_active (hp : ∀ n ≠ 0, parent n < n)
    (ha : ∀ n ≠ 0, attachment n ≠ o) (x : T) (n : ℕ) (hn : x.val n ≠ o) :
    trunc hp (n + 1) x = stagePiece hp o attachment n (x.val n) := by
  have hv : (trunc hp (n + 1) x).val n = x.val n := by simp [trunc]
  exact (eq_stagePiece_of_active hp ha (trunc_mem_finiteStage hp (n + 1) x)
    (hv ▸ hn)).trans (congrArg (stagePiece hp o attachment n) hv)

private theorem exists_fixed_trunc [FixedPointProperty P] (hp : ∀ n ≠ 0, parent n < n)
    (ha : ∀ n ≠ 0, attachment n ≠ o) (f : T → T) (hf : Continuous f) (n : ℕ) :
    ∃ x, trunc hp n (f x) = x := by
  induction n with
  | zero =>
    refine ⟨⟨fun _ ↦ o, fun _ _ ↦ Or.inl rfl, fun _ _ _ _ _ _ ↦ Or.inl rfl⟩, ?_⟩
    exact Subtype.ext (funext fun i ↦ by simp [trunc])
  | succ n ih =>
    obtain ⟨x, hx⟩ := ih
    by_cases hn : (f x).val n = o
    · refine ⟨x, Eq.trans ?_ hx⟩
      apply Subtype.ext
      funext i
      by_cases hi : i = n
      · simp [trunc, hi, hn]
      · simp [trunc, le_iff_lt_or_eq, hi]
    have hx' : stagePiece hp o attachment n o = x := by
      rw [← trunc_stagePiece hp n ((f x).val n), ← trunc_succ_of_active hp ha (f x) n hn,
        trunc_trunc hp (Nat.le_succ n), hx]
    let g (u : P) := (f (stagePiece hp o attachment n u)).val n
    have hg : Continuous g := (continuous_apply n).comp
      (continuous_subtypeVal.comp (hf.comp (continuous_stagePiece hp n)))
    obtain ⟨u, hu⟩ := FixedPointProperty.out g hg
    have hne : u ≠ o := by
      rintro rfl
      exact hn (by simpa only [g, hx'] using hu)
    exact ⟨stagePiece hp o attachment n u,
      (trunc_succ_of_active hp ha _ n (fun he ↦ hne (hu.symm.trans he))).trans
        (congrArg (stagePiece hp o attachment n) hu)⟩

/-- A tree of copies of a compact Hausdorff space with the fixed-point property,
attached away from the basepoint, has the fixed-point property. -/
theorem fixedPointProperty_attached [T2Space P] [CompactSpace P] [FixedPointProperty P]
    (hp : ∀ n ≠ 0, parent n < n) (ha : ∀ n ≠ 0, attachment n ≠ o) :
    FixedPointProperty T := by
  let := compactSpace_attached o parent attachment
  refine ⟨fun f hf ↦ ?_⟩
  let A (n : ℕ) : Set T := {x | trunc hp n (f x) = trunc hp n x}
  have closed (n : ℕ) : IsClosed (A n) :=
    isClosed_eq ((continuous_trunc hp n).comp hf) (continuous_trunc hp n)
  have nested (n : ℕ) : A (n + 1) ⊆ A n := by
    intro x hx
    change trunc hp n (f x) = trunc hp n x
    have h := congrArg (trunc hp n) (show trunc hp (n + 1) (f x) = trunc hp (n + 1) x from hx)
    simpa only [trunc_trunc hp (Nat.le_succ n)] using h
  have ne (n : ℕ) : (A n).Nonempty := by
    obtain ⟨x, hx⟩ := exists_fixed_trunc hp ha f hf n
    exact ⟨x, hx.trans (trunc_eq_self hp (hx ▸ trunc_mem_finiteStage hp n (f x))).symm⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    A nested ne (closed 0).isCompact closed
  exact ⟨x, tendsto_nhds_unique (tendsto_trunc hp (f x))
    ((tendsto_trunc hp x).congr fun n ↦ (mem_iInter.mp hx n).symm)⟩

/-- Every continuous self-map of the rigid tree of pseudo-arcs has a fixed point. -/
theorem Schedule.fixedPoint : FixedPointProperty Schedule.Space := by
  let := PolishSpaces.pseudoArc_fixedPointProperty
  exact fixedPointProperty_attached Schedule.parent_lt fun n _ ↦ Schedule.attachment_ne_base n

end TopologyByExample.RigidPseudoArcTree
