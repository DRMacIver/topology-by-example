/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Resolved.CircleString
import TopologyByExample.OpenProblems.Resolved.GraphLimits
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Separation.Connected

/-!
# Inverse limits of finite graphs with monotone retractions

Take the string of circles over the closed set consisting of `-1`, `0` and the points `1 / (n + 1)`.
It is a locally connected continuum whose true cyclic elements are circles. It is not the limit of
an inverse sequence of finite graphs whose bonding maps are monotone retractions: otherwise it would
have a monotone retraction onto a finite graph that meets the parts over `(-∞, 0)` and `(1/2, ∞)`.
This graph contains the common points of the circles, and then, by monotonicity, almost all of the
circles. But a finite graph does not contain infinitely many nonoverlapping circles.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CircleString

open HoustonAndNadlerContinua

variable {C : Set ℝ}

/-- A closed set that is the image of a monotone retraction and contains the two common points of a
circle with its neighbours contains the circle. -/
theorem part_subset_range (hC : IsClosed C) {a b : ℝ} (ha : -1 ≤ a) (hb : b ≤ 1)
    (hgap : ∀ t ∈ Ioo a b, t ∉ C) (h1 : (1 : ℝ) ∈ C) {r : Str C → Str C} (hr : Continuous r)
    (hrr : ∀ x, r (r x) = r x) (hmono : ∀ x, IsPreconnected (r ⁻¹' {r x}))
    (hcl : IsClosed (range r)) (haH : ∀ s, arc C s a ∈ range r) (hbH : ∀ s, arc C s b ∈ range r) :
    part C a b ⊆ range r := by
  have hI : Icc a b ⊆ Icc (-1 : ℝ) 1 := Icc_subset_Icc ha hb
  have hfix : ∀ x ∈ range r, r x = x := by
    rintro _ ⟨x, rfl⟩
    exact hrr x
  intro z hz
  by_contra hzH
  obtain ⟨s, hs⟩ := exists_eq_arc z
  have hK : IsClosed (arc C s ⁻¹' range r) := hcl.preimage (continuous_arc s)
  obtain ⟨t₀, ⟨ht₀H, ht₀⟩, hmax⟩ := ((isCompact_Icc (a := a) (b := ht z)).inter_left
    hK).exists_isGreatest ⟨a, haH s, le_rfl, hz.1⟩
  obtain ⟨t₁, ⟨ht₁H, ht₁⟩, hmin⟩ := ((isCompact_Icc (a := ht z) (b := b)).inter_left
    hK).exists_isLeast ⟨b, hbH s, hz.2, le_rfl⟩
  have h0 : t₀ < ht z := lt_of_le_of_ne ht₀.2 fun h ↦ hzH (by rw [hs, ← h]; exact ht₀H)
  have h1' : ht z < t₁ := lt_of_le_of_ne ht₁.1 fun h ↦ hzH (by rw [hs, h]; exact ht₁H)
  have h01 : t₀ < t₁ := h0.trans h1'
  have hsub : Icc t₀ t₁ ⊆ Icc a b := Icc_subset_Icc ht₀.1 ht₁.2
  have hfree : ∀ t ∈ Ioo t₀ t₁, arc C s t ∉ range r := by
    intro t ht' htH
    rcases le_total t (ht z) with h | h
    · exact absurd (hmax ⟨htH, ht₀.1.trans ht'.1.le, h⟩) (not_le.2 ht'.1)
    · exact absurd (hmin ⟨htH, h, ht'.2.le.trans ht₁.2⟩) (not_le.2 ht'.2)
  have hpos : ∀ t ∈ Ioo t₀ t₁, 0 < Metric.infDist t C := fun t ht' ↦
    (hC.notMem_iff_infDist_pos ⟨1, h1⟩).1
      (hgap t ⟨ht₀.1.trans_lt ht'.1, ht'.2.trans_le ht₁.2⟩)
  -- a point of the free arc whose image is neither of the ends
  obtain ⟨t, ht', htc, htd⟩ : ∃ t ∈ Ioo t₀ t₁,
      r (arc C s t) ≠ arc C s t₀ ∧ r (arc C s t) ≠ arc C s t₁ := by
    have hconn : IsPreconnected ((fun t ↦ r (arc C s t)) '' Icc t₀ t₁) :=
      isPreconnected_Icc.image _ (hr.comp (continuous_arc s)).continuousOn
    have hne : arc C s t₀ ≠ arc C s t₁ := fun h ↦ h01.ne (by
      have := congrArg ht h
      rwa [ht_arc (hI (hsub ⟨le_rfl, h01.le⟩)), ht_arc (hI (hsub ⟨h01.le, le_rfl⟩))] at this)
    have hinf := hconn.infinite_of_nontrivial ⟨_, ⟨t₀, ⟨le_rfl, h01.le⟩, hfix _ ht₀H⟩, _,
      ⟨t₁, ⟨h01.le, le_rfl⟩, hfix _ ht₁H⟩, hne⟩
    obtain ⟨_, ⟨t, ht', rfl⟩, hn⟩ :=
      hinf.exists_notMem_finite (toFinite {arc C s t₀, arc C s t₁})
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    refine ⟨t, ⟨lt_of_le_of_ne ht'.1 fun h ↦ hn.1 ?_, lt_of_le_of_ne ht'.2 fun h ↦ hn.2 ?_⟩, hn⟩
    · rw [← h]
      exact hfix _ ht₀H
    · rw [h]
      exact hfix _ ht₁H
  let T : Set (Str C) := {x | ht x ∈ Ioo t₀ t₁ ∧ 0 < sgn s * sd x}
  let T' : Set (Str C) := {x | ht x ∈ Icc t₀ t₁ ∧ 0 ≤ sgn s * sd x}
  have hT : IsOpen T := (isOpen_Ioo.preimage continuous_ht).inter
    (isOpen_Ioi.preimage (continuous_const.mul continuous_sd))
  have hT' : IsClosed T' := (isClosed_Icc.preimage continuous_ht).inter
    (isClosed_Ici.preimage (continuous_const.mul continuous_sd))
  have hTarc : ∀ x ∈ T', x = arc C s (ht x) := by
    intro x hx
    refine ext_str (ht_arc (ht_mem x)).symm ?_
    rw [sd_arc (ht_mem x), ← abs_sd]
    have h2 : |sd x| = sgn s * sd x := by
      rw [← abs_of_nonneg hx.2, abs_mul, abs_sgn, one_mul]
    rw [h2, ← mul_assoc, sgn_mul_self, one_mul]
  have htI := hI (hsub (Ioo_subset_Icc_self ht'))
  have hmem : arc C s t ∈ T := by
    refine ⟨by rwa [ht_arc htI], ?_⟩
    rw [sd_arc htI, ← mul_assoc, sgn_mul_self, one_mul]
    exact hpos t ht'
  have hcov : r ⁻¹' {r (arc C s t)} ⊆ T ∪ T'ᶜ := by
    intro x hx
    by_cases hxT' : x ∈ T'
    swap
    · exact .inr hxT'
    left
    have hxa := hTarc x hxT'
    have hx' : r x = r (arc C s t) := hx
    have hx0 : ht x ≠ t₀ := fun h ↦ htc (by rw [← hx', hxa, h]; exact hfix _ ht₀H)
    have hx1 : ht x ≠ t₁ := fun h ↦ htd (by rw [← hx', hxa, h]; exact hfix _ ht₁H)
    have hxI : ht x ∈ Ioo t₀ t₁ :=
      ⟨lt_of_le_of_ne hxT'.1.1 hx0.symm, lt_of_le_of_ne hxT'.1.2 hx1⟩
    refine ⟨hxI, ?_⟩
    rw [hxa, sd_arc (ht_mem x), ← mul_assoc, sgn_mul_self, one_mul]
    exact hpos _ hxI
  -- the image is a point of the range, which does not meet the free arc
  have hout : r (arc C s t) ∈ T'ᶜ := by
    intro h
    have hya := hTarc _ h
    have h2 : r (arc C s t) ∈ range r := ⟨_, rfl⟩
    have hx0 : ht (r (arc C s t)) ≠ t₀ := fun h' ↦ htc (by rw [hya, h'])
    have hx1 : ht (r (arc C s t)) ≠ t₁ := fun h' ↦ htd (by rw [hya, h'])
    exact hfree _ ⟨lt_of_le_of_ne h.1.1 hx0.symm, lt_of_le_of_ne h.1.2 hx1⟩ (hya ▸ h2)
  obtain ⟨x, hx, hxT, hxT'⟩ := hmono (arc C s t) T T'ᶜ hT hT'.isOpen_compl hcov
    ⟨_, rfl, hmem⟩ ⟨r (arc C s t), hrr _, hout⟩
  exact hxT' ⟨Ioo_subset_Icc_self hxT.1, hxT.2.le⟩

/-- A circle is not contained in an arc. -/
theorem not_subset_range (hC : IsClosed C) {a b : ℝ} (hab : a < b) (ha : -1 ≤ a)
    (hb : b ≤ 1) (haC : a ∈ C) (hbC : b ∈ C) (hgap : ∀ t ∈ Ioo a b, t ∉ C)
    {e : unitInterval → Str C} (he : IsEmbedding e) : ¬ part C a b ⊆ range e := by
  intro hsub
  have hcle : IsClosedMap e := he.continuous.isClosedMap
  have hI : Icc a b ⊆ Icc (-1 : ℝ) 1 := Icc_subset_Icc ha hb
  have hmem : ∀ t ∈ Icc a b, arc C true t ∈ part C a b := by
    intro t ht'
    change ht (arc C true t) ∈ Icc a b
    rwa [ht_arc (hI ht')]
  have hne : arc C true a ≠ arc C true b := fun h ↦ hab.ne (by
    have := congrArg ht h
    rwa [ht_arc (hI ⟨le_rfl, hab.le⟩), ht_arc (hI ⟨hab.le, le_rfl⟩)] at this)
  have hJ : (e ⁻¹' part C a b).OrdConnected :=
    ((isConnected_part hab ha hb haC).isPreconnected.preimage_of_isClosedMap he.injective hcle
      hsub).ordConnected
  obtain ⟨u, hu⟩ := hsub (hmem a ⟨le_rfl, hab.le⟩)
  obtain ⟨v, hv⟩ := hsub (hmem b ⟨hab.le, le_rfl⟩)
  have huv : u ≠ v := fun h ↦ hne (by rw [← hu, ← hv, h])
  obtain ⟨u, hu, v, hv, huv⟩ : ∃ u, e u ∈ part C a b ∧ ∃ v, e v ∈ part C a b ∧ u < v := by
    rcases lt_or_gt_of_ne huv with h | h
    · exact ⟨u, hu ▸ hmem a ⟨le_rfl, hab.le⟩, v, hv ▸ hmem b ⟨hab.le, le_rfl⟩, h⟩
    · exact ⟨v, hv ▸ hmem b ⟨hab.le, le_rfl⟩, u, hu ▸ hmem a ⟨le_rfl, hab.le⟩, h⟩
  obtain ⟨w, huw, hwv⟩ := exists_between huv
  have hJ' : (e ⁻¹' (part C a b \ {e w})).OrdConnected :=
    ((isConnected_part_sdiff hC hab ha hb haC hbC hgap (e w)).isPreconnected.preimage_of_isClosedMap
      he.injective hcle (sdiff_subset.trans hsub)).ordConnected
  exact (hJ'.out ⟨hu, fun h ↦ huw.ne (he.injective h)⟩ ⟨hv, fun h ↦ hwv.ne' (he.injective h)⟩
    ⟨huw.le, hwv.le⟩).2 rfl

/-- The set of the points `-1`, `0` and `1 / (n + 1)`. -/
noncomputable def seqSet : Set ℝ := insert (-1) (insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)))

theorem isClosed_seqSet : IsClosed seqSet :=
  ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).isCompact_insert_range.insert (-1)).isClosed

theorem one_div_mem (n : ℕ) : 1 / ((n : ℝ) + 1) ∈ seqSet := .inr (.inr ⟨n, rfl⟩)

theorem one_mem : (1 : ℝ) ∈ seqSet := by simpa using one_div_mem 0

theorem gap_seqSet (n : ℕ) :
    ∀ t ∈ Ioo (1 / ((n : ℝ) + 1 + 1)) (1 / ((n : ℝ) + 1)), t ∉ seqSet := by
  rintro t ⟨h1, h2⟩ ht'
  have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1 + 1) := by positivity
  rcases ht' with rfl | rfl | ⟨m, rfl⟩
  · linarith
  · linarith
  · simp only at h1 h2
    rw [one_div_lt_one_div (by positivity) (by positivity)] at h1 h2
    have h3 : m < n + 1 := by exact_mod_cast (by linarith : (m : ℝ) < n + 1)
    have h4 : n < m := by exact_mod_cast (by linarith : (n : ℝ) < m)
    omega

/-- The string of circles over the sequence is not a limit of an inverse sequence of finite graphs
with monotone retractions. -/
theorem not_retraction {G : Type} [TopologicalSpace G] (hG : IsFiniteGraph G)
    {j : G → Str seqSet} {r : Str seqSet → Str seqSet} (hj : Continuous j)
    (hji : Function.Injective j) (hr : Continuous r) (hrj : range r = range j)
    (hrr : ∀ x, r (r x) = r x) (hmono : ∀ x, IsPreconnected (r ⁻¹' {r x}))
    (hu : (range r ∩ {x | ht x < 0}).Nonempty) (hv : (range r ∩ {x | 1 / 2 < ht x}).Nonempty) :
    False := by
  have hcptS : CompactSpace (Str seqSet) := (isMetricContinuum one_mem).1.2.1
  have hconS : ConnectedSpace (Str seqSet) := (isMetricContinuum one_mem).1.2.2.1
  have hcl : IsClosed (range r) := (isCompact_range hr).isClosed
  obtain ⟨-, k, e, he, hecov, hedge⟩ := hG
  have hIseq : ∀ n : ℕ, 1 / ((n : ℝ) + 1) ∈ Icc (-1 : ℝ) 1 := fun n ↦
    ⟨by linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity],
      (div_le_one (by positivity)).2 (by linarith [show (0 : ℝ) ≤ n by positivity])⟩
  -- the common points of the circles belong to the graph
  have hcommon : ∀ n : ℕ, ∀ s, arc seqSet s (1 / (((n + 1 : ℕ) : ℝ) + 1)) ∈ range r := by
    intro n s
    obtain ⟨u, huH, hu⟩ := hu
    obtain ⟨v, hvH, hv⟩ := hv
    have hord : (ht '' range r).OrdConnected :=
      ((isPreconnected_range hr).image _ continuous_ht.continuousOn).ordConnected
    have h1 : (0 : ℝ) < 1 / (((n + 1 : ℕ) : ℝ) + 1) := by positivity
    have h2 : 1 / (((n + 1 : ℕ) : ℝ) + 1) ≤ 1 / 2 :=
      one_div_le_one_div_of_le (by norm_num)
        (by push_cast; linarith [show (0 : ℝ) ≤ n by positivity])
    obtain ⟨w, hw, hwc⟩ := hord.out ⟨u, huH, rfl⟩ ⟨v, hvH, rfl⟩
      ⟨(hu.le.trans h1.le : ht u ≤ _), h2.trans (le_of_lt hv)⟩
    have h3 := eq_arc_of_mem (C := seqSet) (x := w) (by rw [hwc]; exact one_div_mem _) s
    rw [hwc] at h3
    exact h3 ▸ hw
  -- hence the graph contains almost all circles
  have hcirc : ∀ n : ℕ, part seqSet (1 / (((n + 1 : ℕ) : ℝ) + 1 + 1)) (1 / (((n + 1 : ℕ) : ℝ) + 1))
      ⊆ range j := by
    intro n
    rw [← hrj]
    refine part_subset_range isClosed_seqSet ?_ (hIseq _).2 (gap_seqSet _) one_mem hr hrr hmono hcl
      ?_ (hcommon n)
    · have := (hIseq (n + 1 + 1)).1
      push_cast at this ⊢
      exact this
    · have := hcommon (n + 1)
      push_cast at this ⊢
      exact this
  -- almost all circles contain no end point of the arcs of the graph
  have hlim : Tendsto (fun n : ℕ ↦ 1 / (((n + 1 : ℕ) : ℝ) + 1)) atTop (𝓝 0) :=
    (tendsto_add_atTop_iff_nat (f := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) 1).2
      tendsto_one_div_add_atTop_nhds_zero_nat
  have hfar : ∀ x : Str seqSet, ∀ᶠ n : ℕ in atTop,
      x ∉ part seqSet (1 / (((n + 1 : ℕ) : ℝ) + 1 + 1)) (1 / (((n + 1 : ℕ) : ℝ) + 1)) := by
    intro x
    rcases le_or_gt (ht x) 0 with h | h
    · refine Eventually.of_forall fun n hn ↦ ?_
      have : (0 : ℝ) < 1 / (((n + 1 : ℕ) : ℝ) + 1 + 1) := by positivity
      exact absurd (this.trans_le hn.1) (not_lt.2 h)
    · filter_upwards [hlim.eventually_lt_const h] with n hn hx
      exact absurd hx.2 (not_le.2 hn)
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ i : Fin k,
      j (e i 0) ∉ part seqSet (1 / (((n + 1 : ℕ) : ℝ) + 1 + 1)) (1 / (((n + 1 : ℕ) : ℝ) + 1)) ∧
      j (e i 1) ∉ part seqSet (1 / (((n + 1 : ℕ) : ℝ) + 1 + 1)) (1 / (((n + 1 : ℕ) : ℝ) + 1)) :=
    (eventually_all.2 fun i ↦ (hfar (j (e i 0))).and (hfar (j (e i 1)))).exists
  have hcirc' := hcirc n
  have hab : 1 / (((n + 1 : ℕ) : ℝ) + 1 + 1) < 1 / (((n + 1 : ℕ) : ℝ) + 1) :=
    one_div_lt_one_div_of_lt (by positivity) (by linarith)
  have haI : (-1 : ℝ) ≤ 1 / (((n + 1 : ℕ) : ℝ) + 1 + 1) := by
    have := (hIseq (n + 1 + 1)).1
    push_cast at this ⊢
    exact this
  have haC : 1 / (((n + 1 : ℕ) : ℝ) + 1 + 1) ∈ seqSet := by
    have := one_div_mem (n + 1 + 1)
    push_cast at this ⊢
    exact this
  have hbC := one_div_mem (n + 1)
  have hbI := (hIseq (n + 1)).2
  have hgap := gap_seqSet (n + 1)
  generalize 1 / (((n + 1 : ℕ) : ℝ) + 1 + 1) = a at *
  generalize 1 / (((n + 1 : ℕ) : ℝ) + 1) = b at *
  have hpart := (isConnected_part hab haI hbI haC)
  obtain ⟨z, hz⟩ := hpart.nonempty
  have hcov : ∀ x ∈ part seqSet a b, ∃ i t, j (e i t) = x := by
    intro x hx
    obtain ⟨g, rfl⟩ := hcirc' hx
    obtain ⟨i, t, rfl⟩ := mem_iUnion.1 (hecov ▸ mem_univ g)
    exact ⟨i, t, rfl⟩
  obtain ⟨i, t, hit⟩ := hcov z hz
  have hclo : ∀ i, IsClosed (range fun t ↦ j (e i t)) := fun i ↦
    (isCompact_range (hj.comp (he i).continuous)).isClosed
  refine not_subset_range isClosed_seqSet hab haI hbI haC hbC hgap
    (e := fun t ↦ j (e i t))
    ((hj.comp (he i).continuous).isClosedEmbedding (hji.comp (he i).injective)).isEmbedding ?_
  intro x hx
  by_contra hxi
  obtain ⟨y, hy, ⟨s, hs⟩, hy2⟩ := isPreconnected_closed_iff.1 hpart.isPreconnected
    (range fun t ↦ j (e i t)) (⋃ i' : {i' // i' ≠ i}, range fun t ↦ j (e i'.val t)) (hclo i)
    (isClosed_iUnion_of_finite fun i' ↦ hclo i'.val) (fun y hy ↦ by
      obtain ⟨i', t', h⟩ := hcov y hy
      by_cases hi : i' = i
      · exact .inl ⟨t', by rw [← hi]; exact h⟩
      · exact .inr (mem_iUnion.2 ⟨⟨i', hi⟩, t', h⟩)) ⟨z, hz, t, hit⟩ (by
      obtain ⟨i', t', h⟩ := hcov x hx
      exact ⟨x, hx, mem_iUnion.2 ⟨⟨i', fun hi ↦ hxi ⟨t', by rw [← hi]; exact h⟩⟩, t', h⟩⟩)
  obtain ⟨⟨i', hi'⟩, t', ht'⟩ := mem_iUnion.1 hy2
  have h := (hedge i i' hi'.symm s t' (hji (hs.trans ht'.symm))).1
  have hs' : j (e i s) = y := hs
  rcases h with rfl | rfl
  · exact (hn i).1 (hs' ▸ hy)
  · exact (hn i).2 (hs' ▸ hy)

/-- TBE-OP-3992: a locally connected metric continuum all of whose true cyclic elements are finite
graphs need not be the limit of an inverse sequence of finite graphs whose bonding maps are monotone
retractions. -/
theorem op3992 : ¬ EppsInverseLimitGraphsMonotoneRetractionsCharacterization := by
  intro H
  obtain ⟨G, tG, f, i, h, ⟨φ⟩⟩ := (H (Str seqSet) (isMetricContinuum one_mem)).2
    ⟨locallyConnectedSpace one_mem, fun D hD ↦
      isFiniteGraph_of_isTrueCyclicElement isClosed_seqSet (.inl rfl) one_mem hD⟩
  have hc : ∀ n, CompactSpace (G n) := fun n ↦ (h n).1.1.1.2.1
  have ht2 : ∀ n, T2Space (G n) := fun n ↦ (h n).1.1.1.2.2.2
  obtain ⟨n, j, r, hj, hji, hr, hrj, hrr, hmono, hu, hv⟩ := GraphLimits.exists_retraction G f i
    (fun n ↦ (h n).2.2.2) (fun n ↦ (h n).2.1) (fun n ↦ (h n).2.2.1.continuous) φ
    (U := {x | ht x < 0}) (V := {x | 1 / 2 < ht x}) (isOpen_Iio.preimage continuous_ht)
    (isOpen_Ioi.preimage continuous_ht)
    ⟨arc seqSet true (-1), by
      change ht (arc seqSet true (-1)) < 0
      rw [ht_arc (by simp)]
      norm_num⟩
    ⟨arc seqSet true 1, by
      change 1 / 2 < ht (arc seqSet true 1)
      rw [ht_arc (by simp)]
      norm_num⟩
  exact not_retraction (h n).1 hj hji hr hrj hrr hmono hu hv

end TopologyByExample.OpenProblems.Resolved.CircleString
