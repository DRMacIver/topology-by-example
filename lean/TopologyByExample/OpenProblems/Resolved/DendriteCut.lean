/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.TinyBundle052
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.TinyBundle056
import Mathlib.Topology.Order.LeftRightNhds
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Order.IsLUB

/-!
# Cutting an arc of a dendrite along a sequence

A *forest* is a compact metrizable locally connected space without simple closed curves. For two
points `u ≠ v` in one component of a forest the first-point retraction onto the arc between them
gives a function `h` to the real line with connected fibres (`exists_height`). If a continuous map
`f` has finite fibres with at least two points, there are points on the arc with an increasing
sequence of heights, whose limit is a point of the arc as well, such that `f` takes the same values
at other points, outside the part of the forest between these heights (`exists_cuts`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.DendriteWedge

/-- A compact metrizable locally connected space without simple closed curves. -/
public structure Forest (F : Type*) [TopologicalSpace F] : Prop where
  /-- A forest is compact. -/
  compact : CompactSpace F
  /-- A forest is metrizable. -/
  metrizable : MetrizableSpace F
  /-- A forest is locally connected. -/
  locallyConnected : LocallyConnectedSpace F
  /-- A forest contains no simple closed curve. -/
  noCircle : NoSimpleClosedCurve F

variable {F : Type*} [TopologicalSpace F]

public theorem noSimpleClosedCurve_subtype (hF : NoSimpleClosedCurve F) (S : Set F) :
    NoSimpleClosedCurve S := fun e he ↦
  hF ⟨fun θ ↦ (e θ : F), continuous_subtypeVal.comp e.continuous⟩
    (Subtype.val_injective.comp he)

public theorem Forest.dendrite_component (hF : Forest F) (u : F) :
    DendriteSpace (connectedComponent u) := by
  have := hF.compact
  have := hF.metrizable
  have := hF.locallyConnected
  exact ⟨isCompact_iff_compactSpace.1 isClosed_connectedComponent.isCompact, inferInstance,
    isConnected_iff_connectedSpace.1 isConnected_connectedComponent,
    isOpen_connectedComponent.locallyConnectedSpace, noSimpleClosedCurve_subtype hF.noCircle _⟩

/-- Closed connected subsets of forests are dendrites. -/
public theorem Forest.dendrite_subset (hF : Forest F) {K : Set F} (hK : IsClosed K)
    (hc : IsConnected K) : DendriteSpace K := by
  have := hF.compact
  have := hF.metrizable
  obtain ⟨u, hu⟩ := hc.nonempty
  have hE := hF.dendrite_component u
  have hKE : K ⊆ connectedComponent u := hc.isPreconnected.subset_connectedComponent hu
  let K' : Set (connectedComponent u) := Subtype.val ⁻¹' K
  have himg : (Subtype.val '' K' : Set F) = K := by
    rw [Subtype.image_preimage_coe]
    exact inter_eq_right.2 hKE
  have := hE.1
  have hK' : DendriteSpace K' := hE.subcontinuum (hK.preimage continuous_subtypeVal).isCompact
    ⟨⟨⟨u, hKE hu⟩, hu⟩, IsInducing.subtypeVal.isPreconnected_image.1 (himg ▸ hc.isPreconnected)⟩
  let φ : K' ≃ₜ K :=
    { toFun := fun s ↦ ⟨s.val.val, s.property⟩
      invFun := fun s ↦ ⟨⟨s.val, hKE s.property⟩, s.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
  have := hK'.2.2.2.1
  exact ⟨isCompact_iff_compactSpace.1 hK.isCompact, inferInstance,
    isConnected_iff_connectedSpace.1 hc, φ.isQuotientMap.isCoinducing.locallyConnectedSpace,
    noSimpleClosedCurve_subtype hF.noCircle _⟩

/-- A function on a forest which has connected fibres on the component of `u`, together with the
arc from `u` to `v` on which it is the parameter. -/
public structure Height (u v : F) where
  /-- The function. -/
  h : F → ℝ
  /-- The arc. -/
  γ : ℝ → F
  /-- The function is continuous. -/
  cont : Continuous h
  /-- The arc is continuous. -/
  contγ : Continuous γ
  /-- The arc starts at `u`. -/
  zero : γ 0 = u
  /-- The arc ends at `v`. -/
  one : γ 1 = v
  /-- The function is the parameter on the arc. -/
  h_γ : ∀ s ∈ Icc (0 : ℝ) 1, h (γ s) = s
  /-- The values on the component of `u`. -/
  mem : ∀ x ∈ connectedComponent u, h x ∈ Icc (0 : ℝ) 1
  /-- The values on the other components. -/
  out : ∀ x ∉ connectedComponent u, h x = 2
  /-- Preimages of connected sets are connected. -/
  conn : ∀ S ⊆ Icc (0 : ℝ) 1, IsPreconnected S → IsPreconnected (h ⁻¹' S)
  /-- The part of a fibre outside the arc is open. -/
  opn : ∀ s ∈ Icc (0 : ℝ) 1, IsOpen (h ⁻¹' {s} \ {γ s})

/-- Two points in one component of a forest are the ends of an arc with a height function. -/
public theorem exists_height (hF : Forest F) {u v : F} (huv : u ≠ v)
    (hv : v ∈ connectedComponent u) : Nonempty (Height u v) := by
  classical
  have hE := hF.dendrite_component u
  have := hF.locallyConnected
  have := hF.metrizable
  have := hE.1
  have := hE.2.1
  have := hE.2.2.1
  have := hE.2.2.2.1
  have hcirc := hE.2.2.2.2
  let X := connectedComponent u
  have : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  have : LocallyPathConnectedSpace X := by
    let := metrizableSpaceMetric X
    exact LocallyConnectedPaths.locallyPathConnectedSpace
  let u' : X := ⟨u, mem_connectedComponent⟩
  let v' : X := ⟨v, hv⟩
  have huv' : u' ≠ v' := fun h ↦ huv (congrArg Subtype.val h)
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path u' v' huv'
  have hKc : IsClosed (range p) := (isCompact_range p.continuous).isClosed
  have hKn : (range p).Nonempty := range_nonempty p
  have hKp : IsPreconnected (range p) := isPreconnected_range p.continuous
  let G : X → X := gateMap (range p) hKc hKn
  have hGc : Continuous G := continuous_gateMap hcirc hKc hKn hKp
  have hGm : ∀ x, G x ∈ range p := fun x ↦ (gateMap_isGate hKc hKn x).1
  have hGf : ∀ x ∈ range p, G x = x := fun x hx ↦ gateMap_eq_self hcirc hKc hKn hKp hx
  let e : I ≃ₜ range p := (p.continuous.isClosedEmbedding hp).isEmbedding.toHomeomorph
  let h₀ : X → I := fun x ↦ e.symm ⟨G x, hGm x⟩
  have hc₀ : Continuous h₀ := e.symm.continuous.comp (hGc.subtype_mk _)
  have hph : ∀ x, p (h₀ x) = G x := fun x ↦ congrArg Subtype.val (e.apply_symm_apply ⟨G x, hGm x⟩)
  have hhp : ∀ s, h₀ (p s) = s := fun s ↦ hp (by rw [hph, hGf _ ⟨s, rfl⟩])
  have hfib : ∀ s, h₀ ⁻¹' {s} = G ⁻¹' {p s} := by
    intro s
    ext x
    rw [mem_preimage, mem_preimage, mem_singleton_iff, mem_singleton_iff, ← hph, hp.eq_iff]
  let h : F → ℝ := fun x ↦ if hx : x ∈ connectedComponent u then (h₀ ⟨x, hx⟩ : ℝ) else 2
  have hin : ∀ x : X, h x = h₀ x := fun x ↦ dite_eq_left x.property
  have hout : ∀ x ∉ connectedComponent u, h x = 2 := fun x hx ↦ dite_eq_right hx
  have hpre : ∀ S ⊆ Icc (0 : ℝ) 1, h ⁻¹' S = Subtype.val '' (h₀ ⁻¹' (Subtype.val ⁻¹' S)) := by
    intro S hS
    ext x
    constructor
    · intro hx
      by_cases hxE : x ∈ connectedComponent u
      · exact ⟨⟨x, hxE⟩, by rwa [mem_preimage, mem_preimage, ← hin], rfl⟩
      · have h1 := hS hx
        rw [hout x hxE] at h1
        norm_num at h1
    · rintro ⟨y, hy, rfl⟩
      rwa [mem_preimage, hin]
  refine ⟨⟨h, fun s ↦ (p.extend s).val, ?_, continuous_subtypeVal.comp p.continuous_extend, ?_, ?_,
    ?_, ?_, hout, ?_, ?_⟩⟩
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    by_cases hx : x ∈ connectedComponent u
    · have h1 := (isOpen_connectedComponent (x := u)).isOpenEmbedding_subtypeVal.continuousAt_iff
        (g := h) (x := ⟨x, hx⟩)
      refine h1.1 ?_
      have h2 : h ∘ (Subtype.val : X → F) = fun x ↦ (h₀ x : ℝ) := funext hin
      change ContinuousAt (h ∘ (Subtype.val : X → F)) _
      rw [h2]
      exact (continuous_subtypeVal.comp hc₀).continuousAt
    · refine (continuousAt_const (y := (2 : ℝ))).congr ?_
      filter_upwards [isClosed_connectedComponent.isOpen_compl.mem_nhds hx] with y hy
      exact (hout y hy).symm
  · simp [u']
  · simp [v']
  · intro s hs
    rw [hin, p.extend_apply hs, hhp]
  · exact fun x hx ↦ hin ⟨x, hx⟩ ▸ (h₀ ⟨x, hx⟩).property
  · intro S hS hSc
    rw [hpre S hS]
    refine IsPreconnected.image ?_ _ continuous_subtypeVal.continuousOn
    refine isPreconnected_preimage_of_connectedFibers hc₀.isClosedMap (fun s ↦ ?_) ?_
      fun s _ ↦ ⟨p s, hhp s⟩
    · rw [hfib]
      exact hasConnectedFibers_gateMap hcirc hKc hKn hKp _
    · refine IsInducing.subtypeVal.isPreconnected_image.1 ?_
      rw [Subtype.image_preimage_coe]
      exact (inter_eq_right.2 hS).symm ▸ hSc
  · intro s hs
    have h1 : h ⁻¹' {s} \ {(p.extend s).val} =
        Subtype.val '' (G ⁻¹' {p ⟨s, hs⟩} ∩ (range p)ᶜ) := by
      rw [hpre _ (singleton_subset_iff.2 hs), p.extend_apply hs]
      have h2 : (Subtype.val ⁻¹' {s} : Set I) = {⟨s, hs⟩} := by
        ext z
        exact (Subtype.ext_iff (a1 := z) (a2 := ⟨s, hs⟩)).symm
      rw [h2, hfib]
      ext x
      constructor
      · rintro ⟨⟨y, hy, rfl⟩, hne⟩
        refine ⟨y, ⟨hy, fun hyK ↦ hne ?_⟩, rfl⟩
        rw [mem_preimage, mem_singleton_iff, hGf y hyK] at hy
        rw [hy]
        rfl
      · rintro ⟨y, ⟨hy, hyK⟩, rfl⟩
        refine ⟨⟨y, hy, rfl⟩, fun hne ↦ hyK ⟨⟨s, hs⟩, ?_⟩⟩
        exact Subtype.ext (mem_singleton_iff.1 hne).symm
    rw [h1]
    refine (isOpen_connectedComponent (x := u)).isOpenEmbedding_subtypeVal.isOpenMap _ ?_
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    obtain ⟨U, hUK, hUo, hxU, hUc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      (inferInstance : LocallyConnectedSpace X) x _ (hKc.isOpen_compl.mem_nhds hx.2)
    filter_upwards [hUo.mem_nhds hxU] with z hz
    refine ⟨?_, hUK hz⟩
    exact (gateMap_eq_on_connected_compl hcirc hKc hKn hKp hUc.isPreconnected hUK hz hxU).trans hx.1

namespace Height

variable {u v : F}

theorem γ_mem (H : Height u v) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    H.γ s ∈ connectedComponent u := by
  by_contra h
  have h1 := H.h_γ s hs
  rw [H.out _ h] at h1
  rw [← h1] at hs
  norm_num at hs

/-- The parts of a forest just below a point of the arc are small. -/
theorem exists_below [CompactSpace F] (H : Height u v) {b : ℝ} (hb : b ∈ Icc (0 : ℝ) 1) {O : Set F}
    (hO : IsOpen O) (hbO : H.γ b ∈ O) : ∃ a < b, ∀ s, a < H.h s → H.h s < b → s ∈ O := by
  let C : Set F := (Oᶜ \ (H.h ⁻¹' {b} \ {H.γ b})) ∩ {s | H.h s ≤ b}
  have hC : IsCompact C := (((hO.isClosed_compl).sdiff (H.opn b hb)).inter
    (isClosed_le H.cont continuous_const)).isCompact
  have hlt : ∀ s ∈ C, H.h s < b := by
    rintro s ⟨⟨h1, h2⟩, h3⟩
    refine lt_of_le_of_ne h3 fun h4 ↦ h2 ⟨h4, fun h5 ↦ h1 ?_⟩
    rw [mem_singleton_iff.1 h5]
    exact hbO
  have key : ∀ s, H.h s < b → s ∉ O → s ∈ C := fun s h1 h2 ↦ ⟨⟨h2, fun h3 ↦ h1.ne h3.1⟩, h1.le⟩
  rcases C.eq_empty_or_nonempty with h | h
  · refine ⟨b - 1, by linarith, fun s _ h1 ↦ ?_⟩
    by_contra h2
    have := key s h1 h2
    rw [h] at this
    exact this
  · obtain ⟨s₀, hs₀, hmax⟩ := hC.exists_isMaxOn h H.cont.continuousOn
    refine ⟨H.h s₀, hlt s₀ hs₀, fun s h1 h2 ↦ ?_⟩
    by_contra h3
    exact absurd (hmax (key s h2 h3)) (not_le.2 h1)

end Height

/-- The sequence of cuts. -/
public theorem exists_cuts [CompactSpace F] [MetrizableSpace F] {Y : Type*} [MetricSpace Y]
    {f : F → Y} (hf : Continuous f) (hfin : ∀ x, (f ⁻¹' {f x}).Finite)
    (hne : ∀ x, ∃ y, y ≠ x ∧ f y = f x) {u v : F} (H : Height u v) :
    ∃ (τ : ℕ → ℝ) (b : ℝ) (z : ℕ → F), StrictMono τ ∧ (∀ n, 0 ≤ τ n) ∧ (∀ n, τ n < b) ∧ b ≤ 1 ∧
      Tendsto τ atTop (𝓝 b) ∧ (∀ n, f (z n) = f (H.γ (τ n))) ∧
      (∀ n, H.h (z n) ≤ τ 0 ∨ b ≤ H.h (z n)) ∧
      ∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ s, τ n ≤ H.h s → H.h s < b → dist (f s) (f (H.γ b)) < ε := by
  let := metrizableSpaceMetric F
  let P : ℕ → Set ℝ := fun j ↦ {s | s ∈ Icc (0 : ℝ) 1 ∧
    ∀ y, y ≠ H.γ s → f y = f (H.γ s) → 1 / ((j : ℝ) + 1) ≤ dist y (H.γ s)}
  have hcov : Icc (0 : ℝ) 1 ⊆ ⋃ j, P j := by
    intro s hs
    have h1 : ((f ⁻¹' {f (H.γ s)}) \ {H.γ s}).Finite := (hfin _).subset sdiff_subset
    have h2 : ∀ᶠ y in 𝓝 (H.γ s), y ∉ (f ⁻¹' {f (H.γ s)}) \ {H.γ s} :=
      h1.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
    obtain ⟨ε, hε, h3⟩ := Metric.eventually_nhds_iff.1 h2
    obtain ⟨j, hj⟩ := exists_nat_one_div_lt hε
    refine mem_iUnion.2 ⟨j, hs, fun y h4 h5 ↦ ?_⟩
    by_contra! h6
    exact h3 (h6.trans hj) ⟨h5, h4⟩
  obtain ⟨j, hj⟩ : ∃ j, ¬ (P j).Countable := by
    by_contra! h
    have h1 : (Icc (0 : ℝ) 1).Countable := (countable_iUnion h).mono hcov
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Icc_real zero_lt_one] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  obtain ⟨b, hbP, hb⟩ : ∃ b ∈ P j, 𝓝[P j ∩ Iio b] b ≠ ⊥ := by
    by_contra! h
    have h1 : {b ∈ P j | 𝓝[P j ∩ Iio b] b = ⊥}.Countable := countable_setOfPred_isolated_left_within
    exact hj (h1.mono fun b hb ↦ mem_sep hb (h b hb))
  have hbcl : b ∈ closure (P j ∩ Iio b) := mem_closure_iff_nhdsWithin_neBot.2 ⟨hb⟩
  have hlub : IsLUB (P j ∩ Iio b) b := by
    refine isLUB_of_mem_closure (fun s hs ↦ hs.2.le) hbcl
  obtain ⟨r, hrm, hrb, hrt, hrP⟩ := hlub.exists_seq_strictMono_tendsto_of_notMem
    (fun h ↦ lt_irrefl _ h.2) (closure_nonempty_iff.1 ⟨b, hbcl⟩)
  choose w hwne hwf using fun n ↦ hne (H.γ (r n))
  have hwd : ∀ n, 1 / ((j : ℝ) + 1) ≤ dist (w n) (H.γ (r n)) := fun n ↦
    (hrP n).1.2 _ (hwne n) (hwf n)
  obtain ⟨z, -, φ, hφ, hφz⟩ := isCompact_univ.tendsto_subseq fun n ↦ mem_univ (w n)
  have hγt : Tendsto (fun n ↦ H.γ (r (φ n))) atTop (𝓝 (H.γ b)) :=
    (H.contγ.tendsto b).comp (hrt.comp hφ.tendsto_atTop)
  have hz : z ≠ H.γ b := by
    have h1 : 1 / ((j : ℝ) + 1) ≤ dist z (H.γ b) :=
      ge_of_tendsto' (hφz.dist hγt) fun n ↦ hwd (φ n)
    rw [← dist_pos]
    exact lt_of_lt_of_le Nat.one_div_pos_of_nat h1
  obtain ⟨O, O', hO, hO', hbO, hzO', hdisj⟩ := t2_separation hz.symm
  obtain ⟨a, hab, ha⟩ := H.exists_below hbP.1 hO hbO
  have hτt : Tendsto (fun n ↦ r (φ n)) atTop (𝓝 b) := hrt.comp hφ.tendsto_atTop
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((hφz.eventually (hO'.mem_nhds hzO')).and
    (hτt.eventually (lt_mem_nhds hab)))
  have hshift : Tendsto (fun n ↦ r (φ (n + N))) atTop (𝓝 b) :=
    hτt.comp (tendsto_add_atTop_nat N)
  refine ⟨fun n ↦ r (φ (n + N)), b, fun n ↦ w (φ (n + N)), ?_, fun n ↦ (hrP _).1.1.1,
    fun n ↦ hrb _, hbP.1.2, hshift, fun n ↦ hwf _, fun n ↦ ?_, fun ε hε ↦ ?_⟩
  · exact hrm.comp (hφ.comp fun _ _ h ↦ Nat.add_lt_add_right h N)
  · by_contra! h
    refine disjoint_left.1 hdisj (ha _ ?_ h.2) (hN (n + N) (by omega)).1
    exact (hN (0 + N) (by omega)).2.trans h.1
  · obtain ⟨a', hab', ha'⟩ := H.exists_below hbP.1 (Metric.isOpen_ball.preimage hf)
      (show H.γ b ∈ f ⁻¹' Metric.ball (f (H.γ b)) ε from Metric.mem_ball_self hε)
    obtain ⟨M, hM⟩ := eventually_atTop.1 (hshift.eventually (lt_mem_nhds hab'))
    exact ⟨M, fun n hn s h1 h2 ↦ ha' s ((hM n hn).trans_le h1) h2⟩

end TopologyByExample.OpenProblems.Resolved.DendriteWedge
