/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CompactEnds
public import TopologyByExample.Spaces.LongRayWeights

/-!
# Twisted products with the long ray

Let the positive reals act on a locally compact space `Φ`, and let `size : Φ → ℝ` be a continuous
homogeneous function with compact sublevel sets. The space `Twist Φ` is the set `LongRay × Φ` with
the topology for which `(p, φ) ↦ (p, weight α p • φ)` is a homeomorphism onto a product over each
initial segment `[0, α)`. So it is a locally trivial bundle, but a sequence `(pₙ, φ)` over an
increasing sequence of ordinals leaves every compact set if `φ` has positive size.

If `s i` are disjoint invariant open subsets of `Φ` whose union is the set of points of positive
size, then the space `TwistEnds` has one point at infinity for each `i`. It is sequentially compact
and a Fréchet–Urysohn space, but it is not regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

open LongRay

/-- An action of the positive reals with a homogeneous function whose sublevel sets are compact. -/
class ScaledSpace (Φ : Type) [TopologicalSpace Φ] where
  /-- The action. Only its values at positive reals matter. -/
  act : ℝ → Φ → Φ
  /-- The homogeneous function. -/
  size : Φ → ℝ
  /-- The unit acts trivially. -/
  act_one : ∀ φ, act 1 φ = φ
  /-- The action respects products. -/
  act_mul : ∀ a b φ, 0 < a → 0 < b → act a (act b φ) = act (a * b) φ
  /-- The action is continuous. -/
  continuousOn_act : ContinuousOn (fun q : ℝ × Φ ↦ act q.1 q.2) {q | 0 < q.1}
  /-- The function is continuous. -/
  continuous_size : Continuous size
  /-- The function has no negative values. -/
  size_nonneg : ∀ φ, 0 ≤ size φ
  /-- The function is homogeneous. -/
  size_act : ∀ a φ, 0 < a → size (act a φ) = a * size φ
  /-- The sublevel sets are compact. -/
  isCompact_size_le : ∀ n, IsCompact {φ | size φ ≤ n}

namespace ScaledSpace

variable {Φ : Type} [TopologicalSpace Φ] [ScaledSpace Φ]

