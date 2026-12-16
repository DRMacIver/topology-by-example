/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.LambdaConnectedIntervals
public import TopologyByExample.Spaces.LambdaNaturalGDelta
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.SparseTwin044
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.RealStoneCechSequences
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# `TopologyByExample.Spaces.LambdaProfile`

Sparse DAG bundle of 11 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LambdaRemainder
section _Consolidated_001

/-!
# The remainder of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- The real line is open in its Stone–Čech compactification. -/
theorem isOpen_range_real_unit : IsOpen (range (stoneCechUnit : ℝ → StoneCech ℝ)) :=
  isOpen_range_of_real_embedding isEmbedding_stoneCechUnit denseRange_stoneCechUnit

/-- The deleted natural-number remainder is the part of its closed hull outside the real line. -/
theorem deleted_eq_hull_inter_remainder :
    closure (range lambdaNat) \ range lambdaNat =
      closure (range lambdaNat) ∩ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  ext p
  constructor
  · rintro ⟨hp, hn⟩
    refine ⟨hp, ?_⟩
    rintro ⟨x, rfl⟩
    exact real_mem x ⟨hp, hn⟩
  · rintro ⟨hp, hn⟩
    refine ⟨hp, ?_⟩
    rintro ⟨n, rfl⟩
    exact hn ⟨(n : ℝ), rfl⟩

/-- The natural-number remainder deleted from βℝ is closed. -/
theorem isClosed_deleted : IsClosed (closure (range lambdaNat) \ range lambdaNat) := by
  rw [deleted_eq_hull_inter_remainder]
  exact isClosed_closure.inter isOpen_range_real_unit.isClosed_compl

/-- The ambient inclusion identifies Λ with the open complement of the deleted remainder. -/
theorem isOpenEmbedding_inclusion : IsOpenEmbedding inclusion := by
  refine ⟨isEmbedding_inclusion, ?_⟩
  have he : range inclusion = (closure (range lambdaNat) \ range lambdaNat)ᶜ := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      exact x.property
    · intro hp
      exact ⟨⟨p, hp⟩, rfl⟩
  rw [he]
  exact isClosed_deleted.isOpen_compl

instance : LocallyCompactSpace GillmanJerisonLambda :=
  isOpenEmbedding_inclusion.locallyCompactSpace

/-- The real image is a countable union of compact interval images. -/
theorem range_real_unit_eq_iUnion :
    range (stoneCechUnit : ℝ → StoneCech ℝ) =
      ⋃ n : ℕ, stoneCechUnit '' Icc (-(n : ℝ)) n := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := exists_nat_gt |x|
    exact mem_iUnion.2 ⟨n, x, abs_le.1 hn.le, rfl⟩
  · intro hp
    obtain ⟨n, x, _, rfl⟩ := mem_iUnion.1 hp
    exact mem_range_self x

/-- The Stone–Čech remainder of the real line is Gδ in the compactification. -/
theorem isGδ_real_remainder : IsGδ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  rw [range_real_unit_eq_iUnion, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed.isOpen_compl

/-- The real Stone–Čech remainder is a continuous real zero-set. -/
theorem exists_real_remainder_zeroSet :
    ∃ f : StoneCech ℝ → ℝ, Continuous f ∧
      f ⁻¹' {0} = (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  obtain ⟨g, hg, _, _, _⟩ := exists_continuous_one_zero_of_isCompact_of_isGδ
    isOpen_range_real_unit.isClosed_compl.isCompact isGδ_real_remainder
    isClosed_empty (disjoint_empty _)
  refine ⟨fun p ↦ 1 - g p, continuous_const.sub g.continuous, ?_⟩
  rw [hg]
  ext p
  simp only [mem_preimage, mem_singleton_iff]
  constructor <;> intro h <;> linarith

/-- Pulling back the real unit image along the ambient inclusion recovers the real subspace of Λ. -/
theorem preimage_range_real_unit :
    inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ) = range real := by
  have he : range (stoneCechUnit : ℝ → StoneCech ℝ) = inclusion '' range real :=
    range_comp inclusion real
  rw [he, preimage_image_eq _ isEmbedding_inclusion.injective]

