/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.Sets.VietorisTopology

/-!
# A perturbation criterion for openness of a hyperspace diameter

Finite internal nets reduce the decrease of diameter to configurations. Adjoining two points
near a diametrical pair increases diameter. Locally connected Vietoris neighborhoods fill
the intervals between these perturbations.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set TopologicalSpace Metric Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

variable {Y : Type} [MetricSpace Y]

private noncomputable def d (K : NonemptyCompacts Y) : ℝ := Metric.diam (K : Set Y)

private theorem diameter_pair (K : NonemptyCompacts Y) :
    ∃ x ∈ K, ∃ y ∈ K, dist x y = d K := by
  obtain ⟨⟨x, y⟩, hxy, hm⟩ := (K.isCompact.prod K.isCompact).exists_isMaxOn
    (K.nonempty.prod K.nonempty) continuous_dist.continuousOn
  refine ⟨x, hxy.1, y, hxy.2, le_antisymm
    (dist_le_diam_of_mem K.isCompact.isBounded hxy.1 hxy.2) ?_⟩
  exact diam_le_of_forall_dist_le dist_nonneg fun a ha b hb ↦ hm (a := (a, b)) ⟨ha, hb⟩

private theorem diam_le_add_dist (K L : NonemptyCompacts Y) :
    d K ≤ d L + 2 * dist K L := by
  obtain ⟨x, hx, y, hy, he⟩ := diameter_pair K
  obtain ⟨a, ha, hxa⟩ := L.isCompact.exists_infDist_eq_dist L.nonempty x
  obtain ⟨b, hb, hyb⟩ := L.isCompact.exists_infDist_eq_dist L.nonempty y
  have h₁ : dist x a ≤ dist K L :=
    hxa ▸ infDist_le_hausdorffDist_of_mem hx (edist_ne_top K L)
  have h₂ : dist y b ≤ dist K L :=
    hyb ▸ infDist_le_hausdorffDist_of_mem hy (edist_ne_top K L)
  have h₃ : dist a b ≤ d L := dist_le_diam_of_mem L.isCompact.isBounded ha hb
  linarith [dist_triangle x a y, dist_triangle_right a y b]

