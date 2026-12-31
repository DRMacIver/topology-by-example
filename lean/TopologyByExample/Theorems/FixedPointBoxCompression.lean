/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointTameBoxes
import TopologyByExample.Theorems.FixedPointDense
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas

/-!
# Compressing compact sets in disjoint chart boxes

A compact set in an open box fits in a smaller concentric box. A radial
change sends the smaller box into any given neighbourhood of the centre.
To reach a dense open set, first choose the parametrisation of the box
so that its centre belongs to that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {K U : Set X}
local notation "V" => Fin m → ℝ

/-- A compact set covered by disjoint open sets meets each in a compact set. -/
theorem compact_piece_of_disjoint_cover {ι : Type*} {W : ι → Set X} (hK : IsCompact K)
    (hw : ∀ i, IsOpen (W i)) (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (hc : K ⊆ ⋃ i, W i) (i : ι) : IsCompact (K ∩ W i) := by
  have he : K ∩ W i = K \ ⋃ j ∈ ({i} : Set ι)ᶜ, W j := by
    ext x
    constructor
    · rintro ⟨hx, hi⟩
      refine ⟨hx, fun h ↦ ?_⟩
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd j i hj) hxj hi
    · rintro ⟨hx, hn⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hc hx)
      obtain rfl : j = i := by_contra fun h ↦ hn (mem_iUnion₂.mpr ⟨j, h, hj⟩)
      exact ⟨hx, hj⟩
  rw [he]
  exact hK.inter_right (isOpen_biUnion fun j _ ↦ hw j).isClosed_compl

open BrownMonotone in
/-- A compactum in an open chart box can be moved into any neighbourhood of
the centre by a homeomorphism supported in that box. -/
theorem compress_chart_compact {e : V → X} (he : IsOpenEmbedding e)
    (hK : IsCompact K) (hs : K ⊆ e '' ball 0 1) (hU : IsOpen U) (hz : e 0 ∈ U) :
    ∃ ψ : X ≃ₜ X, (∀ x, x ∉ e '' ball 0 1 → ψ x = x) ∧ MapsTo ψ K U := by
  have hl : IsClosed (e ⁻¹' K) := hK.isClosed.preimage he.continuous
  have hsub : e ⁻¹' K ⊆ ball 0 1 := fun _ hx ↦ he.injective.mem_set_image.mp (hs hx)
  obtain ⟨b, ⟨hb, hb'⟩, hkb⟩ := exists_pos_lt_subset_ball one_pos hl hsub
  obtain ⟨a, ha, hsub'⟩ := Metric.isOpen_iff.mp (hU.preimage he.continuous) 0 hz
  obtain ⟨c, hc, hca⟩ := exists_between (lt_min one_pos ha)
  obtain ⟨hc', hca'⟩ := lt_min_iff.mp hca
  let σ := radialBend (E := V) 0 b c 1 le_rfl hb hb' hc hc'
  have hσ (x : V) (hx : x ∉ ball (0 : V) 1) : σ x = x :=
    radialBend_eq_of_le_norm 0 b c 1 le_rfl hb hb' hc hc'
      (not_lt.mp fun h ↦ hx (mem_ball_zero_iff.mpr h))
  obtain ⟨ψ, hψ, ho⟩ := extend_chart_homeomorph he σ hσ
  refine ⟨ψ, ho, fun y hy ↦ ?_⟩
  obtain ⟨x, _, rfl⟩ := hs hy
  have hxc : ‖σ x‖ ≤ c := (norm_radialBend_le_iff 0 b c 1 le_rfl hb hb' hc hc' x).mpr
    (mem_ball_zero_iff.mp (hkb hy)).le
  rw [hψ]
  exact hsub' (mem_ball_zero_iff.mpr (hxc.trans_lt hca'))

open CWComplexes in
/-- Compress a compact set in an open chart box into a prescribed dense open set,
leaving the complement of the box fixed. -/
theorem move_chart_to_dense {e : V → X} (he : IsOpenEmbedding e)
    (hK : IsCompact K) (hs : K ⊆ e '' ball 0 1) (hU : IsOpen U) (hd : Dense U) :
    ∃ ψ : X ≃ₜ X, (∀ x, x ∉ e '' ball 0 1 → ψ x = x) ∧ MapsTo ψ K U := by
  obtain ⟨_, hz, a, ha, rfl⟩ := hd.exists_mem_open
    (he.isOpenMap (ball 0 (1 / 2)) isOpen_ball) ⟨e 0, 0, mem_ball_self (half_pos one_pos), rfl⟩
  have ha' := (mem_ball_zero_iff.mp ha).le
  let σ := euclideanBallShift a one_pos ha'
  have hσ (x) (hx : x ∉ ball (0 : V) 1) : σ x = x :=
    euclideanBallShift_eq_self a one_pos ha'
      (not_lt.mp (fun h ↦ hx (mem_ball_zero_iff.mpr h)))
  have h₀ : (e ∘ σ) 0 ∈ U := by
    rw [Function.comp_apply, show σ 0 = a from euclideanBallShift_zero a one_pos ha']
    exact hz
  have hw : (e ∘ σ) '' ball 0 1 = e '' ball 0 1 := by
    rw [image_comp, image_of_supported σ hσ]
  rw [← hw] at hs ⊢
  exact compress_chart_compact (he.comp σ.isOpenEmbedding) hK hs hU h₀

/-- A compact set covered by disjoint chart boxes can be moved into an arbitrary
dense open set at a cost in displacement bounded by the mesh. -/
theorem InChartBoxes.move_to_dense {ε : ℝ} (h : InChartBoxes m ε K) (hε : 0 < ε)
    (hK : IsCompact K) (hU : IsOpen U) (hd : Dense U) :
    ∃ ψ : X ≃ₜ X, (∀ x, dist (ψ x) x < ε) ∧ MapsTo ψ K U := by
  obtain ⟨n, e, he, hdis, hb, hc⟩ := h
  let W (i) := e i '' ball 0 1
  have hw (i) : IsOpen (W i) := (he i).isOpenMap _ isOpen_ball
  have hk := compact_piece_of_disjoint_cover hK hw hdis hc
  choose φ ho hm using fun i ↦ move_chart_to_dense (he i) (hk i) inter_subset_right hU hd
  obtain ⟨ψ, hψ, hφ⟩ := combine_supported hdis ho Finset.univ
  refine ⟨ψ, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : ∃ i, x ∈ W i
    · obtain ⟨i, hi⟩ := h
      rw [hφ i (Finset.mem_univ _) x hi]
      exact hb i _ ((image_of_supported (φ i) (ho i)).le (mem_image_of_mem _ hi)) x hi
    · rw [hψ x (fun i _ hi ↦ h ⟨i, hi⟩), dist_self]
      exact hε
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
    rw [hφ i (Finset.mem_univ _) x hi]
    exact hm i ⟨hx, hi⟩

end TopologyByExample.FixedPointIndex