/-- The part of Λ outside its real subspace is a continuous real zero-set. -/
theorem exists_remainder_zeroSet :
    ∃ f : GillmanJerisonLambda → ℝ, Continuous f ∧ f ⁻¹' {0} = (range real)ᶜ := by
  obtain ⟨f, hf, he⟩ := exists_real_remainder_zeroSet
  refine ⟨f ∘ inclusion, hf.comp isEmbedding_inclusion.continuous, ?_⟩
  rw [preimage_comp, he, preimage_compl, preimage_range_real_unit]

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.LambdaRemainderDiagonal
section _Consolidated_002

/-!
# Diagonal neighbourhoods of the natural-number hull

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- A sequence of nonreal points outside the natural hull admits a real neighbourhood of
all naturals whose Stone–Čech closure misses every term. -/
theorem exists_nat_neighbourhood_avoiding_sequence (q : ℕ → StoneCech ℝ)
    (hqreal : ∀ i, q i ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    (hqnat : ∀ i, q i ∉ closure (range lambdaNat)) :
    ∃ O : Set ℝ, IsOpen O ∧ range (Nat.cast : ℕ → ℝ) ⊆ O ∧
      ∀ i, q i ∉ closure (stoneCechUnit '' O) := by
  have hex (i : ℕ) : ∃ T : Set (StoneCech ℝ), IsOpen T ∧
      closure (range lambdaNat) ⊆ T ∧ q i ∉ closure T := by
    obtain ⟨T, hTo, hNT, hTc⟩ := normal_exists_closure_subset (t := ({q i} : Set (StoneCech ℝ))ᶜ)
      isClosed_closure isClosed_singleton.isOpen_compl (by
        intro p hp hn
        exact hqnat i (mem_singleton_iff.1 hn ▸ hp))
    exact ⟨T, hTo, hNT, fun h ↦ hTc h (mem_singleton (q i))⟩
  choose T hTo hNT hTq using hex
  let V (n : ℕ) : Set ℝ := Ioo ((n : ℝ) - 1) (n + 1) ∩
    ⋂ i ∈ Iic n, (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' T i
  let O := ⋃ n, V n
  have hVo (n : ℕ) : IsOpen (V n) := isOpen_Ioo.inter
    ((finite_Iic n).isOpen_biInter fun i _ ↦ (hTo i).preimage continuous_stoneCechUnit)
  have hNO : range (Nat.cast : ℕ → ℝ) ⊆ O := by
    rintro _ ⟨n, rfl⟩
    refine mem_iUnion.2 ⟨n, ⟨by constructor <;> linarith, ?_⟩⟩
    exact mem_iInter₂.2 fun i _ ↦ hNT i (subset_closure (mem_range_self n))
  refine ⟨O, isOpen_iUnion hVo, hNO, ?_⟩
  intro i
  let K := stoneCechUnit '' Icc (-1 : ℝ) (i + 1)
  have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hsub : stoneCechUnit '' O ⊆ T i ∪ K := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    by_cases hi : i ≤ n
    · exact Or.inl (mem_iInter₂.1 hn.2 i hi)
    · right
      refine ⟨x, ⟨?_, ?_⟩, rfl⟩
      · have := Nat.cast_nonneg (α := ℝ) n
        linarith [hn.1.1]
      · have hh : (n : ℝ) ≤ i := by exact_mod_cast (le_of_lt (lt_of_not_ge hi))
        linarith [hn.1.2]
  have hc : closure (stoneCechUnit '' O) ⊆ closure (T i) ∪ K := by
    apply closure_minimal
    · exact hsub.trans (union_subset_union subset_closure Subset.rfl)
    · exact isClosed_closure.union hK
  intro hq
  rcases hc hq with ht | ⟨x, _, hx⟩
  · exact hTq i ht
  · exact hqreal i ⟨x, hx⟩

/-- The closure of a sequence of retained nonreal points avoids the natural hull. -/
theorem disjoint_closure_sequence_naturalHull (q : ℕ → StoneCech ℝ)
    (hqreal : ∀ i, q i ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    (hqnat : ∀ i, q i ∉ closure (range lambdaNat)) :
    Disjoint (closure (range q)) (closure (range lambdaNat)) := by
  obtain ⟨O, hO, hNO, hqO⟩ := exists_nat_neighbourhood_avoiding_sequence q hqreal hqnat
  have hall : closure (stoneCechUnit '' O) ∪
      closure ((stoneCechUnit : ℝ → StoneCech ℝ) '' Oᶜ) = univ := by
    rw [← closure_union, ← image_union, union_compl_self, image_univ,
      denseRange_stoneCechUnit.closure_eq]
  have hsub : closure (range q) ⊆ closure (stoneCechUnit '' Oᶜ) := by
    apply closure_minimal _ isClosed_closure
    rintro _ ⟨n, rfl⟩
    have hmem : q n ∈ closure (stoneCechUnit '' O) ∪ closure (stoneCechUnit '' Oᶜ) :=
      hall.symm ▸ mem_univ (q n)
    exact hmem.resolve_left (hqO n)
  have hd : Disjoint Oᶜ (range (Nat.cast : ℕ → ℝ)) :=
    disjoint_left.2 fun _ hx hn ↦ hx (hNO hn)
  have hh := disjoint_stoneCech_hulls hO.isClosed_compl
    Nat.isClosedEmbedding_coe_real.isClosed_range hd
  have he : stoneCechUnit '' range (Nat.cast : ℕ → ℝ) = range lambdaNat := by
    rw [← range_comp]
    rfl
  rw [he] at hh
  exact hh.mono_left hsub

/-- Every sequence in the retained remainder is contained in a compact subset of it. -/
theorem exists_compact_remainder_superset (x : ℕ → GillmanJerisonLambda)
    (hx : ∀ n, x n ∉ range real) :
    ∃ K : Set GillmanJerisonLambda, IsCompact K ∧ range x ⊆ K ∧ K ⊆ (range real)ᶜ := by
  let q := inclusion ∘ x
  have hqr (n : ℕ) : q n ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
    have he := preimage_range_real_unit
    exact fun h ↦ hx n (he ▸ h)
  have hqn (n : ℕ) : q n ∉ closure (range lambdaNat) := by
    intro h
    apply (x n).property
    refine ⟨h, ?_⟩
    rintro ⟨k, hk⟩
    exact hqr n ⟨(k : ℝ), hk⟩
  have hd := disjoint_closure_sequence_naturalHull q hqr hqn
  have hret : closure (range q) ⊆ range inclusion := by
    intro p hp
    exact ⟨⟨p, fun h ↦ disjoint_left.1 hd hp h.1⟩, rfl⟩
  have hreal : closure (range q) ⊆ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ :=
    closure_minimal (by rintro _ ⟨n, rfl⟩; exact hqr n) isOpen_range_real_unit.isClosed_compl
  refine ⟨inclusion ⁻¹' closure (range q),
    isEmbedding_inclusion.isInducing.isCompact_preimage' isClosed_closure.isCompact hret, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact subset_closure (mem_range_self n)
  · intro p hp hr
    exact hreal hp (by
      change p ∈ inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ)
      rw [preimage_range_real_unit]
      exact hr)

/-- The retained remainder of Λ is countably compact. -/
theorem isCountablyCompact_remainder : IsCountablyCompact ((range real)ᶜ) := by
  apply IsCountablyCompact.of_seq_clusterPt
  intro x hx
  obtain ⟨N, hN⟩ := eventually_atTop.1 hx
  let y (n : ℕ) := if N ≤ n then x n else x N
  have hy (n : ℕ) : y n ∉ range real := by
    dsimp [y]
    split_ifs with h
    · exact hN n h
    · exact hN N le_rfl
  obtain ⟨K, hK, hyK, hKr⟩ := exists_compact_remainder_superset y hy
  obtain ⟨p, hp, hpy⟩ := hK.exists_mapClusterPt (f := atTop) (u := y)
    (Filter.tendsto_principal.2 (Filter.Eventually.of_forall fun n ↦ hyK (mem_range_self n)))
  refine ⟨p, hKr hp, hpy.congrFun ?_⟩
  filter_upwards [eventually_ge_atTop N] with n hn
  simp [y, hn]

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.LambdaRemainderDensity
section _Consolidated_003

/-!
# Density of the retained remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- An unbounded closed real set has a point of its Stone–Čech hull outside the real image. -/
theorem exists_nonreal_hull_point {A : Set ℝ} (hA : IsClosed A)
    (hu : ¬BddAbove (abs '' A)) :
    ∃ p ∈ closure (stoneCechUnit '' A), p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
  by_contra! hn
  have hcompact := isEmbedding_stoneCechUnit.isInducing.isCompact_preimage'
    isClosed_closure.isCompact hn
  have he : (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (stoneCechUnit '' A) = A := by
    exact (isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image A).symm.trans hA.closure_eq
  rw [he] at hcompact
  exact hu (hcompact.bddAbove_image continuous_abs.continuousOn)

/-- Every open neighbourhood of a real remainder point meets the retained remainder of Λ. -/
theorem exists_retained_remainder_mem_open {p : StoneCech ℝ}
    (hp : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    {W : Set (StoneCech ℝ)} (hW : IsOpen W) (hpW : p ∈ W) :
    ∃ q ∈ W, q ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) ∧ q ∈ range inclusion := by
  obtain ⟨V, hV, hpV, hVW⟩ := normal_exists_closure_subset isClosed_singleton hW
    (singleton_subset_iff.2 hpW)
  let D := range (Nat.cast : ℕ → ℝ)
  have hdense : DenseRange ((stoneCechUnit : ℝ → StoneCech ℝ) ∘
      (Subtype.val : ↑(Dᶜ) → ℝ)) :=
    denseRange_stoneCechUnit.comp
      ((countable_range (Nat.cast : ℕ → ℝ)).dense_compl ℝ).denseRange_subtypeVal
      continuous_stoneCechUnit
  have hex (n : ℕ) : ∃ x : ℝ, x ∉ D ∧ stoneCechUnit x ∈ V ∧ (n : ℝ) < |x| := by
    let K := stoneCechUnit '' Icc (-(n : ℝ)) n
    have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
    have hpK : p ∉ K := by
      rintro ⟨x, _, hx⟩
      exact hp ⟨x, hx⟩
    obtain ⟨_, ⟨hxV, hxK⟩, ⟨x, rfl⟩⟩ := hdense.inter_open_nonempty (V \ K)
      (hV.inter hK.isOpen_compl) ⟨p, hpV (mem_singleton p), hpK⟩
    refine ⟨x.val, x.property, hxV, ?_⟩
    by_contra hn
    exact hxK ⟨x.val, abs_le.1 (not_lt.1 hn), rfl⟩
  choose x hxD hxV hxlarge using hex
  have hxclosed : IsClosed (range x) := by
    apply isClosed_range_of_not_tendsto
    intro l φ hφ hc
    have hn : Tendsto (fun n ↦ (φ n : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop
    have ht : Tendsto (fun n ↦ |x (φ n)|) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ (hxlarge (φ n)).le) hn
    exact not_tendsto_atTop_of_tendsto_nhds (continuous_abs.continuousAt.tendsto.comp hc) ht
  have hxdis : Disjoint (range x) D := by
    apply disjoint_left.2
    rintro _ ⟨n, rfl⟩ hn
    exact hxD n hn
  have hxu : ¬BddAbove (abs '' range x) := by
    rintro ⟨M, hM⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    exact (hn.trans (hxlarge n)).not_ge (hM ⟨x n, mem_range_self n, rfl⟩)
  obtain ⟨q, hq, hqnon⟩ := exists_nonreal_hull_point hxclosed hxu
  refine ⟨q, hVW (closure_mono ?_ hq), hqnon, hull_subset_range_inclusion hxclosed hxdis hq⟩
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact hxV n

/-- The ambient closure of Λ minus its real subspace is the entire real Stone–Čech remainder. -/
theorem closure_remainder_image :
    closure (inclusion '' (range real)ᶜ) = (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  apply le_antisymm
  · apply closure_minimal
    · rintro _ ⟨x, hx, rfl⟩
      intro hr
      have hm : x ∈ inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ) := hr
      rw [preimage_range_real_unit] at hm
      exact hx hm
    · exact isOpen_range_real_unit.isClosed_compl
  · intro p hp
    apply mem_closure_iff.2
    intro W hW hpW
    obtain ⟨q, hqW, hq, ⟨x, rfl⟩⟩ := exists_retained_remainder_mem_open hp hW hpW
    refine ⟨inclusion x, hqW, x, ?_, rfl⟩
    rintro ⟨r, rfl⟩
    exact hq ⟨r, rfl⟩

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.LambdaLargeSubspace
section _Consolidated_004

/-!
# A copy of βℕ retained in Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Reflection about -1/2, extended to the real Stone–Čech compactification. -/
noncomputable def reflection : StoneCech ℝ → StoneCech ℝ :=
  stoneCechExtend (continuous_stoneCechUnit.comp
    (continuous_neg.sub (continuous_const (y := (1 : ℝ)))))

/-- The extended reflection is continuous. -/
theorem continuous_reflection : Continuous reflection := continuous_stoneCechExtend _

/-- Reflection agrees with x ↦ -x-1 on real points. -/
theorem reflection_unit (x : ℝ) : reflection (stoneCechUnit x) = stoneCechUnit (-x - 1) :=
  stoneCechExtend_stoneCechUnit _ x

/-- The extended reflection is an involution. -/
theorem reflection_involutive : Function.Involutive reflection := by
  have he : reflection ∘ reflection = id := by
    apply stoneCech_hom_ext (continuous_reflection.comp continuous_reflection) continuous_id
    funext x
    simp only [Function.comp_apply, reflection_unit, id_eq]
    congr 1
    ring
  exact fun x ↦ congrFun he x

/-- The reflected natural-number hull lies entirely in Λ. -/
theorem reflected_hull_retained (p : Ultrafilter ℕ) :
    reflection (naturalHullMap p) ∈ range inclusion := by
  have hd : Disjoint (Iic (-1 : ℝ)) (range (Nat.cast : ℕ → ℝ)) := by
    apply disjoint_left.2
    rintro x hx ⟨n, rfl⟩
    have := Nat.cast_nonneg (α := ℝ) n
    simp only [mem_Iic] at hx
    linarith
  apply hull_subset_range_inclusion isClosed_Iic hd
  have hc : IsClosed {q : Ultrafilter ℕ |
      reflection (naturalHullMap q) ∈ closure (stoneCechUnit '' Iic (-1 : ℝ))} :=
    isClosed_closure.preimage (continuous_reflection.comp continuous_naturalHullMap)
  refine denseRange_pure.induction_on p hc ?_
  intro n
  rw [naturalHullMap_pure]
  change reflection (stoneCechUnit (n : ℝ)) ∈ _
  rw [reflection_unit]
  apply subset_closure
  refine ⟨-(n : ℝ) - 1, ?_, rfl⟩
  simp only [mem_Iic]
  have := Nat.cast_nonneg (α := ℝ) n
  linarith

/-- A canonical copy of βℕ in Λ, obtained from the negative integers. -/
noncomputable def retainedNaturals (p : Ultrafilter ℕ) : GillmanJerisonLambda :=
  ⟨reflection (naturalHullMap p), by
    obtain ⟨q, hq⟩ := reflected_hull_retained p
    exact hq ▸ q.property⟩

/-- The retained copy of βℕ is continuous. -/
theorem continuous_retainedNaturals : Continuous retainedNaturals :=
  (continuous_reflection.comp continuous_naturalHullMap).subtype_mk _

/-- Distinct ultrafilters give distinct retained points. -/
theorem injective_retainedNaturals : Function.Injective retainedNaturals := by
  intro p q h
  exact injective_naturalHullMap
    (reflection_involutive.injective (congrArg Subtype.val h))

/-- The retained copy is a closed embedding. -/
theorem isClosedEmbedding_retainedNaturals : Topology.IsClosedEmbedding retainedNaturals :=
  continuous_retainedNaturals.isClosedEmbedding injective_retainedNaturals

/-- Λ has at least two to the continuum many points. -/
theorem two_power_continuum_le_mk :
    2 ^ Cardinal.continuum ≤ Cardinal.mk GillmanJerisonLambda := by
  rw [← UltrafilterCardinalities.stoneCech]
  exact Cardinal.mk_le_of_injective injective_retainedNaturals

/-- Λ does not have cardinality continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum GillmanJerisonLambda := by
  intro h
  have hle := two_power_continuum_le_mk
  change Cardinal.mk GillmanJerisonLambda = Cardinal.continuum at h
  rw [h] at hle
  exact (Cardinal.cantor Cardinal.continuum).not_ge hle

/-- Λ is not first countable, since its retained copy of βℕ is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology GillmanJerisonLambda := by
  intro h
  let := h
  let : FirstCountableTopology (Ultrafilter ℕ) :=
    isClosedEmbedding_retainedNaturals.isEmbedding.firstCountableTopology
  exact StoneCechNaturals.not_seqCompactSpace inferInstance

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.LambdaPaths
section _Consolidated_005

/-!
# Paths cannot leave the real subspace of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- The real subspace of Λ is sequentially closed. -/
theorem isSeqClosed_range_real : IsSeqClosed (range real) := by
  rw [← preimage_range_real_unit]
  exact isSeqClosed_real_stoneCech.preimage isEmbedding_inclusion.continuous.seqContinuous

/-- A map from a connected sequential space that meets the real subspace stays in it. -/
theorem map_mem_real_of_connected_sequential {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [SequentialSpace X] {f : X → GillmanJerisonLambda}
    (hf : Continuous f) {x : X} (hx : f x ∈ range real) (y : X) : f y ∈ range real := by
  have hc : IsClopen (f ⁻¹' range real) :=
    ⟨(isSeqClosed_range_real.preimage hf.seqContinuous).isClosed,
      isOpen_range_real.preimage hf⟩
  have he := hc.eq_univ ⟨x, hx⟩
  change y ∈ f ⁻¹' range real
  rw [he]
  trivial

/-- Any point joined by a path to a real point is itself real. -/
theorem joined_real_mem {x : ℝ} {p : GillmanJerisonLambda} (h : Joined (real x) p) :
    p ∈ range real := by
  obtain ⟨γ⟩ := h
  have hzero : γ 0 ∈ range real := by simp
  have hone := map_mem_real_of_connected_sequential γ.continuous hzero 1
  simpa using hone

/-- The retained nonreal points prevent path connectedness of Λ. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace GillmanJerisonLambda := by
  intro h
  have hs : Function.Surjective real := fun p ↦
    joined_real_mem (h.joined (real 0) p)
  apply not_cardinalityContinuum
  exact (Cardinal.mk_congr (Equiv.ofBijective real ⟨isEmbedding_real.injective, hs⟩)).symm.trans
    Cardinal.mk_real

/-- Λ is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace GillmanJerisonLambda
    := by
  intro h
  let := h
  exact not_pathPreconnectedSpace inferInstance

/-- Λ is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_pathPreconnectedSpace pathPreconnectedSpace_of_locallyPathConnectedSpace

/-- Λ is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    GillmanJerisonLambda := by
  intro h
  let := h
  exact not_locallyPathConnectedSpace inferInstance

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.LambdaMetacompactness
section _Consolidated_006

/-!
# Countable metacompactness of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

instance : CountablyMetacompactSpace GillmanJerisonLambda := by
  let F : ℕ → Set GillmanJerisonLambda
    | 0 => (range real)ᶜ
    | n + 1 => real '' Icc (-(n : ℝ)) n
  have hc (n : ℕ) : IsClosed (F n) := by
    cases n with
    | zero => exact isOpen_range_real.isClosed_compl
    | succ n => exact (isCompact_Icc.image continuous_real).isClosed
  have hk (n : ℕ) : IsCountablyCompact (F n) := by
    cases n with
    | zero => exact isCountablyCompact_remainder
    | succ n => exact (isCompact_Icc.image continuous_real).isCountablyCompact
  apply countablyMetacompactSpace_of_closed_countablyCompact_cover F hc hk
  apply eq_univ_of_forall
  intro p
  by_cases hp : p ∈ range real
  · obtain ⟨x, rfl⟩ := hp
    obtain ⟨n, hn⟩ := exists_nat_gt |x|
    exact mem_iUnion.2 ⟨n + 1, x, abs_le.1 hn.le, rfl⟩
  · exact mem_iUnion.2 ⟨0, hp⟩

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.LambdaLocalConnectedness
section _Consolidated_007

/-!
# Λ is not locally connected

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Λ is not locally connected: a retained half-integer remainder point has no connected
neighbourhood avoiding the integer hull. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace GillmanJerisonLambda := by
  intro hlocal
  let A : Set ℝ := (fun x : ℝ ↦ x - 1 / 2) ⁻¹' range (Int.cast : ℤ → ℝ)
  let B : Set ℝ := range (Int.cast : ℤ → ℝ)
  have hA : IsClosed A := Int.isClosedEmbedding_coe_real.isClosed_range.preimage
    (continuous_id.sub continuous_const)
  have hB : IsClosed B := Int.isClosedEmbedding_coe_real.isClosed_range
  have hd : Disjoint A B := by
    apply disjoint_left.2
    rintro x ⟨z, hz⟩ ⟨k, rfl⟩
    have he : (2 : ℝ) * (k : ℝ) - 2 * (z : ℝ) = 1 := by linarith
    have hi : (2 : ℤ) * k - 2 * z = 1 := by exact_mod_cast he
    omega
  have hu : ¬BddAbove (abs '' A) := by
    rintro ⟨M, hM⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have ha : (n : ℝ) + 1 / 2 ∈ A := by
      exact ⟨(n : ℤ), by push_cast; ring⟩
    have hh := hM ⟨(n : ℝ) + 1 / 2, ha, rfl⟩
    have hab := le_abs_self ((n : ℝ) + 1 / 2)
    linarith
  obtain ⟨p, hpA, hpnon⟩ := exists_nonreal_hull_point hA hu
  have hdn : Disjoint A (range (Nat.cast : ℕ → ℝ)) := hd.mono_right (by
    rintro x ⟨n, rfl⟩
    exact ⟨(n : ℤ), by simp⟩)
  obtain ⟨q, hq⟩ := hull_subset_range_inclusion hA hdn hpA
  have hpB : p ∉ closure (stoneCechUnit '' B) :=
    fun hb ↦ disjoint_left.1 (disjoint_stoneCech_hulls hA hB hd) hpA hb
  let W := inclusion ⁻¹' (closure (stoneCechUnit '' B))ᶜ
  have hW : IsOpen W := isClosed_closure.isOpen_compl.preimage isEmbedding_inclusion.continuous
  have hqW : q ∈ W := by change inclusion q ∉ _; rwa [hq]
  obtain ⟨V, hVU, hVo, hqV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlocal q W (hW.mem_nhds hqW)
  obtain ⟨_, hxV, x, rfl⟩ := denseRange_real.inter_open_nonempty V hVo ⟨q, hqV⟩
  have havoid (z : ℤ) : real (z : ℝ) ∉ V := by
    intro hz
    exact hVU hz (subset_closure ⟨(z : ℝ), mem_range_self z, rfl⟩)
  have hlt : (⌊x⌋ : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) (by
    intro he
    apply havoid ⌊x⌋
    rw [he]
    exact hxV)
  have hsub := connected_subset_real_interval hVc.isPreconnected hlt (Int.lt_floor_add_one x)
    hxV (havoid ⌊x⌋) (show real ((⌊x⌋ : ℝ) + 1) ∉ V by
      simpa using havoid (⌊x⌋ + 1))
  obtain ⟨y, _, hy⟩ := hsub hqV
  apply hpnon
  refine ⟨y, ?_⟩
  exact (congrArg inclusion hy).trans hq

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.LambdaCovering
section _Consolidated_008

/-!
# The countable paracompactness obstruction for Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.GillmanJerisonLambda

/-- Λ is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_countablyCompactSpace
    countablyCompactSpace_of_pseudocompact_of_countablyParacompact

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.LambdaConnectedness
section _Consolidated_009

/-!
# Connectedness obstructions from the real subspace of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.GillmanJerisonLambda

/-- The embedded real line prevents Λ from being biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace GillmanJerisonLambda :=
  not_biconnected_of_continuous_injective_real real continuous_real isEmbedding_real.injective

/-- Λ has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint GillmanJerisonLambda := by
  intro h
  let := h
  exact not_biconnectedSpace inferInstance

/-- The embedded real line supplies nonconstant paths in Λ. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : TotallyPathDisconnectedSpace ℝ :=
    TotallyPathDisconnectedSpace.of_injective isEmbedding_real.injective continuous_real
  have hs : Subsingleton ℝ := TotallyPathDisconnectedSpace.subsingleton
  exact zero_ne_one (hs.elim 0 1)

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_009

-- Source: TopologyByExample.Spaces.LambdaCompactification
section _Consolidated_010

/-!
# The Stone–Čech compactification of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Extend the ambient inclusion to the compactification of Λ. -/
noncomputable def compactificationMap : StoneCech GillmanJerisonLambda → StoneCech ℝ :=
  stoneCechExtend isEmbedding_inclusion.continuous

/-- The compactification map is continuous. -/
theorem continuous_compactificationMap : Continuous compactificationMap :=
  continuous_stoneCechExtend isEmbedding_inclusion.continuous

/-- Extend the real inclusion in Λ to its compactification. -/
noncomputable def inverseCompactificationMap : StoneCech ℝ → StoneCech GillmanJerisonLambda :=
  stoneCechExtend (continuous_stoneCechUnit.comp continuous_real)

/-- The inverse compactification map is continuous. -/
theorem continuous_inverseCompactificationMap : Continuous inverseCompactificationMap :=
  continuous_stoneCechExtend (continuous_stoneCechUnit.comp continuous_real)

/-- The inverse map agrees with the canonical unit on the whole of Λ. -/
theorem inverseCompactificationMap_inclusion :
    inverseCompactificationMap ∘ inclusion = stoneCechUnit := by
  apply denseRange_real.equalizer
    (continuous_inverseCompactificationMap.comp isEmbedding_inclusion.continuous)
    continuous_stoneCechUnit
  funext x
  change inverseCompactificationMap (stoneCechUnit x) = stoneCechUnit (real x)
  exact stoneCechExtend_stoneCechUnit _ x

/-- The compactification maps are inverse on βΛ. -/
theorem inverse_compactificationMap :
    inverseCompactificationMap ∘ compactificationMap = id := by
  apply stoneCech_hom_ext
    (continuous_inverseCompactificationMap.comp continuous_compactificationMap) continuous_id
  funext x
  change inverseCompactificationMap (compactificationMap (stoneCechUnit x)) = stoneCechUnit x
  change inverseCompactificationMap
    (stoneCechExtend isEmbedding_inclusion.continuous (stoneCechUnit x)) = stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  exact congrFun inverseCompactificationMap_inclusion x

/-- The compactification maps are inverse on βℝ. -/
theorem compactificationMap_inverse :
    compactificationMap ∘ inverseCompactificationMap = id := by
  apply stoneCech_hom_ext
    (continuous_compactificationMap.comp continuous_inverseCompactificationMap) continuous_id
  funext x
  change compactificationMap
    (stoneCechExtend (continuous_stoneCechUnit.comp continuous_real) (stoneCechUnit x)) =
      stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  change stoneCechExtend isEmbedding_inclusion.continuous (stoneCechUnit (real x)) = stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  rfl

/-- The canonical identification βΛ ≃ βℝ. -/
noncomputable def compactificationHomeomorph : StoneCech GillmanJerisonLambda ≃ₜ StoneCech ℝ where
  toFun := compactificationMap
  invFun := inverseCompactificationMap
  left_inv x := congrFun inverse_compactificationMap x
  right_inv x := congrFun compactificationMap_inverse x
  continuous_toFun := continuous_compactificationMap
  continuous_invFun := continuous_inverseCompactificationMap

/-- The compactification identification extends the actual ambient inclusion of Λ. -/
theorem compactificationHomeomorph_unit (x : GillmanJerisonLambda) :
    compactificationHomeomorph (stoneCechUnit x) = inclusion x :=
  stoneCechExtend_stoneCechUnit isEmbedding_inclusion.continuous x

end TopologyByExample.GillmanJerisonLambda

end
end _Consolidated_010

-- Source: TopologyByExample.Spaces.LambdaProfile
section _Consolidated_011

/-!
# The complete property profile of Gillman–Jerison's Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

end _Consolidated_011
