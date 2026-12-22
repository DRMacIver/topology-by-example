/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableClosureExtras
import all TopologyByExample.Spaces.CountableClosureExtras
import all TopologyByExample.Spaces.CountableClosureInterval

/-!
# Connectedness of the interval refined by deleting sets with countable closure

A neighbourhood in the refined topology is dense in an ordinary neighbourhood. So the refined
interval inherits connectedness and pseudocompactness, but not local connectedness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CountableClosureInterval

open Space

/-- `K` lies between the open and the closed interval with ends `a < b`. -/
private structure Between (K : Set J) (a b : ℝ) : Prop where
  of ::
  lt : a < b
  sub : ∀ x ∈ K, a ≤ x.val ∧ x.val ≤ b
  mem : ∀ x : J, a < x.val → x.val < b → x ∈ K
  zero : 0 ≤ a
  five : b ≤ 5

private theorem Between.uncountable {K : Set J} {a b : ℝ} (h : Between K a b) {U : Set J}
    (hU : IsOpen U) {x : J} (hx : x ∈ U) (hxK : x ∈ K) : ¬(U ∩ K).Countable := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  have h' : x.val ∈ closure (Ioo a b) := by
    rw [closure_Ioo h.lt.ne]
    exact h.sub x hxK
  obtain ⟨y, hy⟩ := mem_closure_iff.mp h' V hV hx
  intro hc
  obtain ⟨z, hz, he⟩ := ((hc.image Subtype.val).dense_compl ℝ).inter_open_nonempty
    _ (hV.inter isOpen_Ioo) ⟨y, hy⟩
  let z' : J := ⟨z, h.zero.trans hz.2.1.le, hz.2.2.le.trans h.five⟩
  exact he ⟨z', ⟨hz.1, h.mem z' hz.2.1 hz.2.2⟩, rfl⟩

private theorem Between.key {K : Set J} {a b : ℝ} (h : Between K a b) {W : Set Space}
    (hW : IsOpen W) {x : Space} (hx : x ∈ W) : ∃ U : Set J, IsOpen U ∧ x.val ∈ U ∧
      ∀ y : Space, y.val ∈ U → y.val ∈ K → ∀ W', IsOpen W' → y ∈ W' →
        ∃ z : Space, z.val ∈ K ∧ z ∈ W ∧ z ∈ W' := by
  obtain ⟨U, C, hU, hxU, -, hC, hs⟩ := hW x hx
  refine ⟨U, hU, hxU, fun y hy hyK W' hW' hyW ↦ ?_⟩
  obtain ⟨U', C', hU', hyU, -, hC', hs'⟩ := hW' y hyW
  have hn := h.uncountable (hU.inter hU') ⟨hy, hyU⟩ hyK
  obtain ⟨z, hz, hzC⟩ := not_subset.mp fun h' ↦ hn ((hC.union hC').mono h')
  exact ⟨mk z, hz.2, hs ⟨hz.1.1, fun h ↦ hzC (.inl h)⟩, hs' ⟨hz.1.2, fun h ↦ hzC (.inr h)⟩⟩

