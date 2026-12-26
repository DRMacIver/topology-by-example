/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrARayEnds
import all TopologyByExample.OpenProblems.Resolved.PieceCarrier
import all TopologyByExample.OpenProblems.Resolved.GraphSpaces
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import TopologyByExample.OpenProblems.Resolved.SymmetricPeano
import Mathlib.Analysis.Convex.Contractible
import TopologyByExample.OpenProblems.Resolved.SymmetricDendrites
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.UnitInterval
import Mathlib.Tactic

/-!
# Second symmetric products of compactifications of the ray

This file treats the case `n = 2` of the theorem on symmetric products of compactifications of the
ray. Let `X` be a compactification of `[0, ∞)`, let `Y` be a metric continuum, and let the second
symmetric products of `X` and `Y` be homeomorphic.

If the remainder of `X` is a point, then `X` is an arc and `Y` is a dendrite all of whose points are
ordinary. If the remainder has two points and the part of `Y` corresponding to the ray has no end,
then each set `{0, x}`, `x ∈ X`, corresponds to a singleton `{θ x}`. Near `{0, k}`, with `k` in the
remainder, each set `{t, x}` is joined to `{0, x}` in a small set. This contradicts the fact that
the ray `θ` returns to a neighbourhood of `θ k` infinitely often.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {j : Ici (0 : ℝ) → X}

theorem dendriteSpace_unitInterval : DendriteSpace I := by
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  have : ContractibleSpace (SymmetricProductSpace I 1) := SymmetricProducts.contractibleSpace
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    noSimpleClosedCurve rimFinite_unitInterval (n := 1)⟩

/-- Initial segments of the ray are compact. -/
theorem isCompact_segment (hj : Continuous j) (r : ℝ) : IsCompact (j '' {s | (s : ℝ) ≤ r}) := by
  refine IsCompact.image ?_ hj
  rw [Subtype.isCompact_iff]
  refine (isCompact_Icc (a := (0 : ℝ)) (b := r)).of_isClosed_subset ?_ ?_
  · rw [show Subtype.val '' {s : Ici (0 : ℝ) | (s : ℝ) ≤ r} = Icc 0 r from ?_]
    · exact isClosed_Icc
    · ext s
      constructor
      · rintro ⟨s, hs, rfl⟩
        exact ⟨s.property, hs⟩
      · exact fun hs ↦ ⟨⟨s, hs.1⟩, hs.2, rfl⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨s.property, hs⟩

/-- The ray returns to each neighbourhood of a point of the remainder. -/
public theorem exists_late [T2Space X] (hj : Continuous j) (hjd : Dense (range j)) {k : X}
    (hk : k ∉ range j) {O : Set X} (hO : IsOpen O) (hkO : k ∈ O) (r : ℝ) :
    ∃ s : Ici (0 : ℝ), r < s ∧ j s ∈ O := by
  obtain ⟨_, ⟨hx, hx'⟩, s, rfl⟩ := hjd.inter_open_nonempty (O ∩ (j '' {s | (s : ℝ) ≤ r})ᶜ)
    (hO.inter (isCompact_segment hj r).isClosed.isOpen_compl)
    ⟨k, hkO, fun ⟨s, _, h⟩ ↦ hk ⟨s, h⟩⟩
  exact ⟨s, not_le.1 fun h ↦ hx' ⟨s, h, rfl⟩, hx⟩

