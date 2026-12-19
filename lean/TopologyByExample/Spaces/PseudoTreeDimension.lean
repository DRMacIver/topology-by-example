/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Covering dimension of the rigid tree of pseudo-arcs

Each finite stage is a finite union of closed copies of the original continuum.
The truncations embed the full tree as a closed subspace of the inverse limit of
these stages. The closed sum theorem and the inverse limit bound therefore give
the same upper bound on covering dimension for the tree as for the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.RigidPseudoArcTree

section General

variable {P : Type*} {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}
  (hp : ∀ n ≠ 0, parent n < n) (ha : ∀ n ≠ 0, attachment n ≠ o)

private abbrev Stage (o : P) (parent : ℕ → ℕ) (attachment : ℕ → P) (n : ℕ) :=
  ↥(finiteStage (n + 1) : Set (Attached o parent attachment))

include hp ha

private theorem stage_cover {n : ℕ} {x : Attached o parent attachment}
    (hx : x ∈ finiteStage (n + 1)) :
    ∃ i ≤ n, x ∈ range (stagePiece hp o attachment i) := by
  induction n with
  | zero => exact ⟨0, le_rfl, (finiteStage_one_eq hp).subset hx⟩
  | succ n ih =>
    rw [finiteStage_succ_eq hp ha] at hx
    rcases hx with h | h
    · obtain ⟨i, hi, hx⟩ := ih h
      exact ⟨i, hi.trans (Nat.le_succ _), hx⟩
    · exact ⟨n + 1, le_rfl, h⟩

variable [TopologicalSpace P] [CompactSpace P] [T2Space P] {d : ℕ}

private theorem stage_dimension (hd : CoveringDimLe P d) (n : ℕ) :
    CoveringDimLe (Stage o parent attachment n) d := by
  have : CompactSpace (Attached o parent attachment) := compactSpace_attached _ _ _
  have : CompactSpace (Stage o parent attachment n) :=
    isCompact_iff_compactSpace.mp (isClosed_finiteStage (n + 1)).isCompact
  let f (i : ℕ) (t : P) : Stage o parent attachment n :=
    ⟨stagePiece hp o attachment (min i n) t,
      finiteStage_mono (Nat.succ_le_succ (min_le_right i n)) (stagePiece_mem hp _ t)⟩
  have hf (i : ℕ) : IsClosedEmbedding (f i) := by
    have hc : Continuous (f i) := (continuous_stagePiece hp _).subtype_mk _
    exact hc.isClosedEmbedding fun _ _ h ↦ stagePiece_injective hp _ (congrArg Subtype.val h)
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (fun i ↦ range (f i))
    (fun i ↦ (hf i).isClosed_range) ?_
    (fun i ↦ PolishSpaces.coveringDimLe_range (hf i).isEmbedding hd)
  apply eq_univ_of_forall
  intro x
  obtain ⟨i, hi, t, ht⟩ := stage_cover hp ha x.property
  refine mem_iUnion.mpr ⟨i, t, Subtype.ext ?_⟩
  change stagePiece hp o attachment (min i n) t = x.val
  rwa [min_eq_left hi]

/-- Attaching compact Hausdorff copies at nonbase points according to a rooted
tree preserves every finite upper bound on covering dimension. -/
public theorem coveringDimLe_attached (hd : CoveringDimLe P d) :
    CoveringDimLe (Attached o parent attachment) d := by
  have : CompactSpace (Attached o parent attachment) := compactSpace_attached _ _ _
  let Y := Stage o parent attachment
  have : ∀ n, CompactSpace (Y n) := fun n ↦
    isCompact_iff_compactSpace.mp (isClosed_finiteStage (n + 1)).isCompact
  let g (n : ℕ) : C(Attached o parent attachment, Y n) :=
    ⟨fun x ↦ ⟨trunc hp (n + 1) x, trunc_mem_finiteStage hp _ x⟩,
      (continuous_trunc hp _).subtype_mk _⟩
  let f (n : ℕ) : C(Y (n + 1), Y n) :=
    ⟨fun x ↦ g n x.val, (g n).continuous.comp continuous_subtypeVal⟩
  have h (n : ℕ) (x : Attached o parent attachment) : f n (g (n + 1) x) = g n x :=
    Subtype.ext (trunc_trunc hp (Nat.le_succ _) x)
  have hi : Function.Injective (lift f g h) := by
    intro x y hxy
    refine Subtype.ext (funext fun n ↦ ?_)
    have he : g n x = g n y := congrArg (projection f n) hxy
    have hn : (trunc hp (n + 1) x).val n = (trunc hp (n + 1) y).val n :=
      congrFun (congrArg Subtype.val (congrArg Subtype.val he)) n
    simpa only [trunc, Nat.lt_succ_self, ↓reduceIte] using hn
  exact PolishSpaces.coveringDimLe_of_isClosedEmbedding
    ((lift f g h).continuous.isClosedEmbedding hi)
    (PolishSpaces.sequentialInverseLimit_coveringDimLe f (stage_dimension hp ha hd))

end General

/-- The rigid tree of pseudo-arcs has covering dimension at most one. -/
public theorem Schedule.dimAtMostOne : DimAtMostOneSpace Schedule.Space :=
  ⟨coveringDimLe_attached Schedule.parent_lt (fun n _ ↦ Schedule.attachment_ne_base n)
    PolishSpaces.pseudoArc_dimAtMostOne.out⟩

end TopologyByExample.RigidPseudoArcTree