theorem act_inv_act {a : ℝ} (ha : 0 < a) (φ : Φ) : act a⁻¹ (act a φ) = φ := by
  rw [act_mul _ _ _ (inv_pos.2 ha) ha, inv_mul_cancel₀ ha.ne', act_one]

theorem act_act_inv {a : ℝ} (ha : 0 < a) (φ : Φ) : act a (act a⁻¹ φ) = φ := by
  rw [act_mul _ _ _ ha (inv_pos.2 ha), mul_inv_cancel₀ ha.ne', act_one]

variable (Φ) in
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace Φ where
  exists_compact_mem_nhds φ := ⟨_, isCompact_size_le (size φ + 1),
    mem_of_superset ((isOpen_lt continuous_size continuous_const).mem_nhds
      (show size φ < size φ + 1 by linarith)) fun _ h ↦ le_of_lt h⟩

end ScaledSpace

open ScaledSpace

namespace LongRay

theorem exists_lt_ofOmegaOne (p : LongRay) : ∃ α, p < ofOmegaOne α :=
  ⟨_, lt_ofOmegaOne.2 (lt_succ (ofLex p).1)⟩

theorem isPathConnected_Icc {a b : LongRay} (h : a ≤ b) : IsPathConnected (Icc a b) := by
  rcases h.eq_or_lt with rfl | h
  · rw [Icc_self]
    exact isPathConnected_singleton a
  · obtain ⟨e⟩ := nonempty_homeomorph_Icc h
    have : PathConnectedSpace unitInterval :=
      isPathConnected_iff_pathConnectedSpace.1 ((convex_Icc 0 1).isPathConnected ⟨0, by simp⟩)
    have : PathConnectedSpace (Icc a b) := e.symm.surjective.pathConnectedSpace e.symm.continuous
    exact isPathConnected_iff_pathConnectedSpace.2 this

instance : LocallyPathConnectedSpace LongRay := by
  refine ⟨fun p ↦ hasBasis_self.2 fun U hU ↦ ?_⟩
  obtain ⟨a, b, hp, h, hU⟩ := exists_Icc_mem_subset_of_mem_nhds hU
  exact ⟨_, h, isPathConnected_Icc (hp.1.trans hp.2), hU⟩

end LongRay

/-- The long ray times a space `Φ`, with a twisted topology. -/
def Twist (Φ : Type) : Type := LongRay × Φ

namespace Twist

/-- The point with given coordinates. -/
def mk {Φ : Type} (p : LongRay) (φ : Φ) : Twist Φ := (p, φ)

/-- The projection to the long ray. -/
def pos {Φ : Type} (x : Twist Φ) : LongRay := x.1

variable {Φ : Type} [TopologicalSpace Φ] [ScaledSpace Φ]

/-- The domain of the chart with index `α`. -/
abbrev Dom (α : OmegaOne) : Type := Iio (ofOmegaOne α)

/-- The inverse of the chart with index `α`. -/
noncomputable def chart (α : OmegaOne) (q : Dom α × Φ) : Twist Φ :=
  (q.1.val, act (weight α q.1.val)⁻¹ q.2)

noncomputable instance : TopologicalSpace (Twist Φ) :=
  ⨆ α, TopologicalSpace.coinduced (chart α) inferInstance

theorem isOpen_iff {U : Set (Twist Φ)} : IsOpen U ↔ ∀ α, IsOpen (chart α ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

theorem chart_apply {α : OmegaOne} {p : LongRay} (hp : p < ofOmegaOne α) (φ : Φ) :
    chart α (⟨p, hp⟩, act (weight α p) φ) = (p, φ) :=
  Prod.ext rfl (act_inv_act (weight_pos α p) φ)

theorem mem_range_chart {α : OmegaOne} {x : Twist Φ} (h : x.1 < ofOmegaOne α) :
    x ∈ range (chart (Φ := Φ) α) := ⟨_, chart_apply h x.2⟩

theorem isOpenEmbedding_chart (α : OmegaOne) : IsOpenEmbedding (chart (Φ := Φ) α) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun U hU ↦ isOpen_iff.1 hU α)
    (fun q r h ↦ ?_) fun V hV ↦ isOpen_iff.2 fun β ↦ ?_
  · have h1 : q.1 = r.1 := Subtype.ext (congrArg Prod.fst h)
    have h2 : act (weight α q.1.val)⁻¹ q.2 = act (weight α r.1.val)⁻¹ r.2 := congrArg Prod.snd h
    refine Prod.ext h1 ?_
    rw [← h1] at h2
    rw [← act_act_inv (weight_pos α q.1.val) q.2, h2, act_act_inv (weight_pos α q.1.val)]
  · let O : Set (Dom β × Φ) := {q | q.1.val < ofOmegaOne α}
    have hO : IsOpen O := isOpen_Iio.preimage (continuous_subtypeVal.comp continuous_fst)
    let g : O → Dom α × Φ := fun q ↦ (⟨q.val.1.val, q.property⟩,
      act (weight α q.val.1.val / weight β q.val.1.val) q.val.2)
    have hr : Continuous fun q : O ↦ weight α q.val.1.val / weight β q.val.1.val :=
      continuous_iff_continuousAt.2 fun q ↦
        (continuousAt_weight_div q.val.1.property q.property).comp
          (f := fun q : O ↦ q.val.1.val) (by fun_prop)
    have hg : Continuous g := by
      refine .prodMk (by fun_prop) ?_
      exact continuousOn_act.comp_continuous (hr.prodMk (by fun_prop)) fun q ↦
        div_pos (weight_pos _ _) (weight_pos _ _)
    have he (q : O) : chart α (g q) = chart β q.val := by
      refine Prod.ext rfl ?_
      change act _ (act _ _) = act _ _
      rw [act_mul _ _ _ (inv_pos.2 (weight_pos _ _)) (div_pos (weight_pos _ _) (weight_pos _ _))]
      have h1 := (weight_pos α q.val.1.val).ne'
      have h2 : (weight α q.val.1.val)⁻¹ * (weight α q.val.1.val / weight β q.val.1.val) =
          (weight β q.val.1.val)⁻¹ := by field_simp
      exact congrArg (act · q.val.2) h2
    have hinj : Function.Injective (chart (Φ := Φ) α) := fun q r h ↦ by
      have h1 : q.1 = r.1 := Subtype.ext (congrArg Prod.fst h)
      have h2 : act (weight α q.1.val)⁻¹ q.2 = act (weight α r.1.val)⁻¹ r.2 := congrArg Prod.snd h
      refine Prod.ext h1 ?_
      rw [← h1] at h2
      rw [← act_act_inv (weight_pos α q.1.val) q.2, h2, act_act_inv (weight_pos α q.1.val)]
    convert hO.isOpenMap_subtypeVal _ (hV.preimage hg) using 1
    ext q
    constructor
    · rintro ⟨r, hr, h⟩
      have hq : q ∈ O := by
        have h1 : r.1.val = q.1.val := congrArg Prod.fst h
        change q.1.val < _
        rw [← h1]
        exact r.1.property
      refine ⟨⟨q, hq⟩, ?_, rfl⟩
      rwa [mem_preimage, hinj ((he ⟨q, hq⟩).trans h.symm)]
    · rintro ⟨r, hr, rfl⟩
      exact ⟨_, hr, he r⟩

theorem exists_chart (x y : Twist Φ) : ∃ α q r, chart α q = x ∧ chart (Φ := Φ) α r = y := by
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne (max x.1 y.1)
  obtain ⟨q, hq⟩ := mem_range_chart (x := x) ((le_max_left _ _).trans_lt hα)
  obtain ⟨r, hr⟩ := mem_range_chart (x := y) ((le_max_right _ _).trans_lt hα)
  exact ⟨α, q, r, hq, hr⟩

theorem continuous_pos : Continuous (pos : Twist Φ → LongRay) :=
  continuous_iSup_dom.2 fun _ ↦ continuous_coinduced_dom.2
    (continuous_subtypeVal.comp continuous_fst)

theorem continuous_mk (p : LongRay) : Continuous (mk p : Φ → Twist Φ) := by
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne p
  have h : Continuous fun φ : Φ ↦ act (weight α p) φ :=
    continuousOn_act.comp_continuous (by fun_prop : Continuous fun φ : Φ ↦ (weight α p, φ))
      fun _ ↦ weight_pos α p
  exact ((isOpenEmbedding_chart α).continuous.comp
    (.prodMk (continuous_const (y := (⟨p, hα⟩ : Dom α))) h)).congr fun φ ↦ chart_apply hα φ

instance [T2Space Φ] : T2Space (Twist Φ) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨α, q, r, rfl, rfl⟩ := exists_chart x y
  obtain ⟨U, V, hU, hV, hq, hr, hd⟩ := t2_separation fun h : q = r ↦ hxy (h ▸ rfl)
  have h := isOpenEmbedding_chart (Φ := Φ) α
  exact ⟨_, _, h.isOpenMap _ hU, h.isOpenMap _ hV, mem_image_of_mem _ hq, mem_image_of_mem _ hr,
    (disjoint_image_iff h.injective).2 hd⟩

instance [FirstCountableTopology Φ] : FirstCountableTopology (Twist Φ) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨α, q, -, rfl, -⟩ := exists_chart x x
  rw [← (isOpenEmbedding_chart α).map_nhds_eq]
  infer_instance

instance [LocallyPathConnectedSpace Φ] : LocallyPathConnectedSpace (Twist Φ) := by
  refine ⟨fun x ↦ hasBasis_self.2 fun U hU ↦ ?_⟩
  obtain ⟨α, q, -, rfl, -⟩ := exists_chart x x
  have h := isOpenEmbedding_chart (Φ := Φ) α
  have : LocallyPathConnectedSpace (Dom α) := isOpen_Iio.locallyPathConnectedSpace
  obtain ⟨V, ⟨hV, hVp⟩, hVU⟩ := (LocallyPathConnectedSpace.path_connected_basis q).mem_iff.1
    (h.continuous.continuousAt hU)
  exact ⟨_, h.image_mem_nhds.2 hV, hVp.image h.continuous, image_subset_iff.2 hVU⟩

instance [PathConnectedSpace Φ] : PathConnectedSpace (Twist Φ) := by
  obtain ⟨φ₀⟩ := (inferInstance : Nonempty Φ)
  refine ⟨⟨(⊥, φ₀)⟩, fun x y ↦ ?_⟩
  obtain ⟨α, ⟨p, φ⟩, ⟨r, ψ⟩, rfl, rfl⟩ := exists_chart x y
  have key (p r : Dom α) (h : p ≤ r) : Joined p r := by
    have hs : Icc p.val r.val ⊆ Iio (ofOmegaOne α) := fun z hz ↦ hz.2.trans_lt r.property
    obtain ⟨γ, hγ⟩ := (isPathConnected_Icc h).joinedIn _ (left_mem_Icc.2 h) _ (right_mem_Icc.2 h)
    exact (JoinedIn.joined_subtype (F := Iio (ofOmegaOne α)) ⟨γ, fun t ↦ hs (hγ t)⟩)
  have h1 : Joined p r := (le_total p r).elim (key p r) fun h ↦ (key r p h).symm
  obtain ⟨γ⟩ := h1
  obtain ⟨γ'⟩ := PathConnectedSpace.joined φ ψ
  exact Joined.map ⟨γ.prod γ'⟩ (isOpenEmbedding_chart α).continuous

theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (Twist Φ) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨α, q, -, rfl, -⟩ := exists_chart x x
  have := ScaledSpace.weaklyLocallyCompactSpace Φ
  have : LocallyCompactSpace LongRay := inferInstance
  have : LocallyCompactSpace (Dom α) := isOpen_Iio.locallyCompactSpace
  obtain ⟨K, hK, hq⟩ := exists_compact_mem_nhds q
  have h := isOpenEmbedding_chart (Φ := Φ) α
  exact ⟨_, hK.image h.continuous, h.image_mem_nhds.2 hq⟩

/-! ### Compact sets -/

/-- The points over `[0, a]` whose size in the chart with index `α` is at most `n`. -/
def box (α : OmegaOne) (a : LongRay) (n : ℝ) : Set (Twist Φ) :=
  {x | x.1 ≤ a ∧ weight α x.1 * size x.2 ≤ n}

theorem isCompact_box {α : OmegaOne} {a : LongRay} (ha : a < ofOmegaOne α) (n : ℝ) :
    IsCompact (box α a n : Set (Twist Φ)) := by
  have h1 : IsCompact {p : Dom α | p.val ≤ a} := by
    rw [Subtype.isCompact_iff]
    convert isCompact_Icc (a := (⊥ : LongRay)) (b := a) using 1
    ext p
    exact ⟨fun ⟨q, hq, h⟩ ↦ ⟨bot_le, h ▸ hq⟩, fun h ↦ ⟨⟨p, h.2.trans_lt ha⟩, h.2, rfl⟩⟩
  convert (h1.prod (isCompact_size_le (Φ := Φ) n)).image (isOpenEmbedding_chart α).continuous
    using 1
  ext x
  constructor
  · intro hx
    refine ⟨_, ⟨?_, ?_⟩, chart_apply (hx.1.trans_lt ha) x.2⟩
    · exact hx.1
    · change size (act _ _) ≤ n
      rw [size_act _ _ (weight_pos _ _)]
      exact hx.2
  · rintro ⟨q, ⟨h1, h2⟩, rfl⟩
    refine ⟨h1, ?_⟩
    change weight α q.1.val * size (act _ _) ≤ n
    rw [size_act _ _ (inv_pos.2 (weight_pos _ _)), mul_inv_cancel_left₀ (weight_pos _ _).ne']
    exact h2

theorem exists_subset_box {K : Set (Twist Φ)} (hK : IsCompact K) :
    ∃ α a n, a < ofOmegaOne α ∧ K ⊆ box α a n := by
  obtain ⟨a, ha⟩ := (hK.image continuous_pos).bddAbove
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
  have hKa : ∀ x ∈ K, x.1 ≤ a := fun x hx ↦ ha (mem_image_of_mem _ hx)
  have h1 : IsCompact (chart α ⁻¹' K) := (isOpenEmbedding_chart α).isInducing.isCompact_preimage'
    hK fun x hx ↦ mem_range_chart ((hKa x hx).trans_lt hα)
  obtain ⟨n, hn⟩ := (h1.image (continuous_size.comp continuous_snd)).bddAbove
  refine ⟨α, a, n, hα, fun x hx ↦ ⟨hKa x hx, ?_⟩⟩
  have hxα := (hKa x hx).trans_lt hα
  have hm : (⟨x.1, hxα⟩, act (weight α x.1) x.2) ∈ chart α ⁻¹' K := by
    rw [mem_preimage, chart_apply hxα x.2]
    exact hx
  have := hn (mem_image_of_mem _ hm)
  rwa [Function.comp_apply, size_act _ _ (weight_pos _ _)] at this

/-- The space is locally compact and Hausdorff, and the boxes are a cofinal family of compact
sets. -/
theorem compact_sets [T2Space Φ] : (LocallyCompactSpace (Twist Φ) ∧ T2Space (Twist Φ)) ∧
    (∀ α a n, a < ofOmegaOne α → IsCompact (box α a n : Set (Twist Φ))) ∧
    ∀ K : Set (Twist Φ), IsCompact K → ∃ α a n, a < ofOmegaOne α ∧ K ⊆ box α a n :=
  have := weaklyLocallyCompactSpace (Φ := Φ)
  ⟨⟨inferInstance, inferInstance⟩, fun _ _ n ha ↦ isCompact_box ha n, fun _ ↦ exists_subset_box⟩

/-- A sequence leaves every compact set if its size tends to infinity in one chart. -/
theorem escape {x : ℕ → Twist Φ} {δ : LongRay} {α : OmegaOne}
    (hx : Tendsto (fun n ↦ (x n).1) atTop (𝓝 δ)) (hδ : δ < ofOmegaOne α)
    (hs : Tendsto (fun n ↦ weight α (x n).1 * size (x n).2) atTop atTop)
    (K : Set (Twist Φ)) (hK : IsCompact K) : ∀ᶠ n in atTop, x n ∉ K := by
  by_contra h
  replace h : ∃ᶠ n in atTop, x n ∈ K := (not_eventually.1 h).mono fun _ ↦ not_not.1
  obtain ⟨β, a, m, ha, hKb⟩ := exists_subset_box hK
  have hδa : δ ≤ a := isClosed_Iic.mem_of_frequently_of_tendsto (h.mono fun n hn ↦ (hKb hn).1) hx
  have h1 := (continuousAt_weight_div (hδa.trans_lt ha) hδ).tendsto.comp hx
  have h2 := h1.eventually (gt_mem_nhds (lt_add_one _))
  obtain ⟨n, hn, h2, h3⟩ := (h.and_eventually (h2.and
    (hs.eventually_gt_atTop ((weight α δ / weight β δ + 1) * m)))).exists
  have h4 : weight α (x n).1 * size (x n).2 =
      weight α (x n).1 / weight β (x n).1 * (weight β (x n).1 * size (x n).2) := by
    have := (weight_pos β (x n).1).ne'
    field_simp
  rw [h4] at h3
  refine not_le.2 h3 (mul_le_mul (le_of_lt h2) (hKb hn).2
    (mul_nonneg (weight_pos _ _).le (size_nonneg _)) ?_)
  exact add_nonneg (div_nonneg (weight_pos _ _).le (weight_pos _ _).le) zero_le_one

/-- Every sequence has a subsequence that converges or leaves every compact set. -/
theorem exists_subseq [FirstCountableTopology Φ] (x : ℕ → Twist Φ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ((∃ y, Tendsto (x ∘ φ) atTop (𝓝 y)) ∨
      ((∀ᶠ n in atTop, 0 < size (x (φ n)).2) ∧
        ∀ K, IsCompact K → ∀ᶠ n in atTop, x (φ n) ∉ K)) := by
  obtain ⟨δ, -, φ, hφ, hδ⟩ := SeqCompactSpace.isSeqCompact_univ fun n ↦ mem_univ (x n).1
  obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne δ
  by_cases h : Tendsto (fun n ↦ weight α (x (φ n)).1 * size (x (φ n)).2) atTop atTop
  · refine ⟨φ, hφ, .inr ⟨?_, escape (x := x ∘ φ) hδ hα h⟩⟩
    filter_upwards [h.eventually_gt_atTop 0] with n hn
    exact (mul_pos_iff_of_pos_left (weight_pos _ _)).1 hn
  · rw [tendsto_atTop] at h
    push Not at h
    obtain ⟨m, hm⟩ := h
    obtain ⟨a, hδa, ha⟩ := exists_between hα
    have hf : ∃ᶠ n in atTop, x (φ n) ∈ box α a m :=
      ((hm.and_eventually (hδ.eventually (gt_mem_nhds hδa))).mono
        fun n hn ↦ ⟨le_of_lt hn.2, le_of_lt hn.1⟩)
    obtain ⟨y, -, ψ, hψ, hy⟩ := (isCompact_box ha m).isSeqCompact.subseq_of_frequently_in hf
    exact ⟨φ ∘ ψ, hφ.comp hψ, .inl ⟨y, hy⟩⟩

/-- A set of points of positive size that is not contained in a compact set contains a sequence
that leaves every compact set. -/
theorem exists_escape {A : Set (Twist Φ)} (hA : ∀ x ∈ A, 0 < size x.2)
    (hK : ∀ K, IsCompact K → ¬A ⊆ K) :
    ∃ x : ℕ → Twist Φ, (∀ n, x n ∈ A) ∧ ∀ K, IsCompact K → ∀ᶠ n in atTop, x n ∉ K := by
  by_cases hb : BddAbove (Prod.fst '' A)
  · obtain ⟨a, ha⟩ := hb
    obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
    choose x hxA hx using fun n : ℕ ↦ not_subset.1 (hK _ (isCompact_box hα n))
    have hxa (n) : (x n).1 ≤ a := ha (mem_image_of_mem _ (hxA n))
    obtain ⟨δ, -, φ, hφ, hδ⟩ := SeqCompactSpace.isSeqCompact_univ fun n ↦ mem_univ (x n).1
    refine ⟨x ∘ φ, fun n ↦ hxA _, escape hδ
      ((isClosed_Iic.mem_of_tendsto hδ (.of_forall fun n ↦ hxa _)).trans_lt hα) ?_⟩
    refine tendsto_atTop_mono (fun n ↦ ?_) (tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop)
    exact le_of_lt (not_le.1 fun h ↦ hx (φ n) ⟨hxa _, h⟩)
  · let P (m : ℕ) : Set LongRay := Prod.fst '' {x ∈ A | 1 / ((m : ℝ) + 1) ≤ size x.2}
    obtain ⟨m, hm⟩ : ∃ m, ¬BddAbove (P m) := by
      by_contra! h
      choose b hb' using h
      obtain ⟨c, hc⟩ := LongRay.bddAbove_of_countable (countable_range b)
      refine hb ⟨c, ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hA x hx)
      exact (hb' m ⟨x, ⟨hx, hm.le⟩, rfl⟩).trans (hc (mem_range_self m))
    have hn (η : OmegaOne) : ∃ x ∈ A, 1 / ((m : ℝ) + 1) ≤ size x.2 ∧ η < (ofLex x.1).1 := by
      by_contra! h
      refine hm ⟨ofOmegaOne (succ η), ?_⟩
      rintro _ ⟨x, hx, rfl⟩
      exact le_of_lt (lt_ofOmegaOne.2 ((h x hx.1 hx.2).trans_lt (lt_succ η)))
    choose F hFA hFs hF using hn
    let x : ℕ → Twist Φ := Nat.rec (F ⊥) fun _ y ↦ F (ofLex y.1).1
    have hx (n) : x n ∈ A ∧ 1 / ((m : ℝ) + 1) ≤ size (x n).2 := by
      cases n with
      | zero => exact ⟨hFA _, hFs _⟩
      | succ n => exact ⟨hFA _, hFs _⟩
    have hmono : StrictMono fun n ↦ (ofLex (x n).1).1 := strictMono_nat_of_lt_succ fun n ↦ hF _
    obtain ⟨a, ha⟩ := LongRay.bddAbove_of_countable (countable_range fun n ↦ (x n).1)
    obtain ⟨α, hα⟩ := exists_lt_ofOmegaOne a
    have hxa (n) : (x n).1 ≤ a := ha (mem_range_self n)
    obtain ⟨δ, -, φ, hφ, hδ⟩ := SeqCompactSpace.isSeqCompact_univ fun n ↦ mem_univ (x n).1
    have hw : Tendsto (fun n ↦ weight α (x n).1) atTop atTop := by
      refine tendsto_atTop.2 fun M ↦ ?_
      have hfin := (finite_weight_le α M).preimage (hmono.injective.injOn)
      rw [← Nat.cofinite_eq_atTop]
      filter_upwards [hfin.compl_mem_cofinite] with n hn
      by_contra hlt
      exact hn ⟨_, rfl, lt_ofOmegaOne.1 ((hxa n).trans_lt hα), (not_le.1 hlt).le⟩
    refine ⟨x ∘ φ, fun n ↦ (hx _).1, escape hδ
      ((isClosed_Iic.mem_of_tendsto hδ (.of_forall fun n ↦ hxa _)).trans_lt hα) ?_⟩
    have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
    refine tendsto_atTop_mono (fun n ↦ ?_) ((hw.comp hφ.tendsto_atTop).atTop_mul_const hpos)
    exact mul_le_mul_of_nonneg_left (hx _).2 (weight_pos _ _).le

end Twist

/-! ### Points at infinity -/

/-- A family of disjoint invariant open sets that covers the points of positive size, and a point of
size zero in the closure of each of them. -/
structure Sides (Φ : Type) [TopologicalSpace Φ] [ScaledSpace Φ] (I : Type) where
  /-- The open sets. -/
  side : I → Set Φ
  /-- The sets are open. -/
  isOpen_side : ∀ i, IsOpen (side i)
  /-- The sets are disjoint. -/
  disjoint : Pairwise (Function.onFun Disjoint side)
  /-- The sets are invariant. -/
  act_mem : ∀ i a φ, 0 < a → (act a φ ∈ side i ↔ φ ∈ side i)
  /-- The sets cover the points of positive size. -/
  size_pos : ∀ φ, 0 < size φ ↔ ∃ i, φ ∈ side i
  /-- A point of size zero. -/
  zero : Φ
  /-- The point has size zero. -/
  size_zero : size zero = 0
  /-- The point is in the closure of each set. -/
  zero_mem_closure : ∀ i, zero ∈ closure (side i)

namespace Sides

variable {Φ I : Type} [TopologicalSpace Φ] [ScaledSpace Φ] (s : Sides Φ I)

/-- The open subset of the twisted product given by a side. -/
def over (i : I) : Set (Twist Φ) := {x | x.2 ∈ s.side i}

/-- The twisted product with a point at infinity for each side. -/
abbrev Space : Type := Ends s.over

theorem chart_preimage_over (α : OmegaOne) (i : I) :
    Twist.chart α ⁻¹' s.over i = Prod.snd ⁻¹' s.side i := by
  ext q
  exact s.act_mem i _ _ (inv_pos.2 (weight_pos _ _))

theorem isOpen_over (i : I) : IsOpen (s.over i) := Twist.isOpen_iff.2 fun α ↦ by
  rw [chart_preimage_over]
  exact (s.isOpen_side i).preimage continuous_snd

theorem disjoint_over : Pairwise (Function.onFun Disjoint s.over) := fun _ _ h ↦
  Set.disjoint_left.2 fun _ hx hx' ↦ Set.disjoint_left.1 (s.disjoint h) hx hx'

theorem interior_closure_over (h : ∀ i, interior (closure (s.side i)) = s.side i) (i : I) :
    interior (closure (s.over i)) = s.over i := by
  ext x
  obtain ⟨α, q, -, rfl, -⟩ := Twist.exists_chart x x
  have hc := Twist.isOpenEmbedding_chart (Φ := Φ) α
  rw [← mem_preimage, ← mem_preimage (s := s.over i),
    hc.isOpenMap.preimage_interior_eq_interior_preimage hc.continuous,
    hc.isOpenMap.preimage_closure_eq_closure_preimage hc.continuous, chart_preimage_over,
    ← isOpenMap_snd.preimage_closure_eq_closure_preimage continuous_snd,
    ← isOpenMap_snd.preimage_interior_eq_interior_preimage continuous_snd, h i]

theorem dense_over (h : ∀ i, Dense (s.side i)) (i : I) : Dense (s.over i) := fun x ↦
  map_mem_closure (f := Twist.mk x.1) (Twist.continuous_mk x.1) (h i x.2) fun _ hφ ↦ hφ

theorem not_edge_subset (K : Set (Twist Φ)) (hK : IsCompact K) : ¬Ends.edge s.over ⊆ K := by
  intro h
  obtain ⟨a, ha⟩ := (hK.image Twist.continuous_pos).bddAbove
  obtain ⟨b, hb⟩ := exists_gt a
  refine not_le.2 hb (ha ⟨(b, s.zero), h fun i ↦ ⟨fun h' ↦ ?_, ?_⟩, rfl⟩)
  · exact (s.size_zero ▸ (s.size_pos s.zero).2 ⟨i, h'⟩).false
  · exact map_mem_closure (f := Twist.mk b) (Twist.continuous_mk b) (s.zero_mem_closure i)
      fun _ hφ ↦ hφ

theorem act_mem_nbhd {i : I} {x : Twist Φ} {α : OmegaOne} {a : LongRay} {n : ℝ}
    (hx : x ∈ s.over i \ Twist.box α a n) {t : ℝ} (ht : 1 ≤ t) :
    Twist.mk x.1 (act t x.2) ∈ s.over i \ Twist.box α a n := by
  have ht0 := one_pos.trans_le ht
  refine ⟨(s.act_mem i t _ ht0).2 hx.1, fun h ↦ hx.2 ⟨h.1, le_trans ?_ h.2⟩⟩
  change _ ≤ weight α x.1 * size (act t x.2)
  rw [size_act _ _ ht0]
  exact mul_le_mul_of_nonneg_left (le_mul_of_one_le_left (size_nonneg _) ht) (weight_pos _ _).le

theorem joinedIn [T2Space Φ] {i : I} {x : Twist Φ} (hx : x ∈ s.over i) {U : Set s.Space}
    (hi : Ends.pt i ∈ U)
    (hU : ∀ t, 1 ≤ t → Ends.of (Twist.mk x.1 (act t x.2)) ∈ U) :
    JoinedIn U (Ends.of x : s.Space) (Ends.pt i) := by
  have h := Ends.joinedIn_of_ray s.isOpen_over (i := i) hi
    (fun t ↦ Twist.mk x.1 (act t x.2)) ?_
    (fun t ht ↦ (s.act_mem i t _ (one_pos.trans_le ht)).2 hx) hU fun K hK ↦ ?_
  · convert h using 2
    exact Prod.ext rfl (act_one x.2).symm
  · refine (Twist.continuous_mk x.1).comp_continuousOn ?_
    exact continuousOn_act.comp (by fun_prop : Continuous fun t : ℝ ↦ (t, x.2)).continuousOn
      fun t ht ↦ one_pos.trans_le (show 1 ≤ t from ht)
  · obtain ⟨α, a, n, -, hKb⟩ := Twist.exists_subset_box hK
    have hp : 0 < weight α x.1 * size x.2 :=
      mul_pos (weight_pos _ _) ((s.size_pos _).2 ⟨i, hx⟩)
    filter_upwards [eventually_gt_atTop (n / (weight α x.1 * size x.2)), eventually_gt_atTop 0]
      with t ht ht0 h
    have h1 := (hKb h).2
    change weight α x.1 * size (act t x.2) ≤ n at h1
    rw [size_act _ _ ht0] at h1
    rw [div_lt_iff₀ hp] at ht
    linarith [mul_left_comm (weight α x.1) t (size x.2)]

/-! ### The properties -/

instance [Nonempty I] : Nontrivial s.Space :=
  ⟨_, _, Ends.of_ne_pt (⊥, s.zero) (Classical.arbitrary I)⟩

section Properties

variable [T2Space Φ]

instance t2Space : T2Space s.Space :=
  have := Twist.weaklyLocallyCompactSpace (Φ := Φ)
  Ends.t2Space s.isOpen_over s.disjoint_over

theorem functionallyHausdorffSpace [Subsingleton I] : FunctionallyHausdorffSpace s.Space :=
  have := Twist.weaklyLocallyCompactSpace (Φ := Φ)
  Ends.functionallyHausdorffSpace

theorem not_regularSpace [Nonempty I] : ¬RegularSpace s.Space :=
  Ends.not_regularSpace s.isOpen_over s.not_edge_subset

theorem not_t25Space [Nontrivial I] : ¬T25Space s.Space :=
  Ends.not_t25Space s.isOpen_over s.not_edge_subset

theorem not_semiregularSpace [Unique I] (h : ∀ i, Dense (s.side i)) :
    ¬SemiregularSpace s.Space :=
  Ends.not_semiregularSpace s.isOpen_over (s.dense_over h) s.not_edge_subset

theorem semiregularSpace (h : ∀ i, interior (closure (s.side i)) = s.side i) :
    SemiregularSpace s.Space :=
  have := Twist.weaklyLocallyCompactSpace (Φ := Φ)
  Ends.semiregularSpace (s.interior_closure_over h) s.disjoint_over

theorem not_stronglyConnectedSpace [Nonempty I] : ¬StronglyConnectedSpace s.Space := by
  have := Twist.weaklyLocallyCompactSpace (Φ := Φ)
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨f, hf⟩ := Ends.exists_continuousMap (S := s.over) (⊥, s.zero) (Ends.pt i)
    (Ends.of_ne_pt _ _).symm
  exact hf (h.apply_eq_apply f _ _)

theorem not_isMeagre_univ : ¬IsMeagre (univ : Set s.Space) :=
  have := Twist.weaklyLocallyCompactSpace (Φ := Φ)
  have : Nonempty (Twist Φ) := ⟨(⊥, s.zero)⟩
  Ends.not_isMeagre_univ

variable [FirstCountableTopology Φ]

instance frechetUrysohnSpace : FrechetUrysohnSpace s.Space :=
  Ends.frechetUrysohnSpace s.isOpen_over fun i _ hA hK ↦
    Twist.exists_escape (fun _ hx ↦ (s.size_pos _).2 ⟨i, hA hx⟩) hK

instance seqCompactSpace [Finite I] : SeqCompactSpace s.Space := by
  refine Ends.seqCompactSpace s.isOpen_over fun x ↦ ?_
  obtain ⟨φ, hφ, h | ⟨hpos, hK⟩⟩ := Twist.exists_subseq x
  · exact ⟨φ, hφ, .inl h⟩
  · have hi : ∃ᶠ n in atTop, ∃ i, x (φ n) ∈ s.over i :=
      (hpos.mono fun n hn ↦ (s.size_pos _).1 hn).frequently
    obtain ⟨i, hi⟩ := frequently_exists.1 hi
    obtain ⟨ψ, hψ, h⟩ := extraction_of_frequently_atTop hi
    exact ⟨φ ∘ ψ, hφ.comp hψ, .inr ⟨i, .of_forall h, fun K h ↦
      hψ.tendsto_atTop.eventually (hK K h)⟩⟩

omit [FirstCountableTopology Φ]

instance pathConnectedSpace [PathConnectedSpace Φ] : PathConnectedSpace s.Space := by
  refine Ends.pathConnectedSpace fun i ↦ ?_
  obtain ⟨φ, -, hφ⟩ := mem_closure_iff.1 (s.zero_mem_closure i) _ isOpen_univ (mem_univ _)
  exact ⟨(⊥, φ), joinedIn_univ.1 (s.joinedIn (x := (⊥, φ)) hφ (mem_univ _) fun _ _ ↦ mem_univ _)⟩

instance locallyPathConnectedSpace [LocallyPathConnectedSpace Φ] :
    LocallyPathConnectedSpace s.Space := by
  refine Ends.locallyPathConnectedSpace s.isOpen_over fun i K hK ↦ ?_
  obtain ⟨α, a, n, ha, hKb⟩ := Twist.exists_subset_box hK
  exact ⟨_, Twist.isCompact_box ha n, hKb, fun x hx ↦ s.joinedIn hx.1 (Ends.pt_mem_nbhd _ _)
    fun t ht ↦ Ends.of_mem_nbhd.2 (s.act_mem_nbhd hx ht)⟩

omit [T2Space Φ]

theorem not_countableChainCondition : ¬∀ S : Set (Set s.Space), (∀ u ∈ S, IsOpen u ∧ u.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  refine LongRay.not_countableChainCondition fun S hS hd ↦ ?_
  let f (u : Set LongRay) : Set s.Space := Ends.of '' (Prod.fst ⁻¹' u)
  have hf : Function.Injective f := (image_injective.2 Ends.of_injective).comp
    (preimage_injective.2 fun p ↦ ⟨(p, s.zero), rfl⟩)
  refine countable_of_injective_of_countable_image hf.injOn (h (f '' S) ?_ ?_)
  · rintro _ ⟨u, hu, rfl⟩
    refine ⟨Ends.isOpenEmbedding_of.isOpenMap _ ((hS u hu).1.preimage Twist.continuous_pos), ?_⟩
    obtain ⟨p, hp⟩ := (hS u hu).2
    exact ⟨_, mem_image_of_mem _ (show ((p, s.zero) : Twist Φ) ∈ _ from hp)⟩
  · rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩ huv
    exact (disjoint_image_iff Ends.of_injective).2
      ((hd hu hv fun h ↦ huv (h ▸ rfl)).preimage _)

end Properties

end Sides

end TopologyByExample