/-- If the remainder is a point, then the compactification is an arc. -/
theorem nonempty_homeomorph_unitInterval [T2Space X] [CompactSpace X] (hj : IsEmbedding j)
    (ho : IsOpen (range j)) {k : X} (hk : k ∉ range j) (hK : ∀ x, x ∉ range j → x = k) :
    Nonempty (X ≃ₜ I) := by
  classical
  have hjo : IsOpenEmbedding j := ⟨hj, ho⟩
  have hpos : ∀ s : Ici (0 : ℝ), (0 : ℝ) < 1 + s := fun s ↦ by
    have : (0 : ℝ) ≤ s := s.property
    linarith
  -- the inverse homeomorphism
  let u : Ici (0 : ℝ) → I := fun s ↦ ⟨s / (1 + s), div_nonneg s.property (hpos s).le,
    (div_le_one (hpos s)).2 (by linarith)⟩
  have hu : Continuous u := (continuous_subtypeVal.div (by fun_prop)
    fun s ↦ (hpos s).ne').subtype_mk _
  have hu1 : ∀ s, (u s : ℝ) < 1 := fun s ↦ (div_lt_one (hpos s)).2 (by linarith)
  have hui : Function.Injective u := by
    intro s t h
    have h1 : (s : ℝ) / (1 + s) = t / (1 + t) := congrArg Subtype.val h
    rw [div_eq_div_iff (hpos s).ne' (hpos t).ne'] at h1
    exact Subtype.ext (by linarith)
  let f : X → I := fun x ↦ if h : ∃ s, j s = x then u h.choose else 1
  have hfj : ∀ s, f (j s) = u s := fun s ↦ by
    have h : ∃ t, j t = j s := ⟨s, rfl⟩
    dsimp only [f]
    rw [dite_eq_left h, hj.injective h.choose_spec]
  have hfk : f k = 1 := dite_eq_right hk
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    by_cases hx : x ∈ range j
    · obtain ⟨s, rfl⟩ := hx
      rw [ContinuousAt, ← hjo.map_nhds_eq, tendsto_map'_iff, hfj]
      exact hu.continuousAt.tendsto.congr fun t ↦ (hfj t).symm
    · rw [hK x hx, ContinuousAt, hfk]
      refine (Metric.nhds_basis_ball.tendsto_right_iff).2 fun ε hε ↦ ?_
      have h1 : (j '' {s | (s : ℝ) ≤ 1 / ε})ᶜ ∈ 𝓝 k :=
        (isCompact_segment hj.continuous _).isClosed.isOpen_compl.mem_nhds
          fun ⟨s, _, h⟩ ↦ hk ⟨s, h⟩
      filter_upwards [h1] with z hz
      by_cases hz' : z ∈ range j
      · obtain ⟨s, rfl⟩ := hz'
        have h2 : 1 / ε < s := not_le.1 fun h ↦ hz ⟨s, h, rfl⟩
        rw [hfj, Metric.mem_ball, dist_comm, Subtype.dist_eq, Real.dist_eq, Icc.coe_one,
          abs_of_pos (sub_pos.2 (hu1 s))]
        have h3 : 1 - (u s : ℝ) = 1 / (1 + s) := by
          change 1 - (s : ℝ) / (1 + s) = _
          rw [eq_div_iff (hpos s).ne', sub_mul, div_mul_cancel₀ _ (hpos s).ne']
          ring
        rw [h3, div_lt_iff₀ (hpos s)]
        rw [div_lt_iff₀ hε] at h2
        nlinarith
      · rw [hK z hz', hfk]
        exact Metric.mem_ball_self hε
  have hfi : Function.Injective f := by
    intro x y h
    by_cases hx : x ∈ range j
    · obtain ⟨s, rfl⟩ := hx
      by_cases hy : y ∈ range j
      · obtain ⟨t, rfl⟩ := hy
        rw [hfj, hfj] at h
        rw [hui h]
      · rw [hK y hy, hfj, hfk] at h
        exact absurd (congrArg Subtype.val h) (hu1 s).ne
    · by_cases hy : y ∈ range j
      · obtain ⟨t, rfl⟩ := hy
        rw [hK x hx, hfj, hfk] at h
        exact absurd (congrArg Subtype.val h.symm) (hu1 t).ne
      · rw [hK x hx, hK y hy]
  have hfs : Function.Surjective f := by
    intro t
    by_cases ht : t = 1
    · exact ⟨k, hfk.trans ht.symm⟩
    · have h1 : (0 : ℝ) < 1 - t := sub_pos.2 (lt_of_le_of_ne t.property.2
        fun h ↦ ht (Subtype.ext h))
      refine ⟨j ⟨t / (1 - t), div_nonneg t.property.1 h1.le⟩, ?_⟩
      rw [hfj]
      refine Subtype.ext ?_
      change ((t : ℝ) / (1 - t)) / (1 + t / (1 - t)) = t
      have h2 : 1 + (t : ℝ) / (1 - t) = 1 / (1 - t) := by
        rw [eq_div_iff h1.ne', add_mul, div_mul_cancel₀ _ h1.ne']
        ring
      rw [h2, div_div_div_cancel_right₀ h1.ne', div_one]
  exact ⟨hf.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hfi, hfs⟩)⟩

/-- The points of the second symmetric product of an arc are good. -/
theorem good_two [CompactSpace X] [T2Space X] {f : X → ℝ} (hf : Continuous f)
    (hfi : Function.Injective f) (A : SymmetricProductSpace X 2) : Good 2 A := by
  let ψ : SymmetricProductSpace X 2 → Fin 2 → ℝ := fun A ↦ ![sInf (f '' pts A), sSup (f '' pts A)]
  have h1 : ∀ x : Fin 2 → X, ψ (tuple x) = ![min (f (x 0)) (f (x 1)), max (f (x 0)) (f (x 1))] := by
    intro x
    have h2 : f '' pts (tuple x) = {f (x 0), f (x 1)} := by
      rw [pts_tuple, ← range_comp]
      ext t
      simp [Fin.exists_fin_two, eq_comm]
    simp only [ψ, h2, csInf_pair, csSup_pair]
  have hq : IsQuotientMap (tuple (X := X) (n := 2)) :=
    continuous_tuple.isClosedMap.isQuotientMap continuous_tuple surjective_tuple
  refine ⟨univ, univ_mem, ψ, Continuous.continuousOn ?_, fun A _ B _ h ↦ ?_⟩
  · rw [hq.continuous_iff]
    refine Continuous.congr (f := fun x : Fin 2 → X ↦
      ![min (f (x 0)) (f (x 1)), max (f (x 0)) (f (x 1))]) ?_ fun x ↦ (h1 x).symm
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact (hf.comp (continuous_apply 0)).min (hf.comp (continuous_apply 1))
    · exact (hf.comp (continuous_apply 0)).max (hf.comp (continuous_apply 1))
  · obtain ⟨x, rfl⟩ := surjective_tuple A
    obtain ⟨y, rfl⟩ := surjective_tuple B
    rw [h1, h1] at h
    have h2 : min (f (x 0)) (f (x 1)) = min (f (y 0)) (f (y 1)) := congrFun h 0
    have h3 : max (f (x 0)) (f (x 1)) = max (f (y 0)) (f (y 1)) := congrFun h 1
    have h4 : ∀ z : Fin 2 → X, range z = {z 0, z 1} := fun z ↦ by
      ext t
      simp [Fin.exists_fin_two, eq_comm]
    refine pts_injective ?_
    rw [pts_tuple, pts_tuple, h4, h4]
    rcases le_total (f (x 0)) (f (x 1)) with h5 | h5 <;>
      rcases le_total (f (y 0)) (f (y 1)) with h6 | h6 <;>
      simp only [h5, h6, min_eq_left, min_eq_right, max_eq_left, max_eq_right] at h2 h3 <;>
      simp only [hfi h2, hfi h3, pair_comm]

variable [T2Space X] [CompactSpace X] [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y]
  [Nontrivial Y]

/-- The case of a remainder with one point. -/
public theorem exists_ray_of_point_remainder (hj : IsEmbedding j) (ho : IsOpen (range j))
    (hjd : Dense (range j)) (Φ : SymmetricProductSpace X 2 ≃ₜ SymmetricProductSpace Y 2) {k : X}
    (hk : k ∉ range j) (hK : ∀ x, x ∉ range j → x = k) :
    ∃ r : Ici (0 : ℝ) → Y, IsEmbedding r ∧ Dense (range r) ∧ IsOpen (range r) := by
  obtain ⟨e⟩ := nonempty_homeomorph_unitInterval hj ho hk hK
  have hW : IsPiece 2 (Φ '' raySets 2 j) := (isPiece_raySets hj ho hjd).map Φ
  have hD : DendriteSpace Y := SymmetricDendrites.dendriteSpace_of_homeomorph (n := 2)
    dendriteSpace_unitInterval ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩,
      inferInstance⟩ ((congr e).symm.trans Φ)
  have := hD.2.2.2.1
  have : LocallyPathConnectedSpace Y := by
    let := metrizableSpaceMetric Y
    exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have hord : ∀ y : Y, Ordinary y := fun y ↦ ordinary_of_good (n := 2) (hasArcs_of_isPiece hW)
    isOpen_univ (fun A _ ↦ by
      rw [← Φ.apply_symm_apply A]
      exact (good_two (continuous_subtypeVal.comp e.continuous)
        (Subtype.val_injective.comp e.injective) _).map Φ) (mem_univ (tuple fun _ ↦ y)) ⟨0, rfl⟩
  obtain ⟨y₀, -⟩ := exists_ne (Classical.arbitrary Y)
  obtain ⟨w, hw, -⟩ := TreeMaps.exists_endpoint_beyond hD y₀ y₀
  have : SeparableSpace Y := by
    let := metrizableSpaceMetric Y
    infer_instance
  refine exists_ray hord (y := w) fun J hJ hJi hJw ↦ ?_
  have h1 : Continuous fun t : I ↦ J (2 * (t : ℝ) - 1) := by fun_prop
  have h2 : Function.Injective fun t : I ↦ J (2 * (t : ℝ) - 1) := fun s t h ↦
    Subtype.ext (by linarith [hJi h])
  rcases hw _ (h1.isClosedEmbedding h2).isEmbedding ⟨1 / 2, by norm_num, by norm_num⟩ (by
      rw [← hJw]
      norm_num) with h3 | h3
  · have := congrArg Subtype.val h3
    norm_num at this
  · have := congrArg Subtype.val h3
    norm_num at this

omit [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y] [Nontrivial Y] in
/-- A continuous family of finite sets, one of them a singleton, has a connected union. -/
public theorem isPreconnected_union {Z : Type} [TopologicalSpace Z] {n : ℕ}
    {f : Z → SymmetricProductSpace Y n} (hf : Continuous f) {S : Set Z} (hS : IsPreconnected S)
    {z₀ : Z} (hz₀ : z₀ ∈ S) {y₀ : Y} (hy₀ : pts (f z₀) = {y₀}) :
    IsPreconnected (⋃ z ∈ S, pts (f z)) := by
  have hy : y₀ ∈ ⋃ z ∈ S, pts (f z) := mem_iUnion₂.2 ⟨z₀, hz₀, by rw [hy₀]; rfl⟩
  have key : ∀ G H : Set Y, IsOpen G → IsOpen H → (⋃ z ∈ S, pts (f z)) ⊆ G ∪ H → y₀ ∈ G →
      ((⋃ z ∈ S, pts (f z)) ∩ H).Nonempty → ((⋃ z ∈ S, pts (f z)) ∩ (G ∩ H)).Nonempty := by
    intro G H hG hH hc hyG ⟨y, hy, hyH⟩
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.1 hy
    obtain ⟨z', hz', h1, x, hx, hxH⟩ := hS _ _ ((isOpen_subset hG).preimage hf)
      ((isOpen_meets hH).preimage hf) (fun z hz ↦ by
        by_cases h : pts (f z) ⊆ G
        · exact Or.inl h
        · obtain ⟨x, hx, hxG⟩ := not_subset.1 h
          exact Or.inr ⟨x, hx, (hc (mem_iUnion₂.2 ⟨z, hz, hx⟩)).resolve_left hxG⟩)
      ⟨z₀, hz₀, by rw [mem_preimage, mem_ofPred_eq, hy₀]; exact singleton_subset_iff.2 hyG⟩
      ⟨z, hz, y, hyz, hyH⟩
    exact ⟨x, mem_iUnion₂.2 ⟨z', hz', hx⟩, h1 hx, hxH⟩
  intro G H hG hH hc h2 h3
  rcases hc hy with h | h
  · exact key G H hG hH hc h h3
  · rw [inter_comm G H]
    exact key H G hH hG (by rwa [union_comm]) h h2

omit [CompactSpace X] in
/-- A compactification of the ray whose remainder has two points is not locally connected. -/
public theorem not_locallyConnectedSpace (hj : IsEmbedding j) (ho : IsOpen (range j))
    (hjd : Dense (range j)) {k k' : X} (hk : k ∉ range j) (hk' : k' ∉ range j) (hkk : k ≠ k') :
    ¬ LocallyConnectedSpace X := by
  intro hlc
  have hjo : IsOpenEmbedding j := ⟨hj, ho⟩
  obtain ⟨U, V, hU, hV, hkU, hkV, hd⟩ := t2_separation hkk
  obtain ⟨C, hCU, hCo, hkC, hC⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc k U
    (hU.mem_nhds hkU)
  obtain ⟨s₁, -, hs₁⟩ := exists_late hj.continuous hjd hk hCo hkC 0
  obtain ⟨s, hs, hsV⟩ := exists_late hj.continuous hjd hk' hV hkV s₁
  obtain ⟨s₂, hs₂, hs₂C⟩ := exists_late hj.continuous hjd hk hCo hkC s
  have h1 : IsOpen (j '' {t | (t : ℝ) < s}) :=
    hjo.isOpenMap _ (isOpen_lt continuous_subtypeVal continuous_const)
  have h2 : IsOpen (j '' {t | (t : ℝ) ≤ s})ᶜ :=
    (isCompact_segment hj.continuous _).isClosed.isOpen_compl
  obtain ⟨x, -, ⟨t, ht, rfl⟩, hx⟩ := hC.isPreconnected _ _ h1 h2 (fun x hx ↦ by
      by_cases h : x ∈ j '' {t | (t : ℝ) ≤ s}
      · obtain ⟨t, ht, rfl⟩ := h
        refine Or.inl ⟨t, show (t : ℝ) < s from lt_of_le_of_ne ht fun h ↦ ?_, rfl⟩
        rw [Subtype.ext h] at hx
        exact disjoint_left.1 hd (hCU hx) hsV
      · exact Or.inr h)
    ⟨_, hs₁, s₁, hs, rfl⟩ ⟨_, hs₂C, fun ⟨t, ht, h⟩ ↦ by
      rw [hj.injective h] at ht
      exact absurd (show (s₂ : ℝ) ≤ s from ht) (not_le.2 hs₂)⟩
  exact hx ⟨t, (show (t : ℝ) < s from ht).le, rfl⟩

omit [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y] [Nontrivial Y] [CompactSpace X] in
/-- If there are no ends, then the sets `{0, x}` correspond to singletons. -/
public theorem exists_theta [T2Space Y] (hj : IsEmbedding j) (ho : IsOpen (range j))
    (hjd : Dense (range j)) (Φ : SymmetricProductSpace X 2 ≃ₜ SymmetricProductSpace Y 2)
    (hno : ∀ y ∈ carrier (Φ '' raySets 2 j), ¬ IsEnd y) :
    ∃ θ : X → Y, Continuous θ ∧ Function.Injective θ ∧
      (∀ x, pts (Φ (tuple ![j ⟨0, le_refl 0⟩, x])) = {θ x}) ∧
      ∀ s : Ici (0 : ℝ), 0 < (s : ℝ) → θ (j s) ∈ carrier (Φ '' raySets 2 j) := by
  let P : X → SymmetricProductSpace X 2 := fun x ↦ tuple ![j ⟨0, le_refl 0⟩, x]
  have hP : Continuous P := continuous_tuple.comp (continuous_pi fun i ↦ by
    fin_cases i
    · exact continuous_const
    · exact continuous_id)
  have hPp : ∀ x, pts (P x) = {j ⟨0, le_refl 0⟩, x} := fun x ↦ by
    rw [pts_tuple, Matrix.range_cons, Matrix.range_cons, Matrix.range_empty, union_empty,
      singleton_union]
  have hPr : ∀ s : Ici (0 : ℝ), 0 < (s : ℝ) → P (j s) ∈ raySets 2 j := by
    intro s hs
    refine ⟨?_, ?_⟩
    · rw [hPp]
      rintro _ (rfl | rfl) <;> exact mem_range_self _
    · rw [hPp]
      exact ncard_pair fun h ↦ hs.ne (congrArg Subtype.val (hj.injective h))
  have h1 : ∀ x, (pts (Φ (P x))).Subsingleton := by
    have h2 : IsClosed {x | (pts (Φ (P x))).Subsingleton} := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hx
      obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.1 hx
      obtain ⟨U, V, hU, hV, haU, hbV, hd⟩ := t2_separation hab
      filter_upwards [((isOpen_meets (n := 2) hU).preimage (Φ.continuous.comp hP)).mem_nhds
        ⟨a, ha, haU⟩, ((isOpen_meets (n := 2) hV).preimage (Φ.continuous.comp hP)).mem_nhds
        ⟨b, hb, hbV⟩] with z ⟨a', ha', haU'⟩ ⟨b', hb', hbV'⟩ hz
      exact disjoint_left.1 hd haU' (hz ha' hb' ▸ hbV')
    have h3 : Dense (j '' {s | 0 < (s : ℝ)}) := by
      have h4 : Dense {s : Ici (0 : ℝ) | 0 < (s : ℝ)} := by
        have : Nontrivial (Ici (0 : ℝ)) :=
          ⟨⟨0, le_refl 0⟩, ⟨1, zero_le_one⟩, fun h ↦ zero_ne_one (congrArg Subtype.val h)⟩
        have : ConnectedSpace (Ici (0 : ℝ)) := Subtype.connectedSpace isConnected_Ici
        refine (dense_compl_singleton (⟨0, le_refl 0⟩ : Ici (0 : ℝ))).mono fun s hs ↦ ?_
        exact lt_of_le_of_ne s.property fun h ↦ hs (Subtype.ext h.symm)
      exact DenseRange.dense_image hjd hj.continuous h4
    intro x
    refine h2.closure_subset_iff.2 ?_ (h3 x)
    rintro _ ⟨s, hs, rfl⟩
    have h4 := ncard_ne_of_no_end hj ho Φ hno (hPr s hs) (by rw [hPp]; exact Or.inl rfl)
    have h5 := pts_ncard (Φ (P (j s)))
    have := (pts_finite (Φ (P (j s)))).to_subtype
    exact ncard_le_one_iff_subsingleton.1 (by omega)
  have h2 : ∀ x, ∃ y, pts (Φ (P x)) = {y} := fun x ↦
    exists_eq_singleton_iff_nonempty_subsingleton.2 ⟨pts_nonempty _, h1 x⟩
  choose θ hθ using h2
  refine ⟨θ, ?_, ?_, hθ, fun s hs ↦ subset_carrier (𝒲 := Φ '' raySets 2 j)
    ⟨_, hPr s hs, rfl⟩ (by rw [hθ]; rfl)⟩
  · refine continuous_def.2 fun O hO ↦ ?_
    have h4 : θ ⁻¹' O = (fun x ↦ Φ (P x)) ⁻¹' {B | pts B ⊆ O} := by
      ext x
      change θ x ∈ O ↔ pts (Φ (P x)) ⊆ O
      rw [hθ, singleton_subset_iff]
    rw [h4]
    exact (isOpen_subset hO).preimage (Φ.continuous.comp hP)
  · intro x x' h
    have h3 : P x = P x' := Φ.injective (pts_injective (by rw [hθ, hθ, h]))
    have h4 : ({j ⟨0, le_refl 0⟩, x} : Set X) = {j ⟨0, le_refl 0⟩, x'} := by
      rw [← hPp, ← hPp, h3]
    have h5 : x ∈ ({j ⟨0, le_refl 0⟩, x'} : Set X) := h4 ▸ Or.inr rfl
    have h6 : x' ∈ ({j ⟨0, le_refl 0⟩, x} : Set X) := h4 ▸ Or.inr rfl
    rcases h5 with h5 | h5
    · rcases h6 with h6 | h6
      · rw [h5, h6]
      · exact h6.symm
    · exact h5

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
