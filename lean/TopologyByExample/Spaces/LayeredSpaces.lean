/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayerBases
public import TopologyByExample.Theorems.LayerOrders
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.MeasurePiCharacter
public import TopologyByExample.Operators.IliadisAbsolute
public import TopologyByExample.Spaces.CantorSetPerfect
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace

/-!
# Spaces for layered topologies

We construct the underlying spaces of our examples of layered topologies. Let `K` be the absolute
of the Cantor space or the Stone space of the measure algebra. Let `T` be the Stone–Čech
compactification of a half-line without one point of its remainder.

* `TopologyByExample.LayerBases.SmallBase K` is a dense subspace of `K` of cardinality `𝔠`.
* `TopologyByExample.LayerBases.Fan K b` consists of the point at infinity of `K × T` and of part
  of the graph of a function `K → T`. It has cardinality `𝔠` or `2 ^ 𝔠`, according to `b`.

Each carries a labelling by the integers for which every infinite set has an accumulation point
with every label. Composition with a map of the integers onto a countable ordered set `P` gives
the layers of a layered topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BetaHalfLineRemainder (HalfLine)

namespace TopologyByExample.LayerBases

/-! ### The Stone–Čech compactification of a half-line without a point -/

/-- A dense open copy of a space with a countable π-base gives a countable π-base. -/
theorem countablePiWeight_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [h : CountablePiWeight X] {f : X → Y} (hf : IsOpenEmbedding f)
    (hd : DenseRange f) : CountablePiWeight Y := by
  obtain ⟨B, hB, hc⟩ := h.out
  refine ⟨⟨(f '' ·) '' B, ⟨?_, fun V hV hn ↦ ?_⟩, hc.image _⟩⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨hf.isOpenMap s (hB.1 s hs).1, (hB.1 s hs).2.image f⟩
  · obtain ⟨_, hy, x, rfl⟩ := hd.inter_open_nonempty V hV hn
    obtain ⟨U, hU, hUV⟩ := hB.2 _ (hV.preimage hf.continuous) ⟨x, hy⟩
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.2 hUV⟩

/-- A point of the remainder of the Stone–Čech compactification of the half-line. -/
def tailPoint : StoneCech HalfLine := (BetaHalfLineRemainder.nonempty_space.some).val

theorem tailPoint_notMem : tailPoint ∉ range (stoneCechUnit : HalfLine → StoneCech HalfLine) :=
  (BetaHalfLineRemainder.nonempty_space.some).property

/-- The Stone–Čech compactification of the half-line without `tailPoint`. -/
abbrev Tail : Type := ↥({tailPoint}ᶜ : Set (StoneCech HalfLine))

instance : LocallyCompactSpace Tail :=
  (isClosed_singleton (x := tailPoint)).isOpen_compl.locallyCompactSpace

/-- The half-line in `Tail`. -/
def tailUnit (x : HalfLine) : Tail := ⟨stoneCechUnit x, fun h ↦ tailPoint_notMem ⟨x, h⟩⟩

theorem isOpenEmbedding_stoneCechUnit :
    IsOpenEmbedding (stoneCechUnit : HalfLine → StoneCech HalfLine) :=
  ⟨isDenseEmbedding_stoneCechUnit.isEmbedding, BetaHalfLineRemainder.isOpen_range_stoneCechUnit⟩

instance : Nonempty Tail := ⟨tailUnit ⟨0, le_rfl⟩⟩

instance : CountablePiWeight Tail := by
  have := CountablePiWeight.of_second (X := HalfLine)
  have he : Subtype.val ∘ tailUnit = stoneCechUnit := rfl
  refine countablePiWeight_of_isOpenEmbedding (f := tailUnit) (.of_comp _
    (isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal) (he ▸
      isOpenEmbedding_stoneCechUnit)) fun y ↦ mem_closure_iff.2 fun O hO hy ↦ ?_
  obtain ⟨_, hz, x, rfl⟩ := denseRange_stoneCechUnit.inter_open_nonempty (Subtype.val '' O)
    (isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal O hO) ⟨_, y, hy, rfl⟩
  obtain ⟨z, hz, he⟩ := hz
  exact ⟨z, hz, x, Subtype.ext he.symm⟩

