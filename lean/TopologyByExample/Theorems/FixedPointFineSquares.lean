/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Disjoint square covers and compact pieces

From arbitrarily fine finite covers by disjoint open squares, select
just the squares meeting a given compact subset. Their closures can
be kept inside any open neighbourhood of that subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

local notation "D" => (Fin 2 → ℝ)

/-- A planar set admits arbitrarily fine covers by finitely many
pairwise disjoint open squares of the same radius. -/
@[expose] def FineSquares (K : Set D) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ r : ℝ, 0 < r ∧ r < ε ∧ ∃ S : Set D, S.Finite ∧
    S.PairwiseDisjoint (fun p ↦ ball p r) ∧ ∀ x ∈ K, ∃ p ∈ S, x ∈ ball p r

variable {K L U : Set D}

theorem FineSquares.mono (hg : FineSquares K) (hs : L ⊆ K) : FineSquares L := by
  intro ε hε
  obtain ⟨r, hr, hr', S, hf, hd, hc⟩ := hg _ hε
  exact ⟨r, hr, hr', S, hf, hd, fun x hx ↦ hc x (hs hx)⟩

private theorem compact_in_square (hk : IsCompact K) {r : ℝ} {S : Set D}
    (hd : S.PairwiseDisjoint (fun p ↦ ball p r))
    (hc : ∀ x ∈ K, ∃ p ∈ S, x ∈ ball p r) {p : D} (hp : p ∈ S) :
    IsCompact (K ∩ ball p r) := by
  let W := ⋃ q ∈ S \ {p}, ball q r
  have hw : IsOpen W := isOpen_biUnion fun _ _ ↦ isOpen_ball
  have he : K ∩ ball p r = K ∩ Wᶜ := by
    ext x
    constructor
    · rintro ⟨hx, hx'⟩
      refine ⟨hx, fun h ↦ ?_⟩
      obtain ⟨q, hq, hqx⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd hq.1 hp hq.2) hqx hx'
    · rintro ⟨hx, hx'⟩
      obtain ⟨q, hq, hqx⟩ := hc x hx
      obtain rfl : q = p := by_contra fun h ↦ hx' (mem_iUnion₂.mpr ⟨q, ⟨hq, h⟩, hqx⟩)
      exact ⟨hx, hqx⟩
  rw [he]
  exact hk.inter_right hw.isClosed_compl

/-- Cover just a compact part by fine squares in the given region.
Each selected square meets the full set in a compact piece. -/
theorem FineSquares.inside (hg : FineSquares K) (hk : IsCompact K)
    (hl : IsCompact L) (hs : L ⊆ K) (ho : IsOpen U) (hu : L ⊆ U)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ r < ε ∧ ∃ S : Set D, S.Finite ∧
      S.PairwiseDisjoint (fun p ↦ ball p r) ∧
      (∀ x ∈ L, ∃ p ∈ S, x ∈ ball p r) ∧
      ∀ p ∈ S, closedBall p r ⊆ U ∧ IsCompact (K ∩ ball p r) := by
  obtain ⟨δ, hδ, hne⟩ := hl.exists_cthickening_subset_open ho hu
  obtain ⟨r, hr, hr', S, hf, hd, hc⟩ := hg _ (lt_min hε (half_pos hδ))
  let T := {p ∈ S | closedBall p r ⊆ U}
  have hsub : T ⊆ S := fun _ h ↦ h.1
  refine ⟨r, hr, (lt_min_iff.mp hr').1, T, hf.subset hsub,
    fun _ h _ h' ↦ hd h.1 h'.1, fun x hx ↦ ?_,
    fun _ h ↦ ⟨h.2, compact_in_square hk hd hc h.1⟩⟩
  obtain ⟨p, hp, hp'⟩ := hc x (hs hx)
  refine ⟨p, ⟨hp, fun y hy ↦ ?_⟩, hp'⟩
  exact hne (mem_cthickening_of_dist_le _ x _ _ hx
    (by linarith only [dist_triangle_right y x p, mem_ball.mp hp', mem_closedBall.mp hy,
      (lt_min_iff.mp hr').2]))

end TopologyByExample.FixedPointIndex
