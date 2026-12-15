/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.ArcJoining

/-!
# `TBE-OP-11094`: an arc-connected space of second category that is not Baire

Let `S ⊆ ℝ²` be the closed lower half-plane together with the rays `{(q t, t) : t ≥ 0}` of
rational slope `q`. It is star-convex about the origin, hence arc connected. Its open lower
half-plane is an open subspace that is Polish, hence a Baire space, so `S` is not meagre. But the
open set of points of `S` with positive second coordinate is covered by the countably many closed
pieces `{(q t, t) : t ≥ 1/(n+1)}`, each nowhere dense in `S` since nearby rays approach it, so `S`
has a nonempty open meagre subset and is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11094

/-- The lower half-plane with the rays of rational slope through the origin. -/
def S : Set (ℝ × ℝ) := {p | p.2 ≤ 0 ∨ ∃ q : ℚ, p.1 = q * p.2}

/-- The set `S` is star-convex about the origin. -/
theorem starConvex_S : StarConvex ℝ 0 S := by
  intro p hp a b _ hb _
  simp only [smul_zero, zero_add]
  rcases hp with h | ⟨q, hq⟩
  · exact Or.inl (by simpa using mul_nonpos_of_nonneg_of_nonpos hb h)
  · exact Or.inr ⟨q, by simp [hq]; ring⟩

/-- `S` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace S
    := injectivelyPathConnectedSpace_of_starConvex starConvex_S

/-- The pieces of the rays above height `1/(n+1)`. -/
def piece (q : ℚ) (n : ℕ) : Set S := {x | x.val.1 = q * x.val.2 ∧ 1 / ((n : ℝ) + 1) ≤ x.val.2}

/-- The pieces are closed. -/
theorem isClosed_piece (q : ℚ) (n : ℕ) : IsClosed (piece q n) := by
  have h1 : Continuous fun x : S => x.val.1 := continuous_fst.comp continuous_subtypeVal
  have h2 : Continuous fun x : S => x.val.2 := continuous_snd.comp continuous_subtypeVal
  exact (isClosed_eq h1 (continuous_const.mul h2)).inter (isClosed_le continuous_const h2)

/-- The pieces are nowhere dense. -/
theorem isNowhereDense_piece (q : ℚ) (n : ℕ) : IsNowhereDense (piece q n) := by
  rw [(isClosed_piece q n).isNowhereDense_iff, interior_eq_empty_iff_dense_compl]
  refine fun w => ?_
  by_cases hw : w ∈ piece q n
  · have hpos : 0 < w.val.2 := lt_of_lt_of_le (by positivity) hw.2
    let u : ℕ → S := fun k => ⟨(((q + 1 / ((k : ℚ) + 1) : ℚ) : ℝ) * w.val.2, w.val.2),
      Or.inr ⟨q + 1 / ((k : ℚ) + 1), rfl⟩⟩
    have hu : Tendsto u atTop (𝓝 w) := by
      refine tendsto_subtype_rng.2 (Prod.tendsto_iff _ _ |>.2 ⟨?_, tendsto_const_nhds⟩)
      have h0 : Tendsto (fun k : ℕ => (q : ℝ) + 1 / ((k : ℝ) + 1)) atTop (𝓝 ((q : ℝ) + 0)) :=
        tendsto_const_nhds.add tendsto_one_div_add_atTop_nhds_zero_nat
      rw [add_zero] at h0
      have h1 := h0.mul_const w.val.2
      rw [← hw.1] at h1
      refine h1.congr fun k => ?_
      simp [u]
    refine mem_closure_of_tendsto hu (Eventually.of_forall fun k hk => ?_)
    have h := hk.1
    simp only [u] at h
    push_cast at h
    have : 1 / ((k : ℝ) + 1) * w.val.2 = 0 := by linarith
    have hk0 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
    exact (mul_pos hk0 hpos).ne' this
  · exact subset_closure hw

/-- The open set of points above the horizontal axis. -/
def upper : Set S := {x | 0 < x.val.2}

/-- The upper part is meagre. -/
theorem isMeagre_upper : IsMeagre upper := by
  refine (isMeagre_iUnion fun q : ℚ => isMeagre_iUnion fun n : ℕ =>
    (isNowhereDense_piece q n).isMeagre).mono fun x hx => ?_
  have hx' : 0 < x.val.2 := hx
  obtain ⟨q, hq⟩ := x.property.resolve_left (not_le.2 hx')
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx'
  exact mem_iUnion₂.2 ⟨q, n, hq, hn.le⟩

/-- `S` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace S := by
  intro _
  refine not_isMeagre_of_isOpen ?_ ?_ isMeagre_upper
  · exact isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)
  · exact ⟨⟨(0, 1), Or.inr ⟨0, by simp⟩⟩, by simp [upper]⟩

/-- The open lower half-plane. -/
def H : Set (ℝ × ℝ) := {p | p.2 < 0}

/-- The inclusion of the open lower half-plane into `S`. -/
def incl (p : H) : S := ⟨p.val, Or.inl (le_of_lt p.property)⟩

/-- The inclusion is continuous. -/
theorem continuous_incl : Continuous incl :=
  continuous_subtypeVal.subtype_mk _

/-- The inclusion is an open map. -/
theorem isOpenMap_incl : IsOpenMap incl := by
  intro U hU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  have hH : IsOpen H := isOpen_lt continuous_snd continuous_const
  have : incl '' (Subtype.val ⁻¹' W) = Subtype.val ⁻¹' (W ∩ H) := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨hp, p.property⟩
    · rintro ⟨hxW, hxH⟩
      exact ⟨⟨x.val, hxH⟩, hxW, rfl⟩
  rw [this]
  exact continuous_subtypeVal.isOpen_preimage _ (hW.inter hH)

/-- `S` is not meagre. -/
theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set S) := by
  intro h
  have hH : IsOpen H := isOpen_lt continuous_snd continuous_const
  have : PolishSpace H := hH.polishSpace
  have hm := h.preimage_of_isOpenMap continuous_incl isOpenMap_incl
  rw [preimage_univ] at hm
  exact not_isMeagre_of_isOpen isOpen_univ ⟨⟨(0, -1), by simp [H]⟩, mem_univ _⟩ hm

/-- `TBE-OP-11094` has a positive answer. -/
theorem curated100Frontier11094 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11094 :=
  ⟨S, inferInstance, (haveI := injectivelyPathConnectedSpace
    .of_injectivelyPathConnectedSpace), not_isMeagre_univ, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11094