instance : SeparableSpace Tail := CountablePiWeight.separable

theorem tail_weight : WeightAtMostContinuum Tail :=
  CompactHausdorff.separable_regular_weightAtMostContinuum

theorem tail_eq_empty (P : Set Tail) (hP : IsCompact P) (ho : IsOpen P) : P = ∅ := by
  have : PreconnectedSpace HalfLine :=
    isPreconnected_iff_preconnectedSpace.1 (isPreconnected_Ici (a := (0 : ℝ)))
  have : PreconnectedSpace (StoneCech HalfLine) :=
    denseRange_stoneCechUnit.preconnectedSpace continuous_stoneCechUnit
  have hc : IsClopen (Subtype.val '' P : Set (StoneCech HalfLine)) :=
    ⟨(hP.image continuous_subtypeVal).isClosed,
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal P ho⟩
  obtain h | h := isClopen_iff.1 hc
  · exact image_eq_empty.1 h
  · obtain ⟨x, -, hx⟩ : tailPoint ∈ Subtype.val '' P := h ▸ mem_univ _
    exact (x.property hx).elim

/-- No sequence in the half-line converges to `tailPoint`. -/
private theorem not_tendsto_unit (x : ℕ → HalfLine) :
    ¬ Tendsto (fun n ↦ (stoneCechUnit (x n) : StoneCech HalfLine)) atTop (𝓝 tailPoint) := by
  intro h
  have hx : Tendsto (fun n ↦ (x n).val) atTop atTop := by
    refine tendsto_atTop.2 fun r ↦ ?_
    have hK : IsCompact {t : HalfLine | t.val ≤ r} := by
      refine (isClosed_Ici.isClosedEmbedding_subtypeVal.isCompact_preimage
        (isCompact_Icc (a := (0 : ℝ)) (b := r))).of_isClosed_subset
        (isClosed_le continuous_subtypeVal continuous_const) fun t ht ↦ ⟨t.property, ht⟩
    have hn : (stoneCechUnit '' {t : HalfLine | t.val ≤ r})ᶜ ∈ 𝓝 tailPoint :=
      (hK.image continuous_stoneCechUnit).isClosed.isOpen_compl.mem_nhds
        fun ⟨t, _, ht⟩ ↦ tailPoint_notMem ⟨t, ht⟩
    filter_upwards [h.eventually hn] with n hn
    exact le_of_not_ge fun hr ↦ hn ⟨x n, hr, rfl⟩
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop hx
  have hlim : Tendsto (fun n ↦ (x (φ n)).val) atTop atTop := hx.comp hφ.tendsto_atTop
  have hcl (s : Set ℕ) : IsClosed ((fun n ↦ x (φ n)) '' s) := by
    rw [← biUnion_of_singleton ((fun n ↦ x (φ n)) '' s), biUnion_image]
    have hl : LocallyFinite fun n : ℕ ↦ ({x (φ n)} : Set HalfLine) := fun y ↦ by
      refine ⟨{t | t.val < y.val + 1}, (isOpen_lt continuous_subtypeVal
        continuous_const).mem_nhds (by simp), ?_⟩
      obtain ⟨N, hN⟩ := (hlim.eventually (eventually_ge_atTop (y.val + 1))).exists_forall_of_atTop
      refine (finite_lt_nat N).subset ?_
      rintro n ⟨_, rfl, ht⟩
      exact not_le.1 fun hn ↦ (hN n hn).not_gt ht
    rw [biUnion_eq_iUnion]
    exact (hl.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_singleton
  have hd : Disjoint ((fun n ↦ x (φ n)) '' {n | Even n}) ((fun n ↦ x (φ n)) '' {n | ¬ Even n}) := by
    refine disjoint_left.2 ?_
    rintro _ ⟨m, hm', rfl⟩ ⟨n, hn, he⟩
    exact hn (hm.injective (congrArg Subtype.val he) ▸ hm')
  obtain ⟨f, hf₀, hf₁, hf⟩ := exists_continuous_zero_one_of_isClosed (hcl _) (hcl _) hd
  let g : HalfLine → Icc (0 : ℝ) 1 := fun t ↦ ⟨f t, hf t⟩
  have hg : Continuous g := f.continuous.subtype_mk _
  have hG : Tendsto (fun n ↦ (g (x (φ n))).val) atTop
      (𝓝 (stoneCechExtend hg tailPoint).val) := by
    have h' := ((continuous_subtypeVal.comp (continuous_stoneCechExtend hg)).tendsto
      tailPoint).comp (h.comp hφ.tendsto_atTop)
    refine h'.congr fun n ↦ ?_
    simp only [comp_apply]
    rw [stoneCechExtend_stoneCechUnit hg]
  have hev : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by dsimp only [id]; omega) tendsto_id
  have hodd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by dsimp only [id]; omega) tendsto_id
  have h₀ : (stoneCechExtend hg tailPoint).val = 0 :=
    tendsto_nhds_unique (hG.comp hev) (tendsto_const_nhds.congr fun n ↦
      (hf₀ ⟨2 * n, even_two_mul n, rfl⟩).symm)
  have h₁ : (stoneCechExtend hg tailPoint).val = 1 :=
    tendsto_nhds_unique (hG.comp hodd) (tendsto_const_nhds.congr fun n ↦
      (hf₁ ⟨2 * n + 1, Nat.not_even_two_mul_add_one n, rfl⟩).symm)
  exact zero_ne_one (h₀.symm.trans h₁)