private theorem continuous_d : Continuous (d (Y := Y)) := by
  apply LipschitzWith.continuous (K := 2)
  intro K L
  rw [edist_dist, edist_dist, ← ENNReal.ofReal_coe_nnreal, ← ENNReal.ofReal_mul (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  change dist (d K) (d L) ≤ 2 * dist K L
  rw [Real.dist_eq, abs_sub_le_iff]
  constructor
  · linarith [diam_le_add_dist K L]
  · linarith [diam_le_add_dist L K, dist_comm K L]

private theorem finite_net (K : NonemptyCompacts Y) {ε : ℝ} (he : 0 < ε) :
    ∃ (m : ℕ) (p : Fin (m + 1) → Y), (∀ i, p i ∈ K) ∧ ∀ x ∈ K, ∃ i, dist x (p i) < ε := by
  classical
  obtain ⟨T, hT, hfin, hc⟩ := K.isCompact.finite_cover_balls he
  let := hfin.to_subtype
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin T
  have h (x) (hx : x ∈ K) : ∃ t : T, dist x t.val < ε := by
    obtain ⟨t, ht, H⟩ := mem_iUnion₂.mp (hc hx)
    exact ⟨⟨t, ht⟩, H⟩
  cases m with
  | zero =>
    obtain ⟨x, hx⟩ := K.nonempty
    obtain ⟨t, _⟩ := h x hx
    exact (e t).elim0
  | succ m =>
    refine ⟨m, fun i ↦ (e.symm i).val, fun i ↦ hT (e.symm i).property, fun x hx ↦ ?_⟩
    obtain ⟨t, ht⟩ := h x hx
    exact ⟨e t, by simpa using ht⟩

private def fromTuple {m : ℕ} (p : Fin (m + 1) → Y) : NonemptyCompacts Y :=
  ⟨⟨range p, (finite_range p).isCompact⟩, range_nonempty p⟩

private theorem nearby_smaller
    (lower : ∀ (m : ℕ) (p : Fin (m + 1) → Y) (ε : ℝ), 0 < ε → 0 < diam (range p) →
      ∃ q : Fin (m + 1) → Y, (∀ i, dist (q i) (p i) < ε) ∧ diam (range q) < diam (range p))
    (K : NonemptyCompacts Y) (hK : 0 < d K) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : NonemptyCompacts Y, dist L K < ε ∧ d L < d K := by
  obtain ⟨m, p, hp, hnet⟩ := finite_net K (show 0 < ε / 3 by positivity)
  have hdist : dist (fromTuple p) K ≤ ε / 3 := by
    apply hausdorffDist_le_of_mem_dist (by positivity)
    · rintro _ ⟨i, rfl⟩
      exact ⟨p i, hp i, (dist_self _).trans_le (by positivity)⟩
    · intro x hx
      obtain ⟨i, hi⟩ := hnet x hx
      exact ⟨p i, ⟨i, rfl⟩, hi.le⟩
  have hle : d (fromTuple p) ≤ d K :=
    diam_mono (by rintro _ ⟨i, rfl⟩; exact hp i) K.isCompact.isBounded
  rcases hle.lt_or_eq with hlt | heq
  · exact ⟨fromTuple p, by linarith, hlt⟩
  · obtain ⟨q, hq, hd⟩ := lower m p (ε / 3) (by positivity)
      (show 0 < d (fromTuple p) from heq.symm ▸ hK)
    have hdist' : dist (fromTuple q) (fromTuple p) ≤ ε / 3 := by
      apply hausdorffDist_le_of_mem_dist (by positivity)
      · rintro _ ⟨i, rfl⟩
        exact ⟨p i, ⟨i, rfl⟩, (hq i).le⟩
      · rintro _ ⟨i, rfl⟩
        exact ⟨q i, ⟨i, rfl⟩, (dist_comm _ _).trans_le (hq i).le⟩
    exact ⟨fromTuple q, by linarith [dist_triangle (fromTuple q) (fromTuple p) K], hd.trans_eq heq⟩

private theorem small_dist [ConnectedSpace Y] (x : Y) {ε : ℝ} (hε : 0 < ε)
    (hD : 0 < diam (univ : Set Y)) : ∃ a : Y, 0 < dist a x ∧ dist a x < ε := by
  obtain ⟨z, hz⟩ : ∃ z, 0 < dist z x := by
    by_contra! h
    apply hD.not_ge
    refine diam_le_of_forall_dist_le le_rfl fun a _ b _ ↦ ?_
    linarith [dist_triangle_right a b x, h a, h b]
  let g := fun z : Y ↦ dist z x
  have h₀ : 0 ∈ range g := ⟨x, dist_self x⟩
  have h₁ : dist z x ∈ range g := ⟨z, rfl⟩
  let r := min (dist z x) (ε / 2)
  have hr : 0 < r := lt_min hz (by positivity)
  obtain ⟨a, ha⟩ := (isPreconnected_range (continuous_id.dist continuous_const)).Icc_subset
    h₀ h₁ (show r ∈ Icc 0 (dist z x) from ⟨hr.le, min_le_left _ _⟩)
  change dist a x = r at ha
  exact ⟨a, ha.symm ▸ hr, ha.symm ▸ (min_le_right _ _).trans_lt (show ε / 2 < ε by linarith)⟩

private theorem nearby_larger [ConnectedSpace Y]
    (upper : ∀ (x y : Y) (ε : ℝ), 0 < ε → 0 < dist x y → dist x y < diam (univ : Set Y) →
      ∃ a b : Y, dist a x < ε ∧ dist b y < ε ∧ dist x y < dist a b)
    (K : NonemptyCompacts Y) (hK : d K < diam (univ : Set Y)) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : NonemptyCompacts Y, dist L K < ε ∧ d K < d L := by
  obtain ⟨x, hx, y, hy, he⟩ := diameter_pair K
  have hε' : 0 < ε / 2 := by positivity
  obtain ⟨a, b, hax, hby, hgt⟩ : ∃ a b : Y, dist a x < ε / 2 ∧ dist b y < ε / 2 ∧
      d K < dist a b := by
    rcases eq_or_lt_of_le (dist_nonneg (x := x) (y := y)) with h | h
    · have hx' : x = y := dist_eq_zero.mp h.symm
      subst y
      obtain ⟨a, ha, ha'⟩ := small_dist x hε' ((h.trans he) ▸ hK)
      exact ⟨a, x, ha', (dist_self x).trans_lt hε', (h.trans he) ▸ ha⟩
    · exact he ▸ upper x y (ε / 2) hε' h (he ▸ hK)
  let L : NonemptyCompacts Y := ⟨⟨insert a (insert b (K : Set Y)),
    (K.isCompact.insert b).insert a⟩,
    insert_nonempty _ _⟩
  have hnear : dist L K ≤ ε / 2 := by
    apply hausdorffDist_le_of_mem_dist hε'.le
    · rintro z (rfl | rfl | hz)
      · exact ⟨x, hx, hax.le⟩
      · exact ⟨y, hy, hby.le⟩
      · exact ⟨z, hz, (dist_self z).trans_le hε'.le⟩
    · intro z hz
      exact ⟨z, Or.inr (Or.inr hz), (dist_self z).trans_le hε'.le⟩
  exact ⟨L, by linarith, hgt.trans_le (dist_le_diam_of_mem L.isCompact.isBounded (Or.inl rfl)
    (Or.inr (Or.inl rfl)))⟩

private def toVietoris (K : NonemptyCompacts Y) : VietorisHyperspace Y :=
  ⟨K, K.isCompact.isClosed, K.nonempty⟩

private theorem continuous_toVietoris : Continuous (toVietoris (Y := Y)) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
  · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU

/-- The diameters of the nonempty closed sets of a compact connected metric space fill
the closed interval between zero and the diameter of the space. -/
theorem range_diam_eq_Icc (Y : Type) [MetricSpace Y] [CompactSpace Y] [ConnectedSpace Y] :
    range (fun F : VietorisHyperspace Y ↦ diam F.val) = Icc 0 (diam (univ : Set Y)) := by
  apply le_antisymm
  · rintro _ ⟨F, rfl⟩
    exact ⟨diam_nonneg, diam_mono (subset_univ _) isCompact_univ.isBounded⟩
  · have hI := isPreconnected_range (continuous_d (Y := Y))
    let x := Classical.choice (inferInstance : Nonempty Y)
    have hz : 0 ∈ range (d (Y := Y)) := ⟨{x}, diam_singleton⟩
    have hD : diam (univ : Set Y) ∈ range (d (Y := Y)) :=
      ⟨⟨⟨univ, isCompact_univ⟩, univ_nonempty⟩, rfl⟩
    intro r hr
    obtain ⟨K, he⟩ := hI.Icc_subset hz hD hr
    exact ⟨toVietoris K, he⟩

/-- Local shrinkage of positive-diameter tuples and enlargement of submaximal positive
distances imply that the Vietoris diameter map is open onto its range. -/
theorem isOpenMap_diam_of_perturbations (Y : Type) [MetricSpace Y] [CompactSpace Y]
    [LocallyConnectedSpace Y] [ConnectedSpace Y]
    (lower : ∀ (m : ℕ) (p : Fin (m + 1) → Y) (ε : ℝ), 0 < ε → 0 < diam (range p) →
      ∃ q : Fin (m + 1) → Y, (∀ i, dist (q i) (p i) < ε) ∧ diam (range q) < diam (range p))
    (upper : ∀ (x y : Y) (ε : ℝ), 0 < ε → 0 < dist x y → dist x y < diam (univ : Set Y) →
      ∃ a b : Y, dist a x < ε ∧ dist b y < ε ∧ dist x y < dist a b) :
    IsOpenMap (rangeFactorization (fun F : VietorisHyperspace Y ↦ diam F.val)) := by
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨F, hFU, rfl⟩
  let K : NonemptyCompacts Y := ⟨⟨F.val, F.property.1.isCompact⟩, F.property.2⟩
  obtain ⟨W, ⟨hWo, hWc⟩, hKW, hWU⟩ :=
    IsTopologicalBasis.isOpen_isPreconnected.exists_subset_of_mem_open
      (show K ∈ toVietoris ⁻¹' U from hFU) (hU.preimage continuous_toVietoris)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo K hKW
  let D := diam (univ : Set Y)
  have hK₀ : 0 ≤ d K := diam_nonneg
  have hKD : d K ≤ D := diam_mono (subset_univ _) isCompact_univ.isBounded
  have hmem : d K ∈ d '' W := ⟨K, hKW, rfl⟩
  obtain ⟨a, ha, hlo⟩ : ∃ a, a < d K ∧
      ∀ r : ℝ, 0 ≤ r → a < r → ∃ s ∈ d '' W, s ≤ r := by
    rcases hK₀.eq_or_lt with h | h
    · exact ⟨-1, by linarith, fun _ hr _ ↦ ⟨_, hmem, h ▸ hr⟩⟩
    · obtain ⟨L, hL, hlt⟩ := nearby_smaller lower K h hε
      exact ⟨d L, hlt, fun _ _ hr ↦ ⟨_, ⟨L, hball hL, rfl⟩, hr.le⟩⟩
  obtain ⟨b, hb, hhi⟩ : ∃ b, d K < b ∧
      ∀ r : ℝ, r ≤ D → r < b → ∃ s ∈ d '' W, r ≤ s := by
    rcases hKD.lt_or_eq with h | h
    · obtain ⟨L, hL, hgt⟩ := nearby_larger upper K h hε
      exact ⟨d L, hgt, fun _ _ hr ↦ ⟨_, ⟨L, hball hL, rfl⟩, hr.le⟩⟩
    · exact ⟨D + 1, by linarith, fun _ hr _ ↦ ⟨_, hmem, h.symm ▸ hr⟩⟩
  let v := fun F : VietorisHyperspace Y ↦ diam F.val
  have ho : IsOpen ((Subtype.val : range v → ℝ) ⁻¹' Ioo a b) :=
    isOpen_Ioo.preimage continuous_subtypeVal
  apply Filter.mem_of_superset (ho.mem_nhds (x := rangeFactorization v F) ⟨ha, hb⟩)
  intro r hr
  have hrI : r.val ∈ Icc 0 D := range_diam_eq_Icc Y ▸ r.property
  obtain ⟨s, hs, hsr⟩ := hlo r.val hrI.1 hr.1
  obtain ⟨t, ht, hrt⟩ := hhi r.val hrI.2 hr.2
  obtain ⟨L, hLW, hL⟩ := (hWc.image _ continuous_d.continuousOn).Icc_subset hs ht
    (show r.val ∈ Icc s t from ⟨hsr, hrt⟩)
  exact ⟨toVietoris L, hWU hLW, Subtype.ext hL⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
