/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle002
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TinyBundle028

/-!
# Connectedness and covering properties of Rudin's manifold

Every chart of Rudin's nonmetrizable manifold meets the open upper square, so the manifold is path
connected. The reciprocal of the first coordinate is a continuous unbounded function, and the
horizontal segments of the upper square are uncountably many disjoint connected sets.

If closed sets of lower points decrease to the empty set, then only countably many abscissae are
limits of all of them. This makes the lower square countably metacompact. The upper square is a
countable union of closed metrizable sets, so the manifold is countably metacompact, and by
normality it is countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold

open Req

/-- Rudin's manifold is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace Space := by
  have : PathConnectedSpace I :=
    isPathConnected_iff_pathConnectedSpace.1 ((convex_Ioo (0 : ℝ) 1).isPathConnected ⟨1 / 2, by
      norm_num⟩)
  have hD (d e : D) : Joined d e := PathConnectedSpace.joined d e
  have h (z : Space) : ∃ d : D, Joined z (incl false d) := by
    obtain ⟨i, ⟨x, y⟩, rfl⟩ := run_cover z
    obtain ⟨x', -, hx'⟩ := (sheet_good i).gap (show (x : I) < ⟨(x.val + 1) / 2, by
      constructor <;> linarith [x.property.1, x.property.2]⟩ from by
        change x.val < (x.val + 1) / 2
        linarith [x.property.2])
    refine ⟨(x', (sheet i x').2 y), ?_⟩
    have := (hD (x, y) (x', y)).map (continuous_run i)
    rwa [show run (sheet i) (x', y) = incl false (x', (sheet i x').2 y) by
      simp only [run, hx']] at this
  refine ⟨fun z w ↦ ?_⟩
  obtain ⟨d, hd⟩ := h z
  obtain ⟨e, he⟩ := h w
  exact hd.trans (((hD d e).map (continuous_run none)).trans he.symm)

/-- The reciprocal of the first coordinate is unbounded on Rudin's manifold. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Space := fun h ↦ by
  have hc : Continuous fun z : Space ↦ (z.pos.1.val)⁻¹ := by
    refine Continuous.inv₀ ?_ fun z ↦ z.pos.1.property.1.ne'
    have h1 : Continuous fun z : Space ↦ ((flat z).1 : ℝ) :=
      continuous_subtypeVal.comp (continuous_fst.comp continuous_flat)
    exact h1
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨_, hc⟩).1
  have hpos : (0 : ℝ) < |M| + 2 := by positivity
  have h1 : ((|M| + 2)⁻¹)⁻¹ ≤ M := hM ⟨incl false (⟨(|M| + 2)⁻¹, inv_pos.2 hpos,
    inv_lt_one_of_one_lt₀ (by linarith [abs_nonneg M])⟩, mid), rfl⟩
  rw [inv_inv] at h1
  linarith [le_abs_self M]

/-- Rudin's manifold has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  have : PreconnectedSpace I := isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioo
  have : Uncountable I := by
    rw [← not_countable_iff, countable_coe_iff, ← Cardinal.le_aleph0_iff_set_countable,
      Cardinal.mk_Ioo_real zero_lt_one, not_le]
    exact Cardinal.aleph0_lt_continuum
  refine TailCleanupMainClosures.not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun y : I ↦ range fun x : I ↦ incl false (x, y)) (fun y z hyz ↦ ?_) (fun y ↦ ?_) fun y h ↦ ?_
  · refine disjoint_left.2 ?_
    rintro _ ⟨x, rfl⟩ ⟨x', h⟩
    exact hyz (congrArg (fun w ↦ w.pos.2) h).symm
  · exact isPreconnected_range ((continuous_run none).comp (by fun_prop : Continuous fun x : I ↦
      (x, y)))
  · obtain ⟨a, b, hab⟩ := exists_pair_ne I
    exact hab (congrArg (fun w ↦ w.pos.1) (h ⟨a, rfl⟩ ⟨b, rfl⟩))

/-- The abscissae that are limits of every member of a decreasing sequence of closed sets of lower
points with empty intersection form a countable set. -/
private theorem countable_iInter_edge {F : ℕ → Set Space} (hF : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅) : (⋂ n, edge true (F n)).Countable := by
  by_contra hT
  obtain ⟨Q, hQc, hQT, hQd⟩ := TopologicalSpace.exists_countable_dense_subset (⋂ n, edge true (F n))
  have hQn : Q.Nonempty := by
    by_contra! h
    rw [h, closure_empty, subset_empty_iff] at hQd
    exact hT (hQd ▸ countable_empty)
  obtain ⟨q, rfl⟩ := hQc.exists_eq_range hQn
  have hex (k : ℕ) : ∃ d ∈ part true (F k), dist d.1 (q (Nat.unpair k).1) < 1 / ((k : ℝ) + 1) := by
    have h1 : axis (q (Nat.unpair k).1) ∈ closure (place true '' part true (F k)) :=
      mem_iInter.1 (hQT (mem_range_self _)) k
    obtain ⟨_, ⟨d, hd, rfl⟩, h2⟩ := Metric.mem_closure_iff.1 h1 _
      (Nat.one_div_pos_of_nat (α := ℝ) (n := k))
    refine ⟨d, hd, lt_of_le_of_lt ?_ h2⟩
    rw [dist_comm]
    exact le_max_left _ _
  choose h hhF hhd using hex
  have hsub : (⋂ n, edge true (F n)) ⊆ trace true (range h) := by
    refine hQd.trans (closure_minimal ?_ (trace_closed true _))
    rintro _ ⟨j, rfl⟩
    refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨_, ⟨h (Nat.pair j n), mem_range_self _, rfl⟩, ?_⟩
    have h1 := hhd (Nat.pair j n)
    rw [Nat.unpair_pair, dist_comm] at h1
    have h2 : 1 / ((Nat.pair j n : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.succ_le_succ (Nat.right_le_pair j n))
    refine (max_lt (h1.trans_le (h2.trans hn.le)) ?_ : max _ _ < ε)
    change dist (0 : ℝ) 0 < ε
    rwa [dist_self]
  let r : Req := ⟨(true, h, h), by simp, fun hc ↦ hT (hc.mono (subset_inter hsub hsub))⟩
  obtain ⟨w, hw⟩ := hits r
  have ht : Tendsto (fun n ↦ incl true (w.d n)) atTop (𝓝 (incl true (r.tag, mid))) := by
    have h1 : Tendsto (fun n ↦ run (sheet (some r.tag)) ((w.d n).1, mid)) atTop
        (𝓝 (incl true (r.tag, mid))) := by
      rw [← run_anchor]
      exact ((continuous_run _).tendsto _).comp (w.lim.prodMk_nhds tendsto_const_nhds)
    refine h1.congr fun n ↦ ?_
    simp only [run, sheet, (hw n).1, (hw n).2, Prod.mk.eta]
    rfl
  have hmem : incl true (r.tag, mid) ∈ ⋂ n, F n := mem_iInter.2 fun m ↦ by
    refine (hF m).mem_of_tendsto ht ?_
    have h1 : {n | (w.d n).1 ∈ (fun i ↦ (h i).1) '' Iio m}.Finite :=
      ((finite_Iio m).image _).preimage w.inc.injective.injOn
    have h2 : ∀ᶠ n in atTop, (w.d n).1 ∉ (fun i ↦ (h i).1) '' Iio m := by
      rw [← Nat.cofinite_eq_atTop]
      exact h1.compl_mem_cofinite
    refine h2.mono fun n hn ↦ ?_
    have h3 : w.d n ∈ range h := by
      have h4 := w.mem n
      have h5 : r.side n = h := by
        unfold side
        split_ifs <;> rfl
      rwa [h5] at h4
    obtain ⟨i, hi⟩ := h3
    have him : m ≤ i := by
      by_contra! h4
      exact hn ⟨i, h4, by rw [← hi]⟩
    rw [← hi]
    exact ha him (hhF i)
  exact (he ▸ hmem : _ ∈ (∅ : Set Space))

private abbrev Lower := range (incl true)

private theorem isClosed_lower : IsClosed Lower := by
  have h : Lower = {z | (flat z).2 = 0} := by
    ext z
    obtain ⟨b, x, y⟩ := z
    cases b
    · simp only [mem_range, incl, mem_ofPred_eq, flat, place, Bool.false_eq_true, ↓reduceIte,
        y.property.1.ne', iff_false, not_exists]
      intro d hd
      exact Bool.false_ne_true (congrArg Space.below hd).symm
    · simp only [mem_range, incl, mem_ofPred_eq, flat, place, ↓reduceIte, iff_true]
      exact ⟨_, rfl⟩
  rw [h]
  exact isClosed_eq (continuous_snd.comp continuous_flat) continuous_const

private theorem continuous_abscissa : Continuous fun z : Space ↦ z.pos.1 := by
  have h : Continuous fun z : Space ↦ (flat z).1 := continuous_fst.comp continuous_flat
  exact h

private theorem mem_edge {S : Set Space} {d : D} (h : incl true d ∈ S) : d.1 ∈ edge true S :=
  subset_closure ⟨d, h, rfl⟩

private theorem isSigmaCompact_fibres {T : Set I} (hT : T.Countable) :
    IsSigmaCompact {z : Space | z.below = true ∧ z.pos.1 ∈ T} := by
  have : LocallyCompactSpace I := isOpen_Ioo.locallyCompactSpace
  have h : {z : Space | z.below = true ∧ z.pos.1 ∈ T} =
      ⋃ a ∈ T, range fun y ↦ run (sheet (some a)) (a, y) := by
    ext z
    simp only [mem_ofPred_eq, mem_iUnion, mem_range, run_anchor, exists_prop]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨_, h2, z.pos.2, Space.ext h1.symm rfl⟩
    · rintro ⟨a, ha, y, rfl⟩
      exact ⟨rfl, ha⟩
  rw [h]
  refine isSigmaCompact_biUnion hT fun a _ ↦ ?_
  rw [← image_univ]
  exact isSigmaCompact_univ.image ((continuous_run _).comp (by fun_prop))

private theorem countablyMetacompactSpace_lower : CountablyMetacompactSpace Lower := by
  refine countablyMetacompactSpace_of_exists_closed_shrinking fun G hG hGo hGu ↦ ?_
  let F (n : ℕ) : Set Space := Subtype.val '' (G n)ᶜ
  have hF (n : ℕ) : IsClosed (F n) :=
    isClosed_lower.isClosedEmbedding_subtypeVal.isClosedMap _ (hGo n).isClosed_compl
  have ha : Antitone F := fun m n hmn ↦ image_mono (compl_subset_compl.2 (hG hmn))
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun z hz ↦ ?_
    rw [mem_iInter] at hz
    obtain ⟨w, -, rfl⟩ := hz 0
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hGu ▸ mem_univ w : w ∈ ⋃ n, G n)
    obtain ⟨w', hw', h⟩ := hz n
    exact hw' (Subtype.ext h ▸ hn)
  let E (n : ℕ) : Set I := edge true (F n)
  have hE : Antitone E := fun m n hmn ↦
    preimage_mono (closure_mono (image_mono (preimage_mono (ha hmn))))
  obtain ⟨K', hK', hKu'⟩ := isSigmaCompact_fibres (countable_iInter_edge hF ha he)
  let K (j : ℕ) : Set Lower := Subtype.val ⁻¹' K' j
  have hK (j : ℕ) : IsCompact (K j) :=
    isClosed_lower.isClosedEmbedding_subtypeVal.isCompact_preimage (hK' j)
  have hKu : ⋃ j, K j = Subtype.val ⁻¹' {z : Space | z.below = true ∧ z.pos.1 ∈ ⋂ n, E n} := by
    rw [← hKu', preimage_iUnion]
  let V (n : ℕ) : Set I := Metric.thickening (1 / ((n : ℝ) + 1)) (E n)
  refine ⟨fun n ↦ {z : Lower | z.val.pos.1 ∉ V n} ∪ ⋃ j ∈ {j | j ≤ n ∧ K j ⊆ G n}, K j,
    fun n ↦ ?_, fun n ↦ ?_, ?_⟩
  · have hfin : {j | j ≤ n ∧ K j ⊆ G n}.Finite := (finite_Iic n).subset fun j hj ↦ hj.1
    refine IsClosed.union ?_ (hfin.isClosed_biUnion fun j _ ↦ (hK j).isClosed)
    exact Metric.isOpen_thickening.isClosed_compl.preimage
      (continuous_abscissa.comp continuous_subtypeVal)
  · refine union_subset (fun z hz ↦ ?_) (iUnion₂_subset fun j hj ↦ hj.2)
    by_contra hzG
    obtain ⟨_, d, rfl⟩ := z
    exact hz (Metric.self_subset_thickening (by positivity) _ (mem_edge ⟨_, hzG, rfl⟩))
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.2 ?_
    by_cases hz : z.val.pos.1 ∈ ⋂ n, E n
    · have h1 : z ∈ ⋃ j, K j := by
        rw [hKu]
        obtain ⟨_, d, rfl⟩ := z
        exact ⟨rfl, hz⟩
      obtain ⟨j, hj⟩ := mem_iUnion.1 h1
      obtain ⟨n, hn⟩ := (hK j).elim_directed_cover G hGo (hGu ▸ subset_univ _)
        hG.directed_le
      exact ⟨max j n, Or.inr (mem_biUnion (⟨le_max_left _ _, hn.trans (hG (le_max_right _ _))⟩ :
        j ∈ {i | i ≤ max j n ∧ K i ⊆ G (max j n)}) hj)⟩
    · rw [mem_iInter, not_forall] at hz
      obtain ⟨m, hm⟩ := hz
      have h1 : z.val.pos.1 ∉ closure (E m) := by
        have h2 : IsClosed (E m) := trace_closed true _
        rwa [h2.closure_eq]
      rw [Metric.closure_eq_iInter_thickening, mem_iInter₂, not_forall₂] at h1
      obtain ⟨δ, hδ, h1⟩ := h1
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
      refine ⟨max m n, Or.inl fun h2 ↦ h1 ?_⟩
      refine Metric.thickening_mono ?_ _ (Metric.thickening_subset_of_subset _
        (hE (le_max_left m n)) h2)
      refine (one_div_le_one_div_of_le (by positivity) ?_).trans hn.le
      exact_mod_cast Nat.succ_le_succ (le_max_right m n)

/-- Rudin's manifold is countably metacompact. -/
private theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  refine countablyMetacompactSpace_of_countable_closed_cover
    (fun k ↦ Nat.casesOn k Lower fun n ↦ {z | 1 / ((n : ℝ) + 1) ≤ (flat z).2})
    (fun k ↦ ?_) ?_ fun k ↦ ?_
  · cases k with
    | zero => exact isClosed_lower
    | succ n => exact isClosed_le continuous_const (continuous_snd.comp continuous_flat)
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.2 ?_
    obtain ⟨b, x, y⟩ := z
    cases b
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt y.property.1
      exact ⟨n + 1, hn.le⟩
    · exact ⟨0, (x, y), rfl⟩
  · cases k with
    | zero => exact countablyMetacompactSpace_lower
    | succ n =>
      change CountablyMetacompactSpace {z : Space | 1 / ((n : ℝ) + 1) ≤ (flat z).2}
      have hsub : {z : Space | 1 / ((n : ℝ) + 1) ≤ (flat z).2} ⊆ range (run (sheet none)) := by
        rintro ⟨b, d⟩ hz
        cases b
        · exact ⟨d, rfl⟩
        · exact absurd (show 1 / ((n : ℝ) + 1) ≤ 0 from hz) (not_le.2 (by positivity))
      have : MetrizableSpace (range (run (sheet none))) :=
        (embedding_run none).isEmbedding.toHomeomorph.symm.isEmbedding.metrizableSpace
      have := (IsEmbedding.inclusion hsub).metrizableSpace
      infer_instance

/-- Rudin's manifold is countably paracompact. -/
theorem countablyParacompactSpace : CountablyParacompactSpace Space := by
  have := normal_hausdorff.1
  have := countablyMetacompactSpace
  exact countablyParacompactSpace_of_normal_countablyMetacompact

end TopologyByExample.RudinManifold