/-- Every sequence in `Tail` has infinitely many terms in some compact set. -/
theorem tail_compact (t : ℕ → Tail) : ∃ C, IsCompact C ∧ {n | t n ∈ C}.Infinite := by
  by_contra! hno
  have ht : Tendsto (fun n ↦ (t n).val) atTop (𝓝 tailPoint) := by
    refine (nhds_basis_opens _).tendsto_right_iff.2 fun N ⟨hvN, hN⟩ ↦ ?_
    have hC : IsCompact (Subtype.val ⁻¹' Nᶜ : Set Tail) := by
      refine IsInducing.subtypeVal.isCompact_preimage_iff ?_ |>.2 hN.isClosed_compl.isCompact
      exact fun y hy ↦ ⟨⟨y, fun h ↦ hy (h ▸ hvN)⟩, rfl⟩
    have hfin := hno _ hC
    rw [← Nat.cofinite_eq_atTop]
    exact hfin.subset fun n hn ↦ hn
  by_cases hr : {n | (t n).val ∈ range (stoneCechUnit : HalfLine → StoneCech HalfLine)}.Infinite
  · obtain ⟨φ, hφ, hφr⟩ := extraction_of_frequently_atTop
      (Nat.frequently_atTop_iff_infinite.2 hr)
    choose x hx using hφr
    exact not_tendsto_unit x ((ht.comp hφ.tendsto_atTop).congr fun n ↦ (hx n).symm)
  · have hev : ∀ᶠ n in atTop, (t n).val ∉ range (stoneCechUnit : HalfLine → _) := by
      rw [← Nat.cofinite_eq_atTop]
      exact (not_infinite.1 hr).subset fun n hn ↦ not_not.1 hn
    obtain ⟨N, hN⟩ := hev.exists_forall_of_atTop
    have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      BetaHalfLineRemainder.not_hasNontrivialConvergentSequence
    let u : ℕ → BetaHalfLineRemainder.Space := fun n ↦ ⟨(t (n + N)).val, hN _ (Nat.le_add_left _ _)⟩
    have hu : Tendsto u atTop (𝓝 ⟨tailPoint, tailPoint_notMem⟩) :=
      tendsto_subtype_rng.2 (ht.comp (tendsto_add_atTop_nat N))
    obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u _ hu).exists
    exact (t (n + N)).property (congrArg Subtype.val hn)