private theorem Between.isPreconnected {K : Set J} {a b : ℝ} (h : Between K a b) :
    IsPreconnected (val ⁻¹' K) := by
  have hK : IsPreconnected K := by
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    refine isPreconnected_Ioo.subset_closure (s := Ioo a b) ?_ ?_
    · intro t ht
      let t' : J := ⟨t, h.zero.trans ht.1.le, ht.2.le.trans h.five⟩
      exact ⟨t', h.mem t' ht.1 ht.2, rfl⟩
    · rw [closure_Ioo h.lt.ne]
      rintro _ ⟨x, hx, rfl⟩
      exact h.sub x hx
  rw [isPreconnected_iff_subset_of_disjoint] at hK ⊢
  intro u v hu hv huv hd
  choose! U hU hxU hUu using fun x (hx : x ∈ u) ↦ h.key hu hx
  choose! V hV hxV hVv using fun x (hx : x ∈ v) ↦ h.key hv hx
  have hd' (z : Space) (hz : z.val ∈ K) (h1 : z ∈ u) (h2 : z ∈ v) : False :=
    (hd ▸ ⟨hz, h1, h2⟩ : z ∈ (∅ : Set Space))
  have hUv (x : Space) (hx : x ∈ u) (y : Space) (hy : y.val ∈ U x) (hyK : y.val ∈ K) :
      y ∉ v := fun hyv ↦ by
    obtain ⟨z, hz, h1, h2⟩ := hUu x hx y hy hyK v hv hyv
    exact hd' z hz h1 h2
  have hVu (x : Space) (hx : x ∈ v) (y : Space) (hy : y.val ∈ V x) (hyK : y.val ∈ K) :
      y ∉ u := fun hyv ↦ by
    obtain ⟨z, hz, h1, h2⟩ := hVv x hx y hy hyK u hu hyv
    exact hd' z hz h2 h1
  refine (hK (⋃ x ∈ u, U x) (⋃ x ∈ v, V x) (isOpen_biUnion hU) (isOpen_biUnion hV) ?_ ?_).imp
    ?_ ?_
  · intro y hy
    exact (show mk y ∈ u ∨ mk y ∈ v from huv (show mk y ∈ val ⁻¹' K from hy)).imp
      (fun h ↦ mem_biUnion h (hxU _ h))
      fun h ↦ mem_biUnion h (hxV _ h)
  · refine eq_empty_of_forall_notMem fun y ⟨hy, h1, h2⟩ ↦ ?_
    obtain ⟨x, hx, h1⟩ := mem_iUnion₂.mp h1
    obtain ⟨x', hx', h2⟩ := mem_iUnion₂.mp h2
    exact (huv (show mk y ∈ val ⁻¹' K from hy)).elim (hVu x' hx' (mk y) h2 hy)
      (hUv x hx (mk y) h1 hy)
  · intro h' y hy
    obtain ⟨x, hx, h1⟩ := mem_iUnion₂.mp (h' hy)
    exact (huv hy).resolve_right (hUv x hx y h1 hy)
  · intro h' y hy
    obtain ⟨x, hx, h1⟩ := mem_iUnion₂.mp (h' hy)
    exact (huv hy).resolve_left (hVu x hx y h1 hy)

private theorem between_univ : Between univ 0 5 :=
  ⟨by norm_num, fun x _ ↦ x.property, fun _ _ _ ↦ trivial, le_rfl, le_rfl⟩

/-- The refined interval is connected. -/
theorem preconnectedSpace : PreconnectedSpace Space := ⟨between_univ.isPreconnected⟩

/-- The refined interval is the union of two disjoint nondegenerate connected subsets. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Space := by
  have h1 : Between {x : J | x.val ≤ 1} 0 1 :=
    ⟨by norm_num, fun x hx ↦ ⟨x.property.1, hx⟩, fun x _ h ↦ h.le, le_rfl, by norm_num⟩
  have h2 : Between {x : J | 1 < x.val} 1 5 :=
    ⟨by norm_num, fun x hx ↦ ⟨le_of_lt hx, x.property.2⟩, fun x h _ ↦ h, by norm_num, le_rfl⟩
  let p (t : ℝ) (h : t ∈ Icc (0 : ℝ) 5) : Space := mk ⟨t, h⟩
  have hp {t s h h'} (he : p t h = p s h') : t = s :=
    congrArg (fun x : Space ↦ x.val.val) he
  refine not_biconnectedSpace_of_partition h1.isPreconnected h2.isPreconnected ?_ ?_ ?_ ?_
  · exact disjoint_left.mpr fun x hx hx' ↦
      (show x.val.val ≤ 1 from hx).not_gt hx'
  · exact eq_univ_of_forall fun x ↦ le_or_gt x.val.val 1
  · intro h
    have := hp (h (x := p 0 (by norm_num)) (show (0 : ℝ) ≤ 1 by norm_num)
      (y := p 1 (by norm_num)) (show (1 : ℝ) ≤ 1 by norm_num))
    norm_num at this
  · intro h
    have := hp (h (x := p 2 (by norm_num)) (show (1 : ℝ) < 2 by norm_num)
      (y := p 3 (by norm_num)) (show (1 : ℝ) < 3 by norm_num))
    norm_num at this

/-- Every continuous real function on the refined interval is continuous in the ordinary
topology, so it is bounded. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  have hc : Continuous fun x : J ↦ f (mk x) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨U, hU, hx, h⟩ := between_univ.key ((Metric.isOpen_ball (x := f (mk x))
      (ε := ε / 2)).preimage f.continuous) (x := mk x) (Metric.mem_ball_self (half_pos hε))
    filter_upwards [hU.mem_nhds hx] with y hy
    obtain ⟨z, -, h1, h2⟩ := h (mk y) hy trivial _ ((Metric.isOpen_ball (x := f (mk y))
      (ε := ε / 2)).preimage f.continuous) (Metric.mem_ball_self (half_pos hε))
    calc dist (f (mk y)) (f (mk x)) ≤ dist (f z) (f (mk y)) + dist (f z) (f (mk x)) :=
          dist_triangle_left _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add h2 h1
      _ = ε := add_halves ε
  have hr : range f = range fun x : J ↦ f (mk x) := by
    ext t
    exact ⟨fun ⟨x, hx⟩ ↦ ⟨x.val, hx⟩, fun ⟨x, hx⟩ ↦ ⟨mk x, hx⟩⟩
  rw [hr]
  exact ⟨(isCompact_range hc).bddAbove, (isCompact_range hc).bddBelow⟩

private theorem continuous_real : Continuous fun x : Space ↦ x.val.val :=
  continuous_subtypeVal.comp continuous_val

/-- The rational points form a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Space := by
  have hi : Function.Injective fun x : Space ↦ x.val.val :=
    fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk (Subtype.ext h)
  refine ⟨(fun x ↦ x.val.val) ⁻¹' range ((↑) : ℚ → ℝ), (countable_range _).preimage hi, ?_⟩
  intro C hC hp x hx y hy
  by_contra hn
  wlog h : x.val.val < y.val.val generalizing x y
  · exact this hy hx (Ne.symm hn) ((not_lt.mp h).lt_of_ne fun h ↦ hn (hi h.symm))
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn h
  obtain ⟨z, hz, he⟩ := (hp.image _ continuous_real.continuousOn).ordConnected.out
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) ⟨h1.le, h2.le⟩
  exact hC hz ⟨q, he.symm⟩

private noncomputable def pt (n : ℕ) : J :=
  ⟨1 / (n + 1), by positivity, ((div_le_one (by positivity)).mpr
    (by linarith [n.cast_nonneg (α := ℝ)])).trans (by norm_num)⟩

private noncomputable def zero : J := ⟨0, by norm_num⟩

private theorem tendsto_pt : Tendsto pt atTop (𝓝 zero) :=
  tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat

private theorem zero_ne_pt (n : ℕ) : zero ≠ pt n := fun h ↦
  (show (0 : ℝ) < 1 / (n + 1) by positivity).ne (congrArg Subtype.val h)

private theorem isOpen_compl_range : IsOpen (range fun n ↦ mk (pt n))ᶜ := by
  refine (closed_subset (C := insert zero (range pt)) tendsto_pt.isCompact_insert_range.isClosed
    ((countable_range _).insert _) ?_).isOpen_compl
  rintro _ ⟨n, rfl⟩
  exact Or.inr ⟨n, rfl⟩

private theorem zero_mem : mk zero ∈ (range fun n ↦ mk (pt n))ᶜ := by
  rintro ⟨n, hn⟩
  exact zero_ne_pt n (congrArg val hn).symm

/-- Deleting a sequence with limit zero gives a neighbourhood of zero that contains no regular
open one. -/
theorem not_semiregularSpace : ¬SemiregularSpace Space := by
  intro h
  obtain ⟨R, hR, h0, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open zero_mem
    isOpen_compl_range
  have hR' : interior (closure R) = R := hR
  obtain ⟨U, hU, h0U, hk⟩ := between_univ.key (hR' ▸ isOpen_interior) h0
  have hUR : val ⁻¹' U ⊆ R := by
    rw [← hR']
    refine interior_maximal (fun y hy ↦ mem_closure_iff.mpr fun W hW hyW ↦ ?_)
      (hU.preimage continuous_val)
    obtain ⟨z, -, h1, h2⟩ := hk y hy trivial W hW hyW
    exact ⟨z, h2, h1⟩
  obtain ⟨n, hn⟩ := (tendsto_pt.eventually (hU.mem_nhds h0U)).exists
  exact hs (hUR (show mk (pt n) ∈ val ⁻¹' U from hn)) ⟨n, rfl⟩

/-- Deleting a sequence with limit zero gives a neighbourhood of zero that contains no connected
one. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  obtain ⟨N, hs, hN, h0, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h _ _
    (isOpen_compl_range.mem_nhds zero_mem)
  obtain ⟨U, C, hU, h0U, -, hC, hUN⟩ := hN _ h0
  obtain ⟨z, hz, hzC⟩ := not_subset.mp fun h' ↦ many hU ⟨zero, h0U⟩
    ((hC.insert zero).mono h')
  have hzN : mk z ∈ N := hUN ⟨hz, fun h ↦ hzC (.inr h)⟩
  have hpos : 0 < z.val := z.property.1.lt_of_ne fun h ↦ hzC (.inl (Subtype.ext h.symm))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  obtain ⟨y, hy, he⟩ := (hc.isPreconnected.image _ continuous_real.continuousOn).ordConnected.out
    (mem_image_of_mem _ h0) (mem_image_of_mem _ hzN)
    ⟨(show (0 : ℝ) ≤ 1 / (n + 1) by positivity), hn.le⟩
  refine hs hy ⟨n, ?_⟩
  exact congrArg mk (Subtype.ext (a1 := pt n) (a2 := y.val) he.symm)

end TopologyByExample.CountableClosureInterval