/-! ### The compact spaces -/

/-- An extremally disconnected compact Hausdorff space without isolated points, of weight at most
the continuum. -/
class Ground (K : Type) [TopologicalSpace K] : Prop extends CompactSpace K, T2Space K,
    ExtremallyDisconnected K, PerfectSpace K where
  /-- There is a point. -/
  nonempty : Nonempty K
  /-- The weight is at most the continuum. -/
  weight : WeightAtMostContinuum K

/-- The countable chain condition. -/
class CountableChain (K : Type) [TopologicalSpace K] : Prop where
  /-- Families of pairwise disjoint nonempty open sets are countable. -/
  out : ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-- The absolute of the Cantor space. -/
abbrev CantorAbsolute : Type := IliadisAbsolute.Space (ℕ → Bool)

private theorem absolute_refine {W : Set CantorAbsolute} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ V : Set (ℕ → Bool), IsOpen V ∧ V.Nonempty ∧ IliadisAbsolute.proj ⁻¹' V ⊆ W := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨_, ⟨a, rfl⟩, ha, hs⟩ :=
    IliadisAbsolute.isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open hx ho
  exact ⟨a.val, a.property.isOpen,
    (IliadisAbsolute.preimage_clopen_nonempty_iff a).mp ⟨x, ha⟩,
    (IliadisAbsolute.preimage_proj_subset_preimage_clopen a).trans hs⟩

instance : CountablePiWeight CantorAbsolute := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := (CountablePiWeight.of_second (X := ℕ → Bool)).out
  refine ⟨_, ⟨?_, fun W hW hWn ↦ ?_⟩, hn.image (IliadisAbsolute.proj ⁻¹' ·)⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact ⟨(hb V hV).1.preimage IliadisAbsolute.continuous_proj,
      (hb V hV).2.preimage IliadisAbsolute.proj_surjective⟩
  · obtain ⟨V, hV, hVn, hVW⟩ := absolute_refine hW hWn
    obtain ⟨A, hA, hAV⟩ := hr V hV hVn
    exact ⟨_, mem_image_of_mem _ hA, (preimage_mono hAV).trans hVW⟩

instance : Ground CantorAbsolute where
  toCompactSpace := ⟨by
    simpa only [preimage_univ] using
      IliadisAbsolute.isCompact_preimage_proj (Y := ℕ → Bool) isCompact_univ⟩
  toT2Space := inferInstance
  toExtremallyDisconnected := IliadisAbsolute.extremallyDisconnected
  toPerfectSpace := by
    refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
    rw [← mem_closure_iff_nhdsWithin_neBot, mem_closure_iff]
    intro W hW hx
    obtain ⟨V, hV, ⟨y, hy⟩, hVW⟩ := absolute_refine hW ⟨x, hx⟩
    obtain ⟨z, hz, hne⟩ := (infinite_of_mem_nhds y (hV.mem_nhds hy)).exists_notMem_finite
      (finite_singleton (IliadisAbsolute.proj x))
    obtain ⟨w, rfl⟩ := IliadisAbsolute.proj_surjective z
    exact ⟨w, hVW hz, fun h ↦ hne (congrArg IliadisAbsolute.proj h)⟩
  nonempty := inferInstance
  weight := by
    have := IliadisAbsolute.regularSpace (Y := ℕ → Bool)
    have := CountablePiWeight.separable (X := CantorAbsolute)
    exact CompactHausdorff.separable_regular_weightAtMostContinuum

instance : Ground MeasureAlgebraStoneSpace.Space where
  toCompactSpace := MeasureAlgebraStoneSpace.compactSpace
  toT2Space := MeasureAlgebraStoneSpace.t2Space
  toExtremallyDisconnected := MeasureAlgebraStoneSpace.extremallyDisconnected
  toPerfectSpace := by
    refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
    by_contra h
    exact MeasureAlgebraStoneSpace.not_hasIsolatedPoint
      ⟨⟨x, (isOpen_singleton_iff_punctured_nhds x).2 (not_neBot.1 h)⟩⟩
  nonempty := (@MeasureAlgebraStoneSpace.infinite).nonempty
  weight := MeasureAlgebraStoneSpace.weightAtMostContinuum

instance : CountableChain CantorAbsolute :=
  ⟨fun _ hS hd ↦
    have := CountablePiWeight.separable (X := CantorAbsolute)
    hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2⟩

instance : CountableChain MeasureAlgebraStoneSpace.Space :=
  ⟨MeasureAlgebraStoneSpace.countableChainCondition⟩

/-! ### The spaces -/

section Spaces

variable (K : Type) [TopologicalSpace K] [Ground K]

instance (priority := 50) : Nonempty K := Ground.nonempty

instance (priority := 50) : Infinite K :=
  infinite_univ_iff.1 (infinite_of_mem_nhds (Classical.arbitrary K) univ_mem)

/-- The dense set of cardinality `𝔠` with its labelling. -/
theorem small_base :
    ∃ q : (K → ℤ) × Set K, SpreadOn q.1 q.2 ∧ Dense q.2 ∧ #q.2 = 𝔠 ∧ ¬ CountablyTightSpace q.2 := by
  obtain ⟨ℓ, Y, h⟩ := exists_small_labelling (K := K) Ground.weight
  exact ⟨(ℓ, Y), h⟩

/-- A dense subspace of `K` of cardinality `𝔠`. -/
@[expose]
def SmallBase : Type := ↥(small_base K).choose.2

/-- A base of `K × T` of cardinality at most `𝔠`, a set `H` containing the closures of its
countable subsets, and a point of the closure of `H` outside `H`. -/
theorem fan_data : ∃ q : Set (Set (K × Tail)) × Set K × K,
    (IsTopologicalBasis q.1 ∧ #q.1 ≤ 𝔠) ∧ q.2.2 ∈ closure q.2.1 ∧ q.2.2 ∉ q.2.1 ∧
      ∀ C ⊆ q.2.1, C.Countable → closure C ⊆ q.2.1 := by
  obtain ⟨H, p, h⟩ := Layered.exists_countably_closed (not_countablyTight (K := K))
  obtain ⟨B, hB, hBc⟩ := (Ground.weight (K := K)).out
  obtain ⟨B', hB', hBc'⟩ := tail_weight.out
  refine ⟨(image2 (· ×ˢ ·) B B', H, p), ⟨hB.prod hB', ?_⟩, h⟩
  refine mk_image2_le.trans ?_
  exact (mul_le_mul' hBc hBc').trans continuum_mul_self.le

/-- The properties of the underlying sets of our spaces with a dispersion point. -/
@[expose]
def FanSpec (κ : Cardinal) (q : (OnePoint (K × Tail) → ℤ) × Set (OnePoint (K × Tail))) :
    Prop :=
  SpreadOn q.1 q.2 ∧ IsFan (fan_data K).choose.1 (fan_data K).choose.2.1 q.2 ∧
    (∃ t : Tail, ((((fan_data K).choose.2.2, t) : K × Tail) : OnePoint (K × Tail)) ∈ q.2) ∧
      #q.2 = κ

/-- The cardinality `𝔠` or `2 ^ 𝔠`. -/
@[expose]
def fanSize (b : Bool) : Cardinal := bif b then 2 ^ 𝔠 else 𝔠

theorem fan_exists (b : Bool) : ∃ q, FanSpec K (fanSize b) q := by
  cases b
  · obtain ⟨ℓ, Y, h⟩ := exists_small_fan (Ground.weight (K := K)) (fan_data K).choose_spec.1.2
      tail_weight.mk_le_two_power tail_compact (fan_data K).choose.2.1 (fan_data K).choose.2.2
    exact ⟨(ℓ, Y), h⟩
  · obtain ⟨ℓ, Y, h⟩ := exists_fan (Ground.weight (K := K)) (fan_data K).choose_spec.1.2
      tail_weight.mk_le_two_power tail_compact (fan_data K).choose.2.1 (fan_data K).choose.2.2
    exact ⟨(ℓ, Y), h⟩

/-- A space with a dispersion point, of cardinality `𝔠` if `b` is `false` and `2 ^ 𝔠` if `b` is
`true`. It consists of the point at infinity of `K × Tail` and of part of the graph of a function
from `K` to `Tail`. -/
@[expose]
def Fan (b : Bool) : Type := ↥(fan_exists K b).choose.2

variable {K}

/-- The set underlying a space of either kind is dense, and it is connected with a dispersion
point. -/
theorem noncompact_prod : NoncompactSpace (K × Tail) := by
  refine ⟨fun h ↦ ?_⟩
  have hc := h.image continuous_snd
  rw [image_univ_of_surjective Prod.snd_surjective] at hc
  exact univ_nonempty.ne_empty (tail_eq_empty univ hc isOpen_univ)

theorem infinite_fan {κ : Cardinal} (hκ : ℵ₀ ≤ κ) {q} (h : FanSpec K κ q) : Infinite q.2 := by
  rw [infinite_iff, h.2.2.2]
  exact hκ

namespace FanSpec

variable {κ : Cardinal} {q : (OnePoint (K × Tail) → ℤ) × Set (OnePoint (K × Tail))}

theorem dense (h : FanSpec K κ q) : Dense q.2 :=
  have := noncompact_prod (K := K)
  h.2.1.dense (fan_data K).choose_spec.1.1

theorem preconnectedSpace (h : FanSpec K κ q)
    (hK : ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : PreconnectedSpace q.2 :=
  have := noncompact_prod (K := K)
  h.2.1.preconnectedSpace (fan_data K).choose_spec.1.1 (ccc_prod_of_separable_right hK)
    tail_eq_empty

theorem not_countablyTight (h : FanSpec K κ q) : ¬ CountablyTightSpace q.2 := by
  obtain ⟨hB, hp, hpH, hH⟩ := (fan_data K).choose_spec
  obtain ⟨t, ht⟩ := h.2.2.1
  exact h.2.1.not_countablyTight hB.1 hH hp hpH ht

theorem ccc (h : FanSpec K κ q)
    (hK : ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set q.2), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  have := noncompact_prod (K := K)
  refine ccc_of_dense h.dense (ccc_of_continuous_denseRange OnePoint.continuous_coe
    OnePoint.denseRange_coe (ccc_prod_of_separable_right hK))

theorem countablePiWeight (h : FanSpec K κ q) [hK : CountablePiWeight K] :
    CountablePiWeight q.2 :=
  have := CountablePiWeight.opc (CountablePiWeight.prod hK
    (inferInstance : CountablePiWeight Tail))
  countablePiWeight_of_dense h.dense

theorem not_separable (h : FanSpec K κ q) (hK : ¬ SeparableSpace K) :
    ¬ SeparableSpace q.2 := by
  refine not_separable_of_dense h.dense fun _ ↦ hK ?_
  have : SeparableSpace (K × Tail) := OnePoint.isOpenEmbedding_coe.separableSpace
  exact (Prod.fst_surjective (α := K) (β := Tail)).denseRange.separableSpace continuous_fst

end FanSpec

/-- A map of the integers onto a countable set. -/
@[expose]
def code (P : Type) [Nonempty P] [Countable P] (z : ℤ) : P :=
  (exists_surjective_nat P).choose z.natAbs

theorem code_surjective (P : Type) [Nonempty P] [Countable P] : Surjective (code P) :=
  (exists_surjective_nat P).choose_spec.comp Int.natAbs_surjective

variable (K)

namespace SmallBase

instance : TopologicalSpace (SmallBase K) :=
  inferInstanceAs (TopologicalSpace ↥(small_base K).choose.2)

instance : T35Space (SmallBase K) := inferInstanceAs (T35Space ↥(small_base K).choose.2)

instance : PerfectSpace (SmallBase K) := perfectSpace_of_dense (small_base K).choose_spec.2.1

theorem mk_eq : #(SmallBase K) = 𝔠 := (small_base K).choose_spec.2.2.1

instance : Nonempty (SmallBase K) := by
  rw [← mk_ne_zero_iff, mk_eq]
  exact continuum_ne_zero

/-- The assignment of layers. -/
@[expose]
def layer (P : Type) [Nonempty P] [Countable P] (x : SmallBase K) : P :=
  code P ((small_base K).choose.1 x.val)

instance (P : Type) [Nonempty P] [Countable P] : Spread (layer K P) :=
  LayerSelection.spread_of_spreadOn (small_base K).choose_spec.1 (code_surjective P)

theorem not_countablyTight : ¬ CountablyTightSpace (SmallBase K) :=
  (small_base K).choose_spec.2.2.2

theorem totallySeparated : TotallySeparatedSpace (SmallBase K) :=
  inferInstanceAs (TotallySeparatedSpace ↥(small_base K).choose.2)

theorem countablePiWeight [CountablePiWeight K] : CountablePiWeight (SmallBase K) :=
  countablePiWeight_of_dense (small_base K).choose_spec.2.1

theorem ccc (hK : ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (SmallBase K)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ccc_of_dense (small_base K).choose_spec.2.1 hK

theorem not_separable (hK : ¬ SeparableSpace K) : ¬ SeparableSpace (SmallBase K) :=
  not_separable_of_dense (small_base K).choose_spec.2.1 hK

end SmallBase

namespace Fan

variable (b : Bool)

instance : TopologicalSpace (Fan K b) :=
  inferInstanceAs (TopologicalSpace ↥(fan_exists K b).choose.2)

instance : T35Space (Fan K b) :=
  have := noncompact_prod (K := K)
  inferInstanceAs (T35Space ↥(fan_exists K b).choose.2)

theorem mk_eq : #(Fan K b) = fanSize b := (fan_exists K b).choose_spec.2.2.2

instance : Infinite (Fan K b) := infinite_fan (by
    cases b
    · exact aleph0_le_continuum
    · exact aleph0_le_continuum.trans (cantor _).le) (fan_exists K b).choose_spec

/-- The assignment of layers. -/
@[expose]
def layer (P : Type) [Nonempty P] [Countable P] (x : Fan K b) : P :=
  code P ((fan_exists K b).choose.1 x.val)

instance (P : Type) [Nonempty P] [Countable P] : Spread (layer K b P) :=
  LayerSelection.spread_of_spreadOn (fan_exists K b).choose_spec.1 (code_surjective P)

theorem not_countablyTight : ¬ CountablyTightSpace (Fan K b) :=
  (fan_exists K b).choose_spec.not_countablyTight

theorem countablePiWeight [CountablePiWeight K] : CountablePiWeight (Fan K b) :=
  (fan_exists K b).choose_spec.countablePiWeight

theorem not_separable (hK : ¬ SeparableSpace K) : ¬ SeparableSpace (Fan K b) :=
  (fan_exists K b).choose_spec.not_separable hK

variable [hK : CountableChain K]

theorem ccc : ∀ S : Set (Set (Fan K b)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  (fan_exists K b).choose_spec.ccc hK.out

theorem hasDispersionPoint : HasDispersionPoint (Fan K b) :=
  have := (fan_exists K b).choose_spec.preconnectedSpace hK.out
  (fan_exists K b).choose_spec.2.1.hasDispersionPoint

instance : PerfectSpace (Fan K b) :=
  have := (fan_exists K b).choose_spec.preconnectedSpace hK.out
  have : ConnectedSpace (Fan K b) := { toPreconnectedSpace := this, toNonempty := inferInstance }
  inferInstance

end Fan

end Spaces

end TopologyByExample.LayerBases
