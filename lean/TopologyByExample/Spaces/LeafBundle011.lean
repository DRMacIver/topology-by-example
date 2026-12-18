/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
public import TopologyByExample.Spaces.FiniteRSWSum
public import TopologyByExample.Spaces.MarkedBalogh
import all TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.NovakCofiniteExtension
import all TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.FiniteZeroCover
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.TinyBundle054

/-!
# `TopologyByExample.Spaces.LeafBundle011`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BrianStack
section _Consolidated_001

/-!
# Brian's stack of Bernstein sets

We colour the real line with countably many colours so that each colour meets every
uncountable closed set. In the stack topology, neighbourhoods only need to contain
nearby points of strictly lower colour. See Will Brian's MathOverflow answer 416752.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Cardinal Set Topology Filter TopologicalSpace

namespace TopologyByExample.BrianStack

private abbrev Target := {s : Set ℝ // IsClosed s ∧ ¬s.Countable}

private theorem target_size (s : Target) : #s.val = 𝔠 := by
  obtain ⟨f, hsub, _, hi⟩ := s.property.1.exists_nat_bool_injection_of_not_countable s.property.2
  apply le_antisymm ((mk_set_le _).trans_eq mk_real)
  have h := mk_le_mk_of_subset hsub
  rwa [mk_range_eq f hi, ← power_def, mk_bool, mk_nat, two_power_aleph0] at h

private theorem target_bound : #(Target × ℕ) ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis ℝ
  let : Countable B := hBc.to_subtype
  let code : Target → Set B := fun s ↦ {b | (b : Set ℝ) ⊆ s.valᶜ}
  have hi : Function.Injective code := by
    intro s t he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff s.property.1.isOpen_compl t.property.1.isOpen_compl
    exact fun U hU ↦ Set.ext_iff.mp he ⟨U, hU⟩
  have h : #Target ≤ 𝔠 := calc
    #Target ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0
  simp only [mk_prod, mk_nat, lift_id]
  exact (mul_le_mul' h aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum)

open BernsteinRecursion in
private theorem exists_level : ∃ f : ℝ → ℕ, ∀ s : Target, ∀ n, ∃ x ∈ s.val, f x = n := by
  let : Nonempty Target := ⟨⟨univ, isClosed_univ, not_countable_univ⟩⟩
  obtain ⟨e⟩ := (le_def _ _).1 (target_bound.trans_eq cardinal_index.symm)
  let g := Function.invFun e
  have hg : ∀ p, g (e p) = p := Function.leftInverse_invFun e.injective
  let C : Index → Set ℝ := fun a ↦ (g a).1.val
  have hC : ∀ a, #(C a) = 𝔠 := fun a ↦ target_size (g a).1
  let p : Index → ℝ := fun a ↦ (pairs C hC a).1
  refine ⟨Function.extend p (fun a ↦ (g a).2) (fun _ ↦ 0), fun s n ↦ ⟨p (e (s, n)), ?_, ?_⟩⟩
  · simpa only [C, hg] using (pairs_spec C hC (e (s, n))).1
  · rw [(show Function.Injective p from first_injective C hC).extend_apply, hg]

/-- The rank of a point in a countable partition of the line into Bernstein sets. -/
def level : ℝ → ℕ := exists_level.choose

/-- Every level meets every uncountable closed set. -/
theorem meets {s : Set ℝ} (hs : IsClosed s) (hu : ¬s.Countable) (n : ℕ) :
    ∃ x ∈ s, level x = n :=
  exists_level.choose_spec ⟨s, hs, hu⟩ n

/-- The real line with Brian's topology. -/
structure Space where
  /-- The underlying real coordinate. -/
  val : ℝ

/-- A basic neighbourhood, parameterised by an ordinary open set. -/
def basic (x : Space) (U : Set ℝ) : Set Space :=
  {y | y = x ∨ y.val ∈ U ∧ level y.val < level x.val}

instance : TopologicalSpace Space where
  IsOpen s := ∀ x ∈ s, ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧ basic x U ⊆ s
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, ho, hxU, hu⟩ := hs x hx.1
    obtain ⟨V, hp, hxV, hv⟩ := ht x hx.2
    refine ⟨U ∩ V, ho.inter hp, ⟨hxU, hxV⟩, ?_⟩
    rintro y (rfl | ⟨⟨hy, hz⟩, h⟩)
    · exact hx
    · exact ⟨hu (.inr ⟨hy, h⟩), hv (.inr ⟨hz, h⟩)⟩
  isOpen_sUnion s hs x hx := by
    obtain ⟨t, ht, hx⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hxU, hu⟩ := hs t ht x hx
    exact ⟨U, ho, hxU, hu.trans (subset_sUnion_of_mem ht)⟩

/-- Basic neighbourhoods are open by transitivity of the rank inequality. -/
theorem isOpen_basic (x : Space) {U : Set ℝ} (ho : IsOpen U) (hx : x.val ∈ U) :
    IsOpen (basic x U) := by
  rintro y (rfl | ⟨hy, hyx⟩)
  · exact ⟨U, ho, hx, Subset.rfl⟩
  refine ⟨U, ho, hy, ?_⟩
  rintro z (rfl | ⟨hz, hzy⟩)
  · exact .inr ⟨hy, hyx⟩
  · exact .inr ⟨hz, hzy.trans hyx⟩

/-- The real coordinate is continuous. -/
theorem continuous_val : Continuous Space.val := by
  apply continuous_def.mpr
  intro U ho x hx
  refine ⟨U, ho, hx, ?_⟩
  rintro y (rfl | ⟨hy, _⟩)
  · exact hx
  · exact hy

/-- There are continuum many points. -/
theorem cardinality : #Space = 𝔠 :=
  (mk_congr (show Space ≃ ℝ from ⟨Space.val, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩)).trans mk_real

/-- The real coordinate is unbounded. -/
theorem not_pseudocompact : ¬PseudocompactSpace Space := by
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨Space.val, continuous_val⟩).1
  exact (lt_add_one M).not_ge (hM ⟨⟨M + 1⟩, rfl⟩)

instance : Nontrivial Space := ⟨⟨⟨0⟩, ⟨1⟩, fun h ↦ zero_ne_one (congrArg Space.val h)⟩⟩

/-- The real coordinate determines the point. -/
theorem val_injective : Function.Injective Space.val := by
  rintro ⟨x⟩ ⟨y⟩ h
  exact congrArg Space.mk h

/-- The Euclidean topology is a metrizable compression. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨TopologicalSpace.induced Space.val inferInstance,
    continuous_iff_le_induced.1 continuous_val, ?_⟩
  let : TopologicalSpace Space := TopologicalSpace.induced Space.val inferInstance
  exact (show IsEmbedding Space.val from ⟨⟨rfl⟩, val_injective⟩).metrizableSpace

/-- Euclidean balls of radii tending to zero give a countable basis at each point. -/
theorem first_countable : FirstCountableTopology Space := by
  constructor
  intro x
  let B : ℕ → Set ℝ := fun n ↦ Metric.ball x.val (1 / (n + 1 : ℝ))
  suffices (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ basic x (B n)) from
    this.isCountablyGenerated
  constructor
  intro s
  constructor
  · intro hs
    obtain ⟨t, ht, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨U, hu, hxU, hsub⟩ := ho x hx
    obtain ⟨n, hn, hnU⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp (hu.mem_nhds hxU)
    refine ⟨n, hn, fun y hy ↦ ht (hsub ?_)⟩
    exact hy.imp_right fun h ↦ ⟨hnU h.1, h.2⟩
  · rintro ⟨n, _, hn⟩
    have hx : x.val ∈ B n := Metric.mem_ball_self (by positivity)
    exact mem_of_superset ((isOpen_basic x Metric.isOpen_ball hx).mem_nhds (.inl rfl)) hn

/-- Any point of minimum rank in a subset is isolated in it. -/
theorem scattered : ScatteredSpace Space := by
  rw [scatteredSpace_iff_exists_isolated]
  intro s hs
  obtain ⟨x, hx, hmin⟩ :=
    (wellFounded_lt.onFun (f := fun x : Space ↦ level x.val)).has_min s hs
  refine ⟨x, hx, basic x univ, (isOpen_basic x isOpen_univ (mem_univ _)).mem_nhds (.inl rfl), ?_⟩
  rintro y ⟨hy, hys⟩
  exact hy.resolve_right fun h ↦ hmin y hys h.2

/-- For each rank, neighbourhoods one rank higher cover all but countably many points.
Label each of these neighbourhoods by an ordinary open set, then use second countability. -/
theorem lindelof : LindelofSpace Space := by
  classical
  constructor
  rw [isLindelof_iff_countable_subcover]
  intro ι U ho hcover
  choose i hi using fun x : Space ↦ mem_iUnion.mp (hcover (mem_univ x))
  choose V hV hxV hsub using fun x : Space ↦ ho (i x) x (hi x)
  have step (n : ℕ) : ∃ t : Set ι, t.Countable ∧
      ∀ x : Space, level x.val = n → ∃ j ∈ t, x ∈ U j := by
    let L := {x : Space // level x.val = n + 1}
    let W : L → Set ℝ := fun x ↦ V x.val
    have hW : ∀ x, IsOpen (W x) := fun x ↦ hV x.val
    obtain ⟨a, ha, he⟩ := eq_open_union_countable W hW
    have hc : (⋃ x, W x)ᶜ.Countable := by
      by_contra h
      obtain ⟨r, hr, hn⟩ := meets (isOpen_iUnion hW).isClosed_compl h (n + 1)
      exact hr (mem_iUnion.mpr ⟨⟨⟨r⟩, hn⟩, hxV ⟨r⟩⟩)
    refine ⟨(fun x : L ↦ i x.val) '' a ∪ (fun r ↦ i ⟨r⟩) '' (⋃ x, W x)ᶜ,
      (ha.image _).union (hc.image _), ?_⟩
    intro x hx
    by_cases h : x.val ∈ ⋃ y, W y
    · rw [← he] at h
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
      refine ⟨i y.val, .inl ⟨y, hy, rfl⟩, hsub y.val (.inr ⟨hxy, ?_⟩)⟩
      rw [hx, y.property]
      exact Nat.lt_succ_self n
    · exact ⟨i x, .inr ⟨x.val, h, rfl⟩, hi x⟩
  choose t ht h using step
  refine ⟨⋃ n, t n, countable_iUnion ht, ?_⟩
  intro x _
  obtain ⟨j, hj, hx⟩ := h (level x.val) x rfl
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨_, hj⟩, hx⟩

end TopologyByExample.BrianStack

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CoarseSeparation
section _Consolidated_002

/-!
# Hyperconnectedness and compactness for three coarse topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces

namespace RationalAffinePlaneCoLineSpace

attribute [local instance] planeTopology

private theorem infinite_line {x y : Plane} (h : x ≠ y) : (spanLine x y).Infinite := by
  apply (Set.infinite_range_of_injective (AffineMap.lineMap_injective ℚ h)).mono
  rintro _ ⟨t, rfl⟩
  exact AffineMap.lineMap_mem_affineSpan_pair t x y

private theorem plane_preirreducible : PreirreducibleSpace Plane := by
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU ⟨x, hx⟩ ↦
    dense_iff_inter_open.2 fun V hV ⟨y, hy⟩ ↦ ?_
  by_cases h : x = y
  · exact ⟨y, hy, h ▸ hx⟩
  have hl : IsLine (spanLine x y) := ⟨x, y, rfl⟩
  have h₁ := finite_line_sdiff hl hU (left_mem_affineSpan_pair ℚ x y) hx
  have h₂ := finite_line_sdiff hl hV (right_mem_affineSpan_pair ℚ x y) hy
  by_contra hn
  apply infinite_line h
  exact (h₁.union h₂).subset fun z hz ↦ by
    by_cases hu : z ∈ U
    · exact Or.inr ⟨hz, fun hv ↦ hn ⟨z, hv, hu⟩⟩
    · exact Or.inl ⟨hz, hu⟩

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  let := plane_preirreducible
  exact equivPlane.symm.surjective.preirreducibleSpace equivPlane.symm.continuous

private theorem compact_of_compact_remainder {K : Set Plane}
    (h : ∀ x ∈ K, ∀ U : Set Plane, IsOpen U → x ∈ U → IsCompact (K \ U)) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hx)
  obtain ⟨t, ht⟩ := (h x hx _ (hU i) hi).elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hu⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.1 (ht ⟨hz, hu⟩)
  exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

private theorem compact_subset (K : Set Plane) : IsCompact K := by
  refine compact_of_compact_remainder fun x _ U hU hx ↦ ?_
  obtain ⟨F, hF, hl, hc⟩ := finite_lines_at hU hx
  have he : K \ U = ⋃ L ∈ F, (K \ U) ∩ L := by
    refine Subset.antisymm (fun z hz ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨L, hL, hzL⟩ := mem_sUnion.1 (hc hz.2)
    exact mem_iUnion₂.2 ⟨L, hL, hz, hzL⟩
  rw [he]
  refine hF.isCompact_biUnion fun L hL ↦ compact_of_compact_remainder fun p hp V hV hpV ↦ ?_
  apply Set.Finite.isCompact
  exact (finite_line_sdiff (hl L hL).1 hV hp.2 hpV).subset fun _ hz ↦ ⟨hz.1.2, hz.2⟩

theorem noetherianSpace : NoetherianSpace Space := by
  refine noetherianSpace_iff_isCompact.2 fun K ↦ ?_
  simpa using (compact_subset (equivPlane '' K)).image equivPlane.symm.continuous

theorem countable : Countable Space := equivPlane.injective.countable

theorem not_finite : ¬ Finite Space :=
  (Infinite.of_injective _ equivPlane.symm.injective).not_finite

theorem secondCountableTopology : SecondCountableTopology Space := by
  have h : subbasis.Countable := by
    apply (Set.countable_range fun p : Plane × Plane ↦ (spanLine p.1 p.2)ᶜ).mono
    intro U hU
    obtain ⟨a, b, h⟩ := hU
    exact ⟨(a, b), by simpa only [compl_compl] using congrArg compl h.symm⟩
  have : SecondCountableTopology Plane := ⟨subbasis, h, rfl⟩
  exact equivPlane.isEmbedding.secondCountableTopology

end RationalAffinePlaneCoLineSpace

namespace NovakCofiniteExtension

theorem not_compactSpace : ¬ CompactSpace Space :=
  fun _ ↦ not_countablyMetacompactSpace_square inferInstance

private theorem uncountableA : Uncountable A := _root_.CofiniteTopology.of.injective.uncountable

theorem not_countable : ¬ Countable Space := by
  have := uncountableA
  exact (Sum.inr_injective (α := NovakSpace.Carrier) (β := A)).uncountable.not_countable

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  have := uncountableA
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU hu ↦
    dense_iff_inter_open.2 fun V hV hv ↦ ?_
  obtain ⟨a, ha⟩ := ((hU.2 hu).union (hV.2 hv)).exists_notMem
  exact ⟨extra a, by_contra fun h ↦ ha (.inr h), by_contra fun h ↦ ha (.inl h)⟩

theorem baireSpace_square : BaireSpace (Space × Space) := by
  have := uncountableA
  let d : A → Space × Space := fun a ↦ (extra a, extra a)
  refine ⟨fun U hU hd ↦ dense_iff_inter_open.2 fun V hV hv ↦ ?_⟩
  have : Nonempty (Space × Space) := hv.to_subtype.map Subtype.val
  have hc : (⋃ n, (d ⁻¹' U n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (finite_compl_diagonal (hU n) (hd n).nonempty).countable
  by_contra hn
  apply not_countable_univ (α := A)
  apply ((finite_compl_diagonal hV hv).countable.union hc).mono
  intro a _
  by_cases h : d a ∈ V
  · right
    by_contra h'
    exact hn ⟨d a, h, mem_iInter.2 fun n ↦ by_contra fun he ↦ h' (mem_iUnion.2 ⟨n, he⟩)⟩
  · exact Or.inl h

end NovakCofiniteExtension
end TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

private theorem bddBelow_compl {U : Set Space} (h : IsOpen U) (hu : U.Nonempty) :
    BddBelow (Uᶜ : Set ℤ) := by
  rcases isClosed_iff.1 h.isClosed_compl with he | ⟨⟨F, A, B, hs⟩, _⟩
  · obtain ⟨x, hx⟩ := hu
    exact False.elim ((show x ∈ Uᶜ from he.symm ▸ mem_univ x) hx)
  change (Uᶜ : Set ℤ) ⊆ cover F A B at hs
  apply BddBelow.mono hs
  exact (F.finite_toSet.bddBelow.union ((A.finite_toSet.bddBelow_biUnion (S := a)).2 fun k _ ↦
    ⟨k, fun _ hx ↦ sub_nonneg.1 (pos_of_mem_D (P_subset_D (mem_a.1 hx))).le⟩)).union
      ((B.finite_toSet.bddBelow_biUnion (S := g)).2 fun k _ ↦
        ⟨k, fun _ hx ↦ sub_nonneg.1 (pos_of_mem_D (Q_subset_D (mem_g.1 hx))).le⟩)

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU hu ↦
    dense_iff_inter_open.2 fun V hV hv ↦ ?_
  obtain ⟨k, hk⟩ := (bddBelow_compl hU hu).union (bddBelow_compl hV hv)
  obtain ⟨n, hn⟩ := exists_lt k
  exact ⟨pt n, by_contra fun h ↦ hn.not_ge (hk (.inr h)), by_contra fun h ↦ hn.not_ge (hk (.inl h))⟩

theorem countable : Countable Space := inferInstanceAs (Countable ℤ)

theorem not_finite : ¬ Finite Space := (inferInstance : Infinite ℤ).not_finite

end TopologyByExample.OpenProblems.Solutions.TbeOp4927

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.FiniteRSWProfile
section _Consolidated_003

/-!
# Dimension and separation of the finite-coordinate sections and their sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRSW

/-- Each finite-coordinate section has finite covering dimension. -/
theorem finiteDimensional (N : ℕ) : FiniteDimensionalSpace (Cut N) := by
  let _ : MetricSpace (Cut N) := metrizableSpaceMetric _
  obtain ⟨ι, hf, U, hu, hz⟩ := finite_cover N
  exact PolishSpaces.finiteDimensional_of_finite_zero_cover U hu hz

/-- The section with two free coordinates has dimension greater than one. -/
theorem not_dimAtMostOne : ¬ DimAtMostOneSpace (Cut 2) :=
  fun h ↦ not_coveringDimLe 1 h.out

/-- The two-coordinate section is not a singleton. -/
theorem cut_nontrivial : Nontrivial (Cut 2) :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_dimAtMostOne PolishSpaces.dimAtMostOne_of_subsingleton

/-- The sum contains at least two distinct points. -/
theorem sum_nontrivial : Nontrivial SumSpace :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    not_finiteDimensional PolishSpaces.finiteDimensional_of_subsingleton

private theorem separated {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TotallySeparatedSpace Y] {f : X → Y} (hc : Continuous f) (hi : Injective f) :
    TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (hi.ne hxy)
  exact ⟨f ⁻¹' U, hU.preimage hc, hx, hy⟩

private def includeCut (N : ℕ) (x : Cut N) : RSWSpace := ⟨x.val, x.property.1⟩

private theorem continuous_includeCut (N : ℕ) : Continuous (includeCut N) :=
  continuous_subtypeVal.subtype_mk _

/-- Total separation is inherited from the Rubin–Schori–Walsh space. -/
theorem cut_totallySeparated (N : ℕ) : TotallySeparatedSpace (Cut N) := by
  have := rswSpace_totallySeparated
  exact separated (continuous_includeCut N) fun _ _ h ↦
    Subtype.ext (congrArg (fun t : RSWSpace ↦ t.val) h)

/-- A continuous injection to the product of a discrete space with the
original Rubin–Schori–Walsh space witnesses total separation. -/
theorem sum_totallySeparated : TotallySeparatedSpace SumSpace := by
  have := rswSpace_totallySeparated
  let f (x : SumSpace) : ℕ × RSWSpace := (x.1, includeCut _ x.2)
  have hc : Continuous f := continuous_sigma_iff.mpr
    fun n ↦ continuous_const.prodMk (continuous_includeCut _)
  apply separated hc
  rintro ⟨m, x⟩ ⟨n, y⟩ h
  have he : m = n := congrArg Prod.fst h
  subst n
  have he : x = y := Subtype.ext (congrArg (fun t : ℕ × RSWSpace ↦ t.2.val) h)
  rw [he]

/-- The two-coordinate section is finite-dimensional. -/
theorem cut_two_finiteDimensional : FiniteDimensionalSpace (Cut 2) := finiteDimensional 2

/-- The two-coordinate section is totally separated. -/
theorem cut_two_totallySeparated : TotallySeparatedSpace (Cut 2) := cut_totallySeparated 2

end TopologyByExample.FiniteRSW

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.HilbertSpaceCountableComplement
section _Consolidated_004

/-!
# The Hilbert space `ℓ²` with the countable complement topology

`TopologyByExample.HilbertCountableComplement` is the Hilbert space `ℓ²` of square summable real
sequences, whose open sets are the empty set and the norm open sets with countable complement.

Since the topology is coarser than the norm topology, norm continuous paths are continuous. For a
countable set `C` and points `p ≠ q` outside `C`, a one parameter family of parabolic arcs from `p`
to `q` has pairwise disjoint members off the endpoints, so one of them misses `C`; this makes the
space arc connected and locally arc connected. The compact sets have nowhere dense norm closure
(an infinite uniformly discrete set in a compact set would give an open cover with no finite
subcover), so the space is neither `σ`-compact (Baire) nor weakly locally compact. A designated
point with cocountable neighbourhoods gives a winning strategy in the Rothberger game.

## Main results

* `HilbertCountableComplement.injectivelyPathConnectedSpace`,
  `.locallyInjectivelyPathConnectedSpace`
* `HilbertCountableComplement.not_embeddedArcConnected`
* `HilbertCountableComplement.preirreducibleSpace`, `.t1Space`, `.wins_history`
* `HilbertCountableComplement.not_sigmaCompactSpace`, `.not_weaklyLocallyCompactSpace`

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- The Hilbert space `ℓ²` of square summable real sequences. -/
abbrev Ell2 : Type := lp (fun _ : ℕ => ℝ) 2

/-- The topology on `ℓ²` whose nonempty open sets are the norm open sets with countable
complement. -/
@[instance_reducible]
def countableComplementNorm : TopologicalSpace Ell2 where
  IsOpen s := _root_.IsOpen s ∧ (s.Nonempty → sᶜ.Countable)
  isOpen_univ := ⟨isOpen_univ, by simp only [univ_nonempty, compl_univ, countable_empty, imp_self]⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, by
      rintro ⟨x, hxs, hxt⟩
      rw [compl_inter]
      exact (hs.2 ⟨x, hxs⟩).union (ht.2 ⟨x, hxt⟩)⟩
  isOpen_sUnion S h :=
    ⟨isOpen_sUnion fun s hs ↦ (h s hs).1, by
      rintro ⟨x, t, hts, hxt⟩
      rw [compl_sUnion]
      exact ((h t hts).2 ⟨x, hxt⟩).mono (sInter_subset_of_mem (mem_image_of_mem _ hts))⟩

/-- The Hilbert space `ℓ²` whose open sets are the empty set and the norm open sets with countable
complement. -/
abbrev HilbertCountableComplement : Type :=
  WithTopology Ell2 countableComplementNorm

namespace HilbertCountableComplement

/-- The identity map from `ℓ²` to the space. -/
abbrev toX : Ell2 → HilbertCountableComplement := WithTopology.toTopology _

/-- The identity map from the space to `ℓ²`. -/
abbrev ofX : HilbertCountableComplement → Ell2 := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

/-- The open sets of the space. -/
theorem isOpen_iff {s : Set HilbertCountableComplement} :
    IsOpen s ↔ IsOpen (toX ⁻¹' s) ∧ ((toX ⁻¹' s).Nonempty → (toX ⁻¹' s)ᶜ.Countable) :=
  Iff.rfl

/-- The identity from the norm topology is continuous. -/
theorem continuous_toX : Continuous toX :=
  continuous_def.2 fun _ hs ↦ (isOpen_iff.1 hs).1

/-- Complements of preimages are countable if the complement is. -/
theorem countable_compl {u : Set HilbertCountableComplement} (h : (toX ⁻¹' u)ᶜ.Countable) :
    uᶜ.Countable :=
  h.preimage ofX_injective

/-- `ℓ²` is uncountable. -/
instance : Uncountable Ell2 :=
  Function.Injective.uncountable (f := fun a : ℝ ↦ lp.single 2 0 a) fun a b h ↦ by
    simpa only [lp.single_apply, Pi.single_eq_same] using congrArg (fun f : Ell2 ↦ f 0) h

/-- The space is nonempty and uncountable. -/
instance : Uncountable HilbertCountableComplement :=
  toX_injective.uncountable

/-- The space is T₁. -/
instance t1Space : T1Space HilbertCountableComplement where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hc : (toX ⁻¹' ({x} : Set HilbertCountableComplement))ᶜᶜ.Countable := by
      rw [compl_compl]
      exact ((Set.subsingleton_singleton.preimage toX_injective).finite).countable
    refine ⟨?_, fun _ ↦ hc⟩
    rw [← isClosed_compl_iff, preimage_compl, compl_compl]
    exact (Set.subsingleton_singleton.preimage toX_injective).isClosed

/-- Any two nonempty open sets meet: the space is hyperconnected. -/
instance preirreducibleSpace : PreirreducibleSpace HilbertCountableComplement := by
  refine ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ ?_⟩
  by_contra hne
  have h1 := (isOpen_iff.1 hu).2 ⟨ofX x, hxu⟩
  have h2 := (isOpen_iff.1 hv).2 ⟨ofX y, hyv⟩
  apply not_countable_univ (α := Ell2)
  refine (h1.union h2).mono fun z _ ↦ ?_
  by_contra hz
  simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
  exact hne ⟨toX z, mem_univ _, hz.1, hz.2⟩

/-- The space is nontrivial. -/
instance : Nontrivial HilbertCountableComplement :=
  ⟨⟨toX 0, toX (lp.single 2 0 1), fun h ↦ by
    simpa using congrArg (fun f : Ell2 ↦ f 0) (toX_injective h)⟩⟩

/-- The second player wins the Rothberger game with full history. -/
theorem wins_history : CoverGames.Wins .point .one .history HilbertCountableComplement :=
  CoverGames.strategic_of_cocountable (toX 0) fun _ hu hx ↦
    countable_compl ((isOpen_iff.1 hu).2 ⟨0, hx⟩)

/-- The second player wins the Rothberger selection game. -/
theorem wins_sequence : CoverGames.Wins .point .one .sequence HilbertCountableComplement :=
  wins_history.selection

section Arcs

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Coordinates with respect to two orthogonal nonzero vectors are unique. -/
theorem coord_unique {d u : E} (hd : d ≠ 0) (hu : u ≠ 0) (hdu : inner ℝ d u = 0) {t t' s s' : ℝ}
    (h : t • d + s • u = t' • d + s' • u) : t = t' ∧ s = s' := by
  have h1 := congrArg (fun z ↦ inner ℝ z d) h
  have h2 := congrArg (fun z ↦ inner ℝ z u) h
  have hud : inner ℝ u d = 0 := by rw [real_inner_comm]; exact hdu
  simp only [inner_add_left, inner_smul_left, hdu, hud, real_inner_self_eq_norm_sq] at h1 h2
  have hd2 : ‖d‖ ^ 2 ≠ 0 := by positivity
  have hu2 : ‖u‖ ^ 2 ≠ 0 := by positivity
  constructor
  · simpa only [conj_trivial, mul_zero, add_zero, mul_eq_mul_right_iff, hd2, or_false] using h1
  · simpa only [conj_trivial, mul_zero, zero_add, mul_eq_mul_right_iff, hu2, or_false] using h2

/-- A nonzero vector orthogonal to a given vector, in the presence of two orthonormal vectors. -/
theorem exists_orthogonal {e : ℕ → E} (he : Orthonormal ℝ e) (d : E) :
    ∃ u : E, u ≠ 0 ∧ inner ℝ d u = 0 := by
  by_cases h0 : inner ℝ d (e 0) = 0
  · exact ⟨e 0, he.ne_zero 0, h0⟩
  · refine ⟨inner ℝ d (e 1) • e 0 - inner ℝ d (e 0) • e 1, ?_, ?_⟩
    · intro hu
      have := congrArg (fun z ↦ inner ℝ (e 1) z) hu
      have h10 : inner ℝ (e 1) (e 0) = 0 := he.inner_eq_zero (by norm_num)
      have h11 : inner ℝ (e 1) (e 1) = 1 := by simp only [inner_self_eq_norm_sq_to_K,
          he.norm_eq_one, RCLike.ofReal_real_eq_id, id_eq, one_pow]
      have h' : inner ℝ d (e 0) = 0 ∨ e 1 = 0 := by
        simpa only [inner_sub_right, inner_smul_right, h10, mul_zero, inner_self_eq_norm_sq_to_K,
            RCLike.ofReal_real_eq_id, id_eq, zero_sub, inner_zero_right, neg_eq_zero, mul_eq_zero,
            ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, pow_eq_zero_iff, norm_eq_zero] using this
      exact h'.elim h0 (he.ne_zero 1)
    · rw [inner_sub_right, inner_smul_right, inner_smul_right, mul_comm, sub_self]

/-- The arc `γ a`, joining `p` to `p + d`, bulging in direction `u` with height proportional to
`a`. -/
def arc (p d u : E) (a : ℝ) (t : unitInterval) : E :=
  p + (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u

theorem continuous_arc (p d u : E) (a : ℝ) : Continuous (arc p d u a) := by
  unfold arc
  fun_prop

/-- Two arcs through the same point other than the endpoints have the same parameter. -/
theorem arc_eq_arc {p d u : E} (hd : d ≠ 0) (hu : u ≠ 0) (hdu : inner ℝ d u = 0) {a a' : ℝ}
    {t t' : unitInterval} (h : arc p d u a t = arc p d u a' t')
    (hne : (t : ℝ) * (1 - t) ≠ 0) : a = a' := by
  unfold arc at h
  have h' : (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u
      = (t' : ℝ) • d + (a' * ((t' : ℝ) * (1 - t'))) • u := by
    simp only [add_assoc] at h
    exact add_left_cancel h
  obtain ⟨ht, hs⟩ := coord_unique hd hu hdu h'
  have ht' : t = t' := Subtype.ext ht
  subst ht'
  exact mul_right_cancel₀ hne hs

end Arcs

/-- Between two points outside a countable set there is an injective norm continuous path
avoiding the set. -/
theorem exists_injective_path_avoiding {C : Set Ell2} (hC : C.Countable) {p q : Ell2}
    (hpq : p ≠ q) (hp : p ∉ C) (hq : q ∉ C) :
    ∃ γ : unitInterval → Ell2, Continuous γ ∧ Function.Injective γ ∧ γ 0 = p ∧ γ 1 = q ∧
      ∀ t, γ t ∉ C := by
  classical
  have he : Orthonormal ℝ (fun n : ℕ ↦ (lp.single 2 n (1 : ℝ) : Ell2)) := by
    rw [orthonormal_iff_ite]
    intro i j
    simp only [lp.inner_single_left, lp.single_apply, Pi.single_apply, RCLike.inner_apply,
        conj_trivial, mul_one]
  set d : Ell2 := q - p with hd_def
  have hd : d ≠ 0 := sub_ne_zero.2 (Ne.symm hpq)
  obtain ⟨u, hu, hdu⟩ := exists_orthogonal he d
  have hne : ∀ (a : ℝ) (t : unitInterval), arc p d u a t ∈ C → (t : ℝ) * (1 - t) ≠ 0 := by
    intro a t hc h0
    have : (t : ℝ) = 0 ∨ (t : ℝ) = 1 := by
      rcases mul_eq_zero.1 h0 with h | h
      · exact Or.inl h
      · exact Or.inr (by linarith)
    unfold arc at hc
    rcases this with h | h
    · exact hp (by simpa only [h, zero_smul, add_zero, sub_zero, mul_one, mul_zero] using hc)
    · exact hq (by simpa [h, hd_def] using hc)
  -- the parameters `a` for which the arc `a` meets `C`
  let bad : Set ℝ := ⋃ c ∈ C, {a | ∃ t : unitInterval, arc p d u a t = c}
  have hbad : bad.Countable := by
    refine hC.biUnion fun c hc ↦ ?_
    refine (Set.Subsingleton.finite ?_).countable
    rintro a ⟨t, ht⟩ a' ⟨t', ht'⟩
    have hc1 : arc p d u a t ∈ C := ht ▸ hc
    exact arc_eq_arc hd hu hdu (ht.trans ht'.symm) (hne a t hc1)
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a ∉ bad := by
    by_contra h
    exact not_countable_univ (α := ℝ) (hbad.mono fun a _ ↦ not_not.1 fun ha ↦ h ⟨a, ha⟩)
  refine ⟨arc p d u a, continuous_arc p d u a, ?_, ?_, ?_, ?_⟩
  · intro t t' h
    unfold arc at h
    have h' : (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u
        = (t' : ℝ) • d + (a * ((t' : ℝ) * (1 - t'))) • u := by
      simp only [add_assoc] at h
      exact add_left_cancel h
    exact Subtype.ext (coord_unique hd hu hdu h').1
  · simp only [arc, Icc.coe_zero, zero_smul, add_zero, sub_zero, mul_one, mul_zero]
  · simp only [arc, Icc.coe_one, hd_def, one_smul, add_sub_cancel, sub_self, mul_zero, zero_smul,
      add_zero]
  · intro t ht
    exact ha (mem_iUnion₂.2 ⟨_, ht, t, rfl⟩)

/-- Every open subset of `HilbertCountableComplement` is injectively path connected. -/
theorem injectivelyPathConnectedSpace_of_isOpen {U : Set HilbertCountableComplement}
    (hU : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hC : (toX ⁻¹' U)ᶜ.Countable := (isOpen_iff.1 hU).2 ⟨ofX x.val, x.property⟩
  have hpq : ofX x.val ≠ ofX y.val := fun h ↦ hxy (Subtype.ext (ofX_injective h))
  obtain ⟨γ, hγc, hγi, hγ0, hγ1, hγU⟩ :=
    exists_injective_path_avoiding hC hpq (not_not.2 x.property) (not_not.2 y.property)
  refine ⟨⟨⟨fun t ↦ ⟨toX (γ t), not_not.1 (hγU t)⟩,
      (continuous_toX.comp hγc).subtype_mk _⟩,
      Subtype.ext (by simpa only [WithTopology.toTopology_ofTopology] using congrArg toX hγ0),
      Subtype.ext (by simpa only [WithTopology.toTopology_ofTopology] using congrArg toX hγ1)⟩,
    fun t t' h ↦ hγi (toX_injective (congrArg Subtype.val h))⟩

/-- The space is injectively path connected. -/
instance injectivelyPathConnectedSpace :
    InjectivelyPathConnectedSpace HilbertCountableComplement := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγc, hγi, hγ0, hγ1, _⟩ :=
    exists_injective_path_avoiding countable_empty (ofX_injective.ne hxy)
      (notMem_empty _) (notMem_empty _)
  exact ⟨⟨⟨fun t ↦ toX (γ t), continuous_toX.comp hγc⟩,
      by simpa using congrArg toX hγ0, by simpa using congrArg toX hγ1⟩,
    toX_injective.comp hγi⟩

/-- The space is locally injectively path connected: every open set is injectively path
connected. -/
instance locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace HilbertCountableComplement :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_of_isOpen hU⟩⟩

/-- The space is not connected by embedded arcs: any two nonempty open sets have countable
complements, so their traces on an uncountable set meet. -/
theorem not_embeddedArcConnected : ¬ ArcConnectedSpace HilbertCountableComplement := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne HilbertCountableComplement
  obtain ⟨p, hp⟩ := h.exists_arc x y hxy
  obtain ⟨u, v, hu, hv, h0u, h1v, huv⟩ := t2_separation (show (0 : unitInterval) ≠ 1 by simp)
  obtain ⟨U, hU, rfl⟩ := hp.isInducing.isOpen_iff.1 hu
  obtain ⟨V, hV, rfl⟩ := hp.isInducing.isOpen_iff.1 hv
  have hUc : Uᶜ.Countable := countable_compl ((isOpen_iff.1 hU).2 ⟨ofX (p 0), h0u⟩)
  have hVc : Vᶜ.Countable := countable_compl ((isOpen_iff.1 hV).2 ⟨ofX (p 1), h1v⟩)
  have hrange : (range p).Countable := by
    refine (hUc.union hVc).mono ?_
    rintro _ ⟨t, rfl⟩
    by_contra hz
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
    exact Set.disjoint_left.1 huv hz.1 hz.2
  have huniv : (univ : Set unitInterval).Countable :=
    (hrange.preimage hp.injective).mono (fun t _ ↦ show p t ∈ range p from ⟨t, rfl⟩)
  have : Uncountable unitInterval :=
    Cardinal.aleph0_lt_mk_iff.1 (by
      change Cardinal.aleph0 < Cardinal.mk (Icc (0 : ℝ) 1)
      rw [Cardinal.mk_Icc_real zero_lt_one]
      exact Cardinal.aleph0_lt_continuum)
  exact not_countable_univ (α := unitInterval) huniv

/-- A uniformly separated subset of `ℓ²` is closed in the norm topology. -/
private theorem isClosed_of_uniformly_separated {S : Set Ell2} {ε : ℝ} (hε : 0 < ε)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε ≤ dist x y) : IsClosed S := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro z hz
  by_cases hball : ∃ y ∈ S, dist z y < ε / 2
  · obtain ⟨y, hyS, hzy⟩ := hball
    have hpos : 0 < dist z y := dist_pos.2 fun h ↦ hz (h ▸ hyS)
    refine ⟨min (ε / 2) (dist z y), lt_min (half_pos hε) hpos, fun w hw hwS ↦ ?_⟩
    rw [Metric.mem_ball, lt_min_iff] at hw
    by_cases hwy : w = y
    · rw [hwy, dist_comm] at hw
      exact lt_irrefl _ hw.2
    · have h1 := hsep w hwS y hyS hwy
      have h2 : dist w y ≤ dist z w + dist z y := dist_triangle_left w y z
      rw [dist_comm z w] at h2
      linarith
  · push Not at hball
    refine ⟨ε / 2, half_pos hε, fun w hw hwS ↦ ?_⟩
    have h1 := hball w hwS
    have h2 : dist w z < ε / 2 := Metric.mem_ball.1 hw
    rw [dist_comm] at h2
    linarith

/-- Every compact subset of `HilbertCountableComplement` is totally bounded in `ℓ²`. -/
theorem totallyBounded_of_isCompact {K : Set HilbertCountableComplement} (hK : IsCompact K) :
    TotallyBounded (toX ⁻¹' K) := by
  classical
  by_contra hntb
  rw [Metric.totallyBounded_iff] at hntb
  push Not at hntb
  obtain ⟨ε, hε, hstep⟩ := hntb
  -- Build a sequence in `toX ⁻¹' K` with pairwise distances `≥ ε`.
  have hnext : ∀ (n : ℕ) (f : Fin n → Ell2),
      ∃ x ∈ toX ⁻¹' K, ∀ i : Fin n, ε ≤ dist x (f i) := by
    intro n f
    have h := hstep (range f) (finite_range f)
    rw [not_subset] at h
    obtain ⟨x, hxK, hxcov⟩ := h
    refine ⟨x, hxK, fun i ↦ ?_⟩
    by_contra hlt
    exact hxcov (mem_iUnion₂.2 ⟨f i, mem_range_self i, Metric.mem_ball.2 (not_le.1 hlt)⟩)
  let seq : ℕ → Ell2 := WellFounded.fix Nat.lt_wfRel.wf fun n ih ↦
    (hnext n (fun i : Fin n ↦ ih i.val i.isLt)).choose
  have hseq_spec : ∀ n : ℕ, seq n ∈ toX ⁻¹' K ∧ ∀ i < n, ε ≤ dist (seq n) (seq i) := by
    intro n
    have hdef : seq n = (hnext n (fun i : Fin n ↦ seq i.val)).choose :=
      WellFounded.fix_eq Nat.lt_wfRel.wf _ n
    have hspec := (hnext n (fun i : Fin n ↦ seq i.val)).choose_spec
    rw [← hdef] at hspec
    exact ⟨hspec.1, fun i hi ↦ hspec.2 ⟨i, hi⟩⟩
  have hsep : ∀ x ∈ range seq, ∀ y ∈ range seq, x ≠ y → ε ≤ dist x y := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · rw [dist_comm]; exact (hseq_spec n).2 m hlt
    · exact (hne rfl).elim
    · exact (hseq_spec m).2 n hgt
  set R : Set Ell2 := range seq
  have hR_closed : IsClosed R := isClosed_of_uniformly_separated hε hsep
  have hR_count : R.Countable := countable_range seq
  -- Open cover: `U 0 = ofX ⁻¹' Rᶜ`, `U (n + 1) = ofX ⁻¹' (R \ {seq n})ᶜ`.
  let U : ℕ → Set HilbertCountableComplement
    | 0 => ofX ⁻¹' Rᶜ
    | n + 1 => ofX ⁻¹' (R \ {seq n})ᶜ
  have hU_open : ∀ n, IsOpen (U n) := by
    intro n
    cases n with
    | zero =>
      rw [isOpen_iff]
      refine ⟨hR_closed.isOpen_compl, fun _ ↦ ?_⟩
      change Rᶜᶜ.Countable
      rw [compl_compl]
      exact hR_count
    | succ n =>
      rw [isOpen_iff]
      have hsub : IsClosed (R \ {seq n}) :=
        isClosed_of_uniformly_separated hε fun x hx y hy ↦ hsep x hx.1 y hy.1
      refine ⟨hsub.isOpen_compl, fun _ ↦ ?_⟩
      change (R \ {seq n})ᶜᶜ.Countable
      rw [compl_compl]
      exact hR_count.mono sdiff_subset
  have hU_cov : K ⊆ ⋃ n, U n := by
    intro z _
    by_cases hz : ofX z ∈ R
    · obtain ⟨n, hn⟩ := hz
      exact mem_iUnion.2 ⟨n + 1, by simp [U, hn]⟩
    · exact mem_iUnion.2 ⟨0, hz⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU_open hU_cov
  -- Pick `m` larger than all indices in `t`.
  let m : ℕ := t.sup id + 1
  have hmK : toX (seq m) ∈ K := (hseq_spec m).1
  obtain ⟨j, hjt, hmj⟩ := mem_iUnion₂.1 (ht hmK)
  cases j with
  | zero =>
    exact hmj (mem_range_self m)
  | succ k =>
    have hkm : k < m := Nat.lt_of_le_of_lt (Nat.le_succ k)
      (Nat.lt_succ_of_le (Finset.le_sup (f := id) hjt))
    have hneq : seq m ≠ seq k := fun h ↦ by
      have := (hseq_spec m).2 k hkm
      rw [h, dist_self] at this
      linarith
    exact hmj ⟨mem_range_self m, hneq⟩

/-- Every compact subset of `HilbertCountableComplement` has nowhere dense norm closure in `ℓ²`. -/
theorem interior_closure_eq_empty_of_isCompact {K : Set HilbertCountableComplement}
    (hK : IsCompact K) : interior (closure (toX ⁻¹' K)) = ∅ := by
  by_contra hne
  obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.1 hne
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior z hz
  have hball_cl : Metric.ball z r ⊆ closure (toX ⁻¹' K) := hball.trans interior_subset
  let e : ℕ → Ell2 := fun n ↦ lp.single 2 n (1 : ℝ)
  have he_norm : ∀ n, ‖e n‖ = 1 := fun n ↦ by simp only [Nat.ofNat_pos, lp.norm_single, norm_one, e]
  have he_dist : ∀ m n, m ≠ n → 1 ≤ dist (e m) (e n) := by
    intro m n hmn
    rw [dist_eq_norm]
    have h1 : ‖(e m - e n) m‖ ≤ ‖e m - e n‖ := lp.norm_apply_le_norm (by norm_num) (e m - e n) m
    have hval : (e m - e n) m = 1 := by
      simp only [AddSubgroupClass.coe_sub, PreLp.sub_apply, lp.single_apply, Pi.single_eq_same,
          ne_eq, hmn, not_false_eq_true, Pi.single_eq_of_ne, sub_zero, e]
    simpa only [ge_iff_le, hval, norm_one] using h1
  -- For each `n`, pick `s n ∈ toX ⁻¹' K` within `r / 8` of `z + (r / 2) • e n`.
  have hex : ∀ n : ℕ, ∃ s ∈ toX ⁻¹' K, dist s (z + (r / 2) • e n) < r / 8 := by
    intro n
    have hy : z + (r / 2) • e n ∈ closure (toX ⁻¹' K) := by
      apply hball_cl
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul,
        Real.norm_of_nonneg (by positivity), he_norm n, mul_one]
      linarith
    rw [Metric.mem_closure_iff] at hy
    obtain ⟨s, hsK, hs⟩ := hy (r / 8) (by positivity)
    exact ⟨s, hsK, by rwa [dist_comm]⟩
  choose s hsK hsdist using hex
  have hs_sep : ∀ m n, m ≠ n → r / 4 ≤ dist (s m) (s n) := by
    intro m n hmn
    have h1 : r / 2 ≤ dist (z + (r / 2) • e m) (z + (r / 2) • e n) := by
      rw [dist_add_left, dist_eq_norm, ← smul_sub, norm_smul,
        Real.norm_of_nonneg (by positivity), ← dist_eq_norm]
      have := he_dist m n hmn
      nlinarith
    have h2 : dist (z + (r / 2) • e m) (z + (r / 2) • e n) ≤
        dist (z + (r / 2) • e m) (s m) + dist (s m) (s n) + dist (s n) (z + (r / 2) • e n) :=
      dist_triangle4 _ _ _ _
    have h3 : dist (z + (r / 2) • e m) (s m) < r / 8 := by rw [dist_comm]; exact hsdist m
    have h4 : dist (s n) (z + (r / 2) • e n) < r / 8 := hsdist n
    linarith
  have htb := totallyBounded_of_isCompact hK
  rw [Metric.totallyBounded_iff] at htb
  obtain ⟨t, htfin, htcov⟩ := htb (r / 8) (by positivity)
  have hmap : ∀ n : ℕ, ∃ y ∈ t, dist (s n) y < r / 8 := fun n ↦ by
    obtain ⟨y, hyt, hy⟩ := mem_iUnion₂.1 (htcov (hsK n))
    exact ⟨y, hyt, Metric.mem_ball.1 hy⟩
  choose g hg_mem hg_dist using hmap
  have hne_inj : ¬ Function.Injective g := fun hinj ↦
    infinite_univ (α := ℕ) ((htfin.preimage hinj.injOn).subset (fun n _ ↦ hg_mem n))
  rw [Function.Injective] at hne_inj
  push Not at hne_inj
  obtain ⟨m, n, hgeq, hmn⟩ := hne_inj
  have h1 := hs_sep m n hmn
  have h2 : dist (s m) (s n) ≤ dist (s m) (g m) + dist (g n) (s n) := by
    rw [hgeq]; exact dist_triangle _ _ _
  have h3 := hg_dist m
  have h4 : dist (g n) (s n) < r / 8 := by rw [dist_comm]; exact hg_dist n
  linarith

/-- The space is not `σ`-compact, by the Baire category theorem in `ℓ²`. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace HilbertCountableComplement := by
  intro h
  have hdense :
      Dense (⋂ n : ℕ, (closure (toX ⁻¹' compactCovering HilbertCountableComplement n))ᶜ) :=
    dense_iInter_of_isOpen
      (fun n ↦ isClosed_closure.isOpen_compl)
      (fun n ↦ by
        rw [dense_iff_closure_eq, closure_compl,
          interior_closure_eq_empty_of_isCompact (isCompact_compactCovering _ n), compl_empty])
  obtain ⟨z, hz⟩ := hdense.nonempty
  have hmem : toX z ∈ ⋃ n, compactCovering HilbertCountableComplement n := by
    rw [iUnion_compactCovering]; exact mem_univ _
  obtain ⟨n, hn⟩ := mem_iUnion.1 hmem
  exact (mem_iInter.1 hz n) (subset_closure hn)

/-- A set in `ℓ²` with countable complement is dense in `ℓ²`. -/
private theorem dense_of_countable_compl {S : Set Ell2} (hS : Sᶜ.Countable) : Dense S := by
  rw [Metric.dense_iff]
  intro z r hr
  let f : Ioo (0 : ℝ) r → Ell2 := fun t ↦ z + t.val • lp.single 2 0 (1 : ℝ)
  have hf_inj : Function.Injective f := by
    intro a b hab
    dsimp only [f] at hab
    have hab' := add_left_cancel hab
    have h0 := congrArg (fun x : Ell2 ↦ x 0) hab'
    exact Subtype.ext (by simpa [lp.single_apply] using h0)
  have : Uncountable (Ioo (0 : ℝ) r) :=
    Cardinal.aleph0_lt_mk_iff.1 (by
      rw [Cardinal.mk_Ioo_real hr]
      exact Cardinal.aleph0_lt_continuum)
  by_contra hdisj
  have hsub : range f ⊆ Sᶜ := by
    rintro _ ⟨t, rfl⟩ hmem
    apply hdisj
    refine ⟨f t, ?_, hmem⟩
    have hdist : dist (f t) z = t.val := by
      simp [f, dist_eq_norm, norm_smul, Real.norm_of_nonneg (le_of_lt t.property.1),
        lp.norm_single]
    rw [Metric.mem_ball, hdist]
    exact t.property.2
  have hcount : (univ : Set (Ioo (0 : ℝ) r)).Countable :=
    ((hS.mono hsub).preimage hf_inj).mono (fun t _ ↦ show f t ∈ range f from ⟨t, rfl⟩)
  exact not_countable_univ (α := Ioo (0 : ℝ) r) hcount

/-- The space is not weakly locally compact: any compact neighbourhood contains a nonempty open
set, whose norm closure is all of `ℓ²`. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace HilbertCountableComplement := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds (toX 0)
  obtain ⟨U, hUK, hUopen, h0U⟩ := mem_nhds_iff.1 hKnhds
  have hUc : (toX ⁻¹' U)ᶜ.Countable := (isOpen_iff.1 hUopen).2 ⟨0, h0U⟩
  have hdense : Dense (toX ⁻¹' K) :=
    (dense_of_countable_compl hUc).mono (preimage_mono hUK)
  have hempty := interior_closure_eq_empty_of_isCompact hKcomp
  rw [hdense.closure_eq, interior_univ] at hempty
  exact Set.univ_nonempty.ne_empty hempty

end HilbertCountableComplement

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.LevelledHullCodedCylinder
section _Consolidated_005

/-!
# The levelled finite-set hull of a space

For a topological space `H`, the *levelled finite-set hull* `LevelledHull H` has the points
`base h y` for `h : H` and a level `y ∈ (0, 1)`, together with the points `hull G t` for a finite
nonempty set `G ⊆ H` and a level `t ∈ (0, 1)`. A set `S` is open when

* every `base h y ∈ S` has an open `N ∋ h` and a bound `a > y` with `base h' y' ∈ S` for all
  `h' ∈ N` and `y' < a`; and
* every `hull G t ∈ S` gives `base h t ∈ S` for `h ∈ G` and `hull G' t' ∈ S` for every nonempty
  `G' ⊆ G` and `t' ≤ t`.

Any two points have a common point in their closures, so the hull is ultraconnected. If `H` is
core-compact, so is the hull; if a point `h₀` of `H` has no compact neighbourhood, then no point
`base h₀ y` of the hull has one. Applied to the coded cylinder space this gives an ultraconnected
core-compact `T₀` space that is not weakly locally compact and not hyperconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.SatSQ

universe u

/-- The levels of the hull: the open unit interval. -/
abbrev Level : Type := Set.Ioo (0 : ℝ) 1

/-- The points of the levelled finite-set hull of `H`. -/
inductive LevelledHull (H : Type u) : Type u where
  /-- The point `(h, y)` of `H × (0, 1)`. -/
  | base (h : H) (y : Level)
  /-- The point attached to a finite nonempty set `G` at the level `t`. -/
  | hull (G : Set H) (hf : G.Finite) (hn : G.Nonempty) (t : Level)

namespace LevelledHull

variable {H : Type u} [TopologicalSpace H]

/-- The open sets of the levelled finite-set hull. -/
def IsHullOpen (S : Set (LevelledHull H)) : Prop :=
  (∀ h y, base h y ∈ S → ∃ N : Set H, IsOpen N ∧ h ∈ N ∧ ∃ a : ℝ, (y : ℝ) < a ∧
      ∀ h' ∈ N, ∀ y' : Level, (y' : ℝ) < a → base h' y' ∈ S) ∧
  (∀ G hf hn t, hull G hf hn t ∈ S → (∀ h ∈ G, base h t ∈ S) ∧
      ∀ G' (hf' : G'.Finite) (hn' : G'.Nonempty) (t' : Level), G' ⊆ G → (t' : ℝ) ≤ t →
        hull G' hf' hn' t' ∈ S)

/-- The topology of the levelled finite-set hull. -/
instance : TopologicalSpace (LevelledHull H) where
  IsOpen := IsHullOpen
  isOpen_univ := ⟨fun _ y _ ↦ ⟨univ, isOpen_univ, trivial, 1, y.property.2, fun _ _ _ _ ↦ trivial⟩,
    fun _ _ _ _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter S T hS hT := by
    refine ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ ?_⟩
    · obtain ⟨N₁, hN₁, h₁, a₁, ha₁, hS'⟩ := hS.1 h y hy.1
      obtain ⟨N₂, hN₂, h₂, a₂, ha₂, hT'⟩ := hT.1 h y hy.2
      exact ⟨N₁ ∩ N₂, hN₁.inter hN₂, ⟨h₁, h₂⟩, min a₁ a₂, lt_min ha₁ ha₂,
        fun h' hh' y' hy' ↦ ⟨hS' h' hh'.1 y' (hy'.trans_le (min_le_left _ _)),
          hT' h' hh'.2 y' (hy'.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨hS₁, hS₂⟩ := hS.2 G hf hn t ht.1
      obtain ⟨hT₁, hT₂⟩ := hT.2 G hf hn t ht.2
      exact ⟨fun h hh ↦ ⟨hS₁ h hh, hT₁ h hh⟩, fun G' hf' hn' t' hG ht' ↦
        ⟨hS₂ G' hf' hn' t' hG ht', hT₂ G' hf' hn' t' hG ht'⟩⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ ?_⟩
    · obtain ⟨S, hS, hyS⟩ := hy
      obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (h𝒮 S hS).1 h y hyS
      exact ⟨N, hN, hhN, a, ha, fun h' hh' y' hy' ↦ ⟨S, hS, hsub h' hh' y' hy'⟩⟩
    · obtain ⟨S, hS, htS⟩ := ht
      obtain ⟨h₁, h₂⟩ := (h𝒮 S hS).2 G hf hn t htS
      exact ⟨fun h hh ↦ ⟨S, hS, h₁ h hh⟩, fun G' hf' hn' t' hG ht' ↦
        ⟨S, hS, h₂ G' hf' hn' t' hG ht'⟩⟩

/-- Openness in the hull unfolds to `IsHullOpen`. -/
theorem isOpen_iff {S : Set (LevelledHull H)} : IsOpen S ↔ IsHullOpen S := Iff.rfl

/-- The hull of a nonempty space is nonempty. -/
instance [Nonempty H] : Nonempty (LevelledHull H) :=
  ⟨base (Classical.arbitrary H) ⟨1 / 2, by norm_num, by norm_num⟩⟩

/-! ### Some open sets -/

/-- The rectangle of the base points `base h y` with `h ∈ M` and `y < s`. -/
def rect (M : Set H) (s : ℝ) : Set (LevelledHull H) :=
  {x | match x with
    | base h y => h ∈ M ∧ (y : ℝ) < s
    | hull _ _ _ _ => False}

/-- The hull points `hull G t'` with `G ⊆ F` and `t' ≤ t`. -/
def down (F : Set H) (t : Level) : Set (LevelledHull H) :=
  {x | match x with
    | base _ _ => False
    | hull G _ _ t' => G ⊆ F ∧ (t' : ℝ) ≤ t}

/-- The points lying over the set `N`: base points `base h y` with `h ∈ N` and hull points
`hull G t` with `G ⊆ N`. -/
def hat (N : Set H) : Set (LevelledHull H) :=
  {x | match x with
    | base h _ => h ∈ N
    | hull G _ _ _ => G ⊆ N}

section Mem

variable {M F N G : Set H} {s : ℝ} {h : H} {y t : Level} {hf : G.Finite} {hn : G.Nonempty}

omit [TopologicalSpace H] in
/-- Membership of a base point in a rectangle. -/
theorem mem_rect_base : base h y ∈ rect M s ↔ h ∈ M ∧ (y : ℝ) < s := Iff.rfl

omit [TopologicalSpace H] in
/-- Rectangles contain no hull point. -/
theorem notMem_rect_hull : hull G hf hn t ∉ rect M s := fun hx ↦ hx

omit [TopologicalSpace H] in
/-- The set `down F t` contains no base point. -/
theorem notMem_down_base : base h y ∉ down F t := fun hx ↦ hx

omit [TopologicalSpace H] in
/-- Membership of a hull point in `down F t`. -/
theorem mem_down_hull {t' : Level} : hull G hf hn t' ∈ down F t ↔ G ⊆ F ∧ (t' : ℝ) ≤ t :=
  Iff.rfl

omit [TopologicalSpace H] in
/-- Membership of a base point in `hat N`. -/
theorem mem_hat_base : base h y ∈ hat N ↔ h ∈ N := Iff.rfl

omit [TopologicalSpace H] in
/-- Membership of a hull point in `hat N`. -/
theorem mem_hat_hull : hull G hf hn t ∈ hat N ↔ G ⊆ N := Iff.rfl

end Mem

/-- A rectangle over an open set is open. -/
theorem isOpen_rect {M : Set H} (hM : IsOpen M) (s : ℝ) : IsOpen (rect M s) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ (notMem_rect_hull ht).elim⟩
  obtain ⟨hh, hy⟩ := mem_rect_base.1 hy
  exact ⟨M, hM, hh, s, hy, fun h' hh' y' hy' ↦ mem_rect_base.2 ⟨hh', hy'⟩⟩

/-- Adding the hull points below `(F, t)` to an open set which contains the base points of `F`
up to the level `t` keeps it open. -/
theorem isOpen_union_down {A : Set (LevelledHull H)} (hA : IsOpen A) {F : Set H} {t : Level}
    (hF : ∀ h ∈ F, ∀ y : Level, (y : ℝ) ≤ t → base h y ∈ A) : IsOpen (A ∪ down F t) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ?_, fun G hf hn t' hx ↦ ?_⟩
  · rcases hy with hy | hy
    · obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hA).1 h y hy
      exact ⟨N, hN, hhN, a, ha, fun h' hh' y' hy' ↦ Or.inl (hsub h' hh' y' hy')⟩
    · exact (notMem_down_base hy).elim
  · rcases hx with hx | hx
    · obtain ⟨h₁, h₂⟩ := (isOpen_iff.1 hA).2 G hf hn t' hx
      exact ⟨fun h hh ↦ Or.inl (h₁ h hh), fun G' hf' hn' t'' hG ht'' ↦
        Or.inl (h₂ G' hf' hn' t'' hG ht'')⟩
    · obtain ⟨hGF, ht⟩ := mem_down_hull.1 hx
      exact ⟨fun h hh ↦ Or.inl (hF h (hGF hh) t' ht), fun G' hf' hn' t'' hG ht'' ↦
        Or.inr (mem_down_hull.2 ⟨hG.trans hGF, ht''.trans ht⟩)⟩

/-- The points over an open set form an open set. -/
theorem isOpen_hat {N : Set H} (hN : IsOpen N) : IsOpen (hat N) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ⟨N, hN, mem_hat_base.1 hy, 1, y.property.2,
    fun h' hh' _ _ ↦ mem_hat_base.2 hh'⟩, fun G hf hn t ht ↦ ⟨fun h hh ↦ mem_hat_base.2
      (mem_hat_hull.1 ht hh), fun G' _ _ _ hG _ ↦ mem_hat_hull.2 (hG.trans (mem_hat_hull.1 ht))⟩⟩

omit [TopologicalSpace H] in
/-- `hat` is monotone. -/
theorem hat_mono {N N' : Set H} (h : N ⊆ N') : hat N ⊆ (hat N' : Set (LevelledHull H)) := by
  rintro (⟨x, y⟩ | ⟨G, hf, hn, t⟩) hx
  · exact mem_hat_base.2 (h (mem_hat_base.1 hx))
  · exact mem_hat_hull.2 ((mem_hat_hull.1 hx).trans h)

/-! ### Ultraconnectedness -/

/-- The finite set carried by a point: `{h}` for `base h y`, and `G` for `hull G t`. -/
def support : LevelledHull H → Set H
  | base h _ => {h}
  | hull G _ _ _ => G

/-- The level of a point. -/
def level : LevelledHull H → Level
  | base _ y => y
  | hull _ _ _ t => t

omit [TopologicalSpace H] in
/-- The support of a point is finite. -/
theorem support_finite (x : LevelledHull H) : (support x).Finite := by
  cases x with
  | base h y => exact finite_singleton h
  | hull G hf hn t => exact hf

omit [TopologicalSpace H] in
/-- The support of a point is nonempty. -/
theorem support_nonempty (x : LevelledHull H) : (support x).Nonempty := by
  cases x with
  | base h y => exact singleton_nonempty h
  | hull G hf hn t => exact hn

/-- An open set containing a base point contains the base points below it in the same fibre. -/
theorem base_mem_of_le {S : Set (LevelledHull H)} (hS : IsOpen S) {h : H} {y y' : Level}
    (hy : base h y ∈ S) (hle : (y' : ℝ) ≤ y) : base h y' ∈ S := by
  obtain ⟨N, -, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hS).1 h y hy
  exact hsub h hhN y' (hle.trans_lt ha)

/-- A hull point lies in the closure of every point whose support and level it dominates. -/
theorem hull_mem_closure (x : LevelledHull H) {K : Set H} (hf : K.Finite) (hn : K.Nonempty)
    {s : Level} (hK : support x ⊆ K) (hs : (level x : ℝ) ≤ s) :
    hull K hf hn s ∈ closure ({x} : Set (LevelledHull H)) := by
  rw [mem_closure_iff]
  intro o ho hr
  refine ⟨x, ?_, rfl⟩
  obtain ⟨h₁, h₂⟩ := (isOpen_iff.1 ho).2 K hf hn s hr
  cases x with
  | base h y =>
    exact base_mem_of_le ho (h₁ h (hK (mem_singleton h))) hs
  | hull G hfG hnG t => exact h₂ G hfG hnG t hK hs

/-- The hull is ultraconnected: the closures of two points share a hull point. -/
instance : UltraconnectedSpace (LevelledHull H) where
  closure_inter_closure_nonempty x y :=
    ⟨hull (support x ∪ support y) ((support_finite x).union (support_finite y))
      ((support_nonempty x).mono subset_union_left) (max (level x) (level y)),
      hull_mem_closure x _ _ subset_union_left (le_max_left (level x) (level y)),
      hull_mem_closure y _ _ subset_union_right (le_max_right (level x) (level y))⟩

/-! ### Core-compactness -/

section WayBelow

variable {X : Type*} [TopologicalSpace X]

/-- The union of two sets way below `U` is way below `U`. -/
theorem wayBelowOpen_union {A B U : Set X} (hA : WayBelowOpen A U) (hB : WayBelowOpen B U) :
    WayBelowOpen (A ∪ B) U := by
  refine ⟨union_subset hA.1 hB.1, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  obtain ⟨ℱ₁, h₁, hf₁, hA'⟩ := hA.2 𝒰 h𝒰 hcov
  obtain ⟨ℱ₂, h₂, hf₂, hB'⟩ := hB.2 𝒰 h𝒰 hcov
  exact ⟨ℱ₁ ∪ ℱ₂, union_subset h₁ h₂, hf₁.union hf₂,
    union_subset (hA'.trans (sUnion_mono subset_union_left))
      (hB'.trans (sUnion_mono subset_union_right))⟩

/-- A finite union of sets way below `U` is way below `U`. -/
theorem wayBelowOpen_biUnion_of_finite {ι : Type*} {s : Set ι} (hs : s.Finite) {V : ι → Set X}
    {U : Set X} (h : ∀ i ∈ s, WayBelowOpen (V i) U) : WayBelowOpen (⋃ i ∈ s, V i) U := by
  refine (wayBelowOpen_biUnion (s := hs.toFinset) (V := V) (U := fun _ ↦ U)
    fun i hi ↦ h i (hs.mem_toFinset.1 hi)).mono ?_ (iUnion₂_subset fun _ _ ↦ subset_rfl)
  intro x hx
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
  exact mem_iUnion₂.2 ⟨i, hs.mem_toFinset.2 hi, hx⟩

end WayBelow

/-- If `M ≪ N` in `H` and `N × (0, t)` lies in `U`, then the rectangle `M × (0, s)` is way below
`U` for `s < t`. -/
theorem wayBelowOpen_rect {U : Set (LevelledHull H)} {M N : Set H} (hMN : WayBelowOpen M N)
    {s t : ℝ} (hs0 : 0 < s) (hs1 : s < 1) (hst : s < t)
    (hN : ∀ h ∈ N, ∀ y : Level, (y : ℝ) < t → base h y ∈ U) : WayBelowOpen (rect M s) U := by
  refine ⟨?_, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  · rintro (⟨h, y⟩ | ⟨G, hf, hn, t'⟩) hx
    · exact hN h (hMN.1 (mem_rect_base.1 hx).1) y ((mem_rect_base.1 hx).2.trans hst)
    · exact (notMem_rect_hull hx).elim
  let s' : Level := ⟨s, hs0, hs1⟩
  let 𝒱 : Set (Set H) :=
    {P | IsOpen P ∧ ∃ W ∈ 𝒰, ∀ h ∈ P, ∀ y : Level, (y : ℝ) ≤ s → base h y ∈ W}
  have hcovN : N ⊆ ⋃₀ 𝒱 := by
    intro h hh
    obtain ⟨W, hW, hxW⟩ := hcov (hN h hh s' hst)
    obtain ⟨P, hP, hhP, a, ha, hsub⟩ := (isOpen_iff.1 (h𝒰 W hW)).1 h s' hxW
    exact ⟨P, ⟨hP, W, hW, fun h' hh' y hy ↦ hsub h' hh' y (hy.trans_lt ha)⟩, hhP⟩
  obtain ⟨ℱ, hℱ, hfin, hMcov⟩ := hMN.2 𝒱 (fun P hP ↦ hP.1) hcovN
  have hch : ∀ P ∈ ℱ, ∃ W ∈ 𝒰, ∀ h ∈ P, ∀ y : Level, (y : ℝ) ≤ s → base h y ∈ W :=
    fun P hP ↦ (hℱ hP).2
  choose! g hg hgW using hch
  refine ⟨g '' ℱ, ?_, hfin.image g, ?_⟩
  · rintro _ ⟨P, hP, rfl⟩
    exact hg P hP
  · rintro (⟨h, y⟩ | ⟨G, hf, hn, t'⟩) hx
    · obtain ⟨hhM, hy⟩ := mem_rect_base.1 hx
      obtain ⟨P, hP, hhP⟩ := hMcov hhM
      exact ⟨g P, ⟨P, hP, rfl⟩, hgW P hP h hhP y hy.le⟩
    · exact (notMem_rect_hull hx).elim

/-- A base point of an open set lies in an open rectangle way below it, reaching strictly above
the point's level. -/
theorem exists_rect [CoreCompactSpace H] {U : Set (LevelledHull H)} (hU : IsOpen U) {h : H}
    {t : Level} (hx : base h t ∈ U) :
    ∃ M : Set H, IsOpen M ∧ h ∈ M ∧ ∃ s : ℝ, (t : ℝ) < s ∧ WayBelowOpen (rect M s) U := by
  obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hU).1 h t hx
  have htb : (t : ℝ) < min a 1 := lt_min ha t.property.2
  obtain ⟨M, hM, hhM, hMN⟩ := CoreCompactSpace.exists_wayBelowOpen N hN h hhN
  refine ⟨M, hM, hhM, (t + min a 1) / 2, by linarith, wayBelowOpen_rect (t := min a 1) hMN ?_ ?_ ?_
    fun h' hh' y hy ↦ hsub h' hh' y (hy.trans_le (min_le_left _ _))⟩
  · linarith [t.property.1]
  · linarith [min_le_right a 1]
  · linarith

/-- The hull points below a hull point of an open set `U` form a set way below `U`. -/
theorem wayBelowOpen_down {U : Set (LevelledHull H)} (hU : IsOpen U) {F : Set H}
    {hf : F.Finite} {hn : F.Nonempty} {t : Level} (hx : hull F hf hn t ∈ U) :
    WayBelowOpen (down F t) U := by
  let 𝒢 : Set (Set H) := {G | G ⊆ F ∧ G.Nonempty}
  have h𝒢 : 𝒢.Finite := hf.finite_subsets.subset fun _ hG ↦ hG.1
  let A : Set H → Set (LevelledHull H) := fun G ↦
    {x | ∀ S, IsOpen S → (∀ (hf' : G.Finite) (hn' : G.Nonempty), hull G hf' hn' t ∈ S) → x ∈ S}
  have hmem : ∀ G ∈ 𝒢, ∀ (hf' : G.Finite) (hn' : G.Nonempty), hull G hf' hn' t ∈ U :=
    fun G hG hf' hn' ↦ ((isOpen_iff.1 hU).2 F hf hn t hx).2 G hf' hn' t hG.1 le_rfl
  have hA : ∀ G ∈ 𝒢, WayBelowOpen (A G) U := by
    intro G hG
    refine ⟨fun x hx ↦ hx U hU (hmem G hG), fun 𝒰 h𝒰 hcov ↦ ?_⟩
    obtain ⟨W, hW, hxW⟩ := hcov (hmem G hG (hf.subset hG.1) hG.2)
    exact ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W,
      fun x hx ↦ ⟨W, mem_singleton W, hx W (h𝒰 W hW) fun _ _ ↦ hxW⟩⟩
  refine (wayBelowOpen_biUnion_of_finite h𝒢 hA).mono ?_ subset_rfl
  rintro (⟨h, y⟩ | ⟨G, hfG, hnG, t'⟩) hx'
  · exact (notMem_down_base hx').elim
  · obtain ⟨hGF, ht'⟩ := mem_down_hull.1 hx'
    refine mem_iUnion₂.2 ⟨G, ⟨hGF, hnG⟩, fun S hS hGS ↦ ?_⟩
    exact ((isOpen_iff.1 hS).2 G hfG hnG t (hGS hfG hnG)).2 G hfG hnG t' subset_rfl ht'

/-- The hull of a core-compact space is core-compact. -/
instance [CoreCompactSpace H] : CoreCompactSpace (LevelledHull H) where
  exists_wayBelowOpen U hU x hx := by
    cases x with
    | base h y =>
      obtain ⟨M, hM, hhM, s, hs, hW⟩ := exists_rect hU hx
      exact ⟨rect M s, isOpen_rect hM s, mem_rect_base.2 ⟨hhM, hs⟩, hW⟩
    | hull F hf hn t =>
      have hF : ∀ h ∈ F, base h t ∈ U := ((isOpen_iff.1 hU).2 F hf hn t hx).1
      choose! M hM hhM s hs hW using fun h (hh : h ∈ F) ↦ exists_rect hU (hF h hh)
      refine ⟨(⋃ h ∈ F, rect (M h) (s h)) ∪ down F t, ?_,
        Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩), ?_⟩
      · refine isOpen_union_down (isOpen_biUnion fun h hh ↦ isOpen_rect (hM h hh) _)
          fun h hh y hy ↦ mem_iUnion₂.2 ⟨h, hh, mem_rect_base.2 ⟨hhM h hh, hy.trans_lt (hs h hh)⟩⟩
      · exact wayBelowOpen_union (wayBelowOpen_biUnion_of_finite hf fun h hh ↦ hW h hh)
          (wayBelowOpen_down hU hx)

/-! ### No compact neighbourhood over a point without one -/

/-- If `h₀` has no compact neighbourhood in `H`, then no base point over `h₀` has a compact
neighbourhood in the hull. -/
theorem not_isCompact_of_mem_nhds {h₀ : H} (hH : ∀ K : Set H, K ∈ 𝓝 h₀ → ¬ IsCompact K)
    {y₀ : Level} {K : Set (LevelledHull H)} (hKn : K ∈ 𝓝 (base h₀ y₀)) : ¬ IsCompact K := by
  intro hK
  obtain ⟨U, hUK, hU, hxU⟩ := mem_nhds_iff.1 hKn
  obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hU).1 h₀ y₀ hxU
  let C : Set H :=
    {h | ∃ y, base h y ∈ K} ∪ {h | ∃ G hf hn t, h ∈ G ∧ hull G hf hn t ∈ K}
  refine hH C (mem_of_superset (hN.mem_nhds hhN)
    fun h' hh' ↦ Or.inl ⟨y₀, hUK (hsub h' hh' y₀ ha)⟩) ?_
  rw [isCompact_iff_finite_subcover]
  intro ι c hc hcov
  have hcovK : K ⊆ ⋃ T : Finset ι, hat (⋃ i ∈ T, c i) := by
    rintro (⟨h', y⟩ | ⟨G, hf, hn, t⟩) hx
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (Or.inl ⟨y, hx⟩))
      exact mem_iUnion.2 ⟨{i}, mem_hat_base.2 (by simpa using hi)⟩
    · have hGc : G ⊆ ⋃ i, c i := fun g hg ↦ hcov (Or.inr ⟨G, hf, hn, t, hg, hx⟩)
      obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover c hc hGc
      exact mem_iUnion.2 ⟨T, mem_hat_hull.2 hT⟩
  have hdir : Directed (· ⊆ ·) fun T : Finset ι ↦ (hat (⋃ i ∈ T, c i) : Set (LevelledHull H)) := by
    classical
    intro T₁ T₂
    refine ⟨T₁ ∪ T₂, hat_mono ?_, hat_mono ?_⟩
    · exact iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (Finset.mem_union_left _ hi)
    · exact iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (Finset.mem_union_right _ hi)
  obtain ⟨T, hT⟩ := hK.elim_directed_cover (fun T : Finset ι ↦ hat (⋃ i ∈ T, c i))
    (fun T ↦ isOpen_hat (isOpen_biUnion fun i _ ↦ hc i)) hcovK hdir
  refine ⟨T, ?_⟩
  rintro h' (⟨y, hy⟩ | ⟨G, hf, hn, t, hhG, hG⟩)
  · exact mem_hat_base.1 (hT hy)
  · exact mem_hat_hull.1 (hT hG) hhG

/-- If some point of `H` has no compact neighbourhood, the hull is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace {h₀ : H} (hH : ∀ K : Set H, K ∈ 𝓝 h₀ → ¬ IsCompact K) :
    ¬ WeaklyLocallyCompactSpace (LevelledHull H) := by
  intro hw
  obtain ⟨K, hK, hKn⟩ :=
    hw.exists_compact_mem_nhds (base h₀ ⟨1 / 2, by norm_num, by norm_num⟩)
  exact not_isCompact_of_mem_nhds hH hKn hK

/-! ### Separation and irreducibility -/

/-- The hull of a `T₀` space is `T₀`. -/
instance [T0Space H] : T0Space (LevelledHull H) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have key : ∀ S, IsOpen S → (x ∈ S ↔ y ∈ S) := fun S hS ↦ hxy.mem_open_iff hS
  have hB := key _ (isOpen_rect (H := H) isOpen_univ 1)
  have hD : ∀ (G : Set H) (t : Level), IsOpen (rect univ 1 ∪ down G t) := fun G t ↦
    isOpen_union_down (isOpen_rect isOpen_univ 1) fun _ _ y _ ↦
      mem_rect_base.2 ⟨trivial, y.property.2⟩
  cases x with
  | base h y₁ =>
    cases y with
    | base h' y₂ =>
      have hlt : ∀ {a b : Level}, Inseparable (base h a) (base h' b) → ¬ (a : ℝ) < b := by
        intro a b hab hlt
        have := (hab.mem_open_iff (isOpen_rect (H := H) isOpen_univ b)).1
          (mem_rect_base.2 ⟨trivial, hlt⟩)
        exact (mem_rect_base.1 this).2.false
      have hlt' : ∀ {a b : Level}, Inseparable (base h a) (base h' b) → ¬ (b : ℝ) < a := by
        intro a b hab hlt
        have := (hab.mem_open_iff (isOpen_rect (H := H) isOpen_univ a)).2
          (mem_rect_base.2 ⟨trivial, hlt⟩)
        exact (mem_rect_base.1 this).2.false
      have hy : y₁ = y₂ := Subtype.ext (le_antisymm (not_lt.1 (hlt' hxy)) (not_lt.1 (hlt hxy)))
      have hh : h = h' := by
        refine Inseparable.eq (inseparable_iff_forall_isOpen.2 fun N hN ↦ ?_)
        have := key _ (isOpen_rect hN 1)
        exact ⟨fun hh ↦ (mem_rect_base.1 (this.1 (mem_rect_base.2 ⟨hh, y₁.property.2⟩))).1,
          fun hh ↦ (mem_rect_base.1 (this.2 (mem_rect_base.2 ⟨hh, y₂.property.2⟩))).1⟩
      rw [hh, hy]
    | hull G hf hn t =>
      exact (notMem_rect_hull (hB.1 (mem_rect_base.2 ⟨trivial, y₁.property.2⟩))).elim
  | hull G hf hn t =>
    cases y with
    | base h' y₂ =>
      exact (notMem_rect_hull (hB.2 (mem_rect_base.2 ⟨trivial, y₂.property.2⟩))).elim
    | hull G' hf' hn' t' =>
      have h₁ := (key _ (hD G t)).1
        (Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩))
      have h₂ := (key _ (hD G' t')).2
        (Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩))
      rcases h₁ with h₁ | h₁
      · exact (notMem_rect_hull h₁).elim
      rcases h₂ with h₂ | h₂
      · exact (notMem_rect_hull h₂).elim
      obtain ⟨hG₁, ht₁⟩ := mem_down_hull.1 h₁
      obtain ⟨hG₂, ht₂⟩ := mem_down_hull.1 h₂
      obtain rfl : G = G' := subset_antisymm hG₂ hG₁
      obtain rfl : t = t' := Subtype.ext (le_antisymm ht₂ ht₁)
      rfl

/-- Disjoint nonempty open sets of `H` give disjoint nonempty open sets of the hull. -/
theorem not_preirreducibleSpace (hH : ¬ PreirreducibleSpace H) :
    ¬ PreirreducibleSpace (LevelledHull H) := by
  intro hX
  apply hH
  let y₀ : Level := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨fun N₁ N₂ hN₁ hN₂ hne₁ hne₂ ↦ ?_⟩
  obtain ⟨h₁, -, hh₁⟩ := hne₁
  obtain ⟨h₂, -, hh₂⟩ := hne₂
  obtain ⟨x, -, hx₁, hx₂⟩ := hX.isPreirreducible_univ (rect N₁ 1) (rect N₂ 1)
    (isOpen_rect hN₁ 1) (isOpen_rect hN₂ 1)
    ⟨base h₁ y₀, trivial, mem_rect_base.2 ⟨hh₁, y₀.property.2⟩⟩
    ⟨base h₂ y₀, trivial, mem_rect_base.2 ⟨hh₂, y₀.property.2⟩⟩
  cases x with
  | base h y => exact ⟨h, trivial, (mem_rect_base.1 hx₁).1, (mem_rect_base.1 hx₂).1⟩
  | hull G hf hn t => exact (notMem_rect_hull hx₁).elim

end LevelledHull

/-! ### The hull of the coded cylinder space -/

/-- The levelled finite-set hull of the coded cylinder space. -/
abbrev LevelledHullCodedCylinder : Type := LevelledHull CodedCylinderSpace.Point

namespace LevelledHullCodedCylinder

/-- The hull of the coded cylinder space is not weakly locally compact: no point over the empty
word has a compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace LevelledHullCodedCylinder :=
  LevelledHull.not_weaklyLocallyCompactSpace fun _ hK ↦ CodedCylinderSpace.not_compact_nhds hK

/-- The hull of the coded cylinder space is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace LevelledHullCodedCylinder :=
  LevelledHull.not_preirreducibleSpace CodedCylinderSpace.not_preirreducibleSpace

example : UltraconnectedSpace LevelledHullCodedCylinder := inferInstance
example : CoreCompactSpace LevelledHullCodedCylinder := inferInstance
example : T0Space LevelledHullCodedCylinder := inferInstance
example : Nonempty LevelledHullCodedCylinder := inferInstance

end LevelledHullCodedCylinder

end TopologyByExample.SatSQ

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.MarkedKernel
section _Consolidated_006

/-!
# Point-countable neighbourhood assignments and the D-property

Close singletons under the countably many indices of neighbourhoods
containing a given point. Well-order the resulting countable pieces
and use the greedy closed discrete kernel argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace PointCountableAssignment

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem hull (V : X → Set X) (hc : ∀ x, {y | x ∈ V y}.Countable) (x : X) :
    ∃ C : Set X, C.Countable ∧ x ∈ C ∧ ∀ a ∈ C, ∀ b, a ∈ V b → b ∈ C := by
  let S : ℕ → Set X := Nat.rec {x} (fun _ T ↦ ⋃ a ∈ T, {b | a ∈ V b})
  have hs (n) : (S n).Countable := by
    induction n with
    | zero => exact countable_singleton x
    | succ k ih => exact ih.biUnion fun a _ ↦ hc a
  refine ⟨⋃ n, S n, countable_iUnion hs, mem_iUnion.mpr ⟨0, rfl⟩, fun a ha b hab ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp ha
  exact mem_iUnion.mpr ⟨k + 1, mem_iUnion₂.mpr ⟨a, hk, hab⟩⟩

private theorem ordering [T1Space X] (V : X → Set X) (hv : ∀ x, x ∈ V x ∧ IsOpen (V x))
    (hc : ∀ x, {y | x ∈ V y}.Countable) :
    ∃ r : X → X → Prop, WellFounded r ∧
      ∀ x, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ ∀ y ∈ U, y ≠ x → r x y := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : X → X → Prop) := IsWellOrder.wf (r := WellOrderingRel)
  choose C hC hmem hcl using hull V hc
  choose f hf using fun x ↦ countable_iff_exists_injOn.mp (hC x)
  let A (x : X) := {a | x ∈ C a}
  have hA (x : X) : (A x).Nonempty := ⟨x, hmem x⟩
  let b (x : X) := wf.min (A x) (hA x)
  have hb (x) : x ∈ C (b x) := wf.min_mem (A x) (hA x)
  let key (x) := (b x, f (b x) x)
  let r := InvImage (Prod.Lex ((· < ·) : X → X → Prop) (· < ·)) key
  have hwr : WellFounded r := InvImage.wf key (wf.prod_lex wellFounded_lt)
  refine ⟨r, hwr, fun x ↦ ?_⟩
  let B := {y | y ∈ C (b x) ∧ f (b x) y < f (b x) x}
  have hfin : B.Finite := by
    refine Set.Finite.of_finite_image (f := f (b x)) ?_ ((hf (b x)).mono fun _ h ↦ h.1)
    exact (finite_Iio _).subset (image_subset_iff.mpr fun _ h ↦ h.2)
  refine ⟨V x \ B, ⟨(hv x).1, fun h ↦ lt_irrefl _ h.2⟩,
    (hv x).2.sdiff hfin.isClosed, fun y hy hne ↦ ?_⟩
  have hle : b x ≤ b y := le_of_not_gt (wf.not_lt_min (A x)
    (show b y ∈ A x from hcl _ y (hb y) x hy.1))
  change Prod.Lex _ _ (b x, f (b x) x) (b y, f (b y) y)
  rcases hle.eq_or_lt with he | hl
  · have hy' : y ∈ C (b x) := he.symm ▸ hb y
    rw [← he]
    apply Prod.Lex.right
    exact lt_of_le_of_ne (le_of_not_gt fun h ↦ hy.2 ⟨hy', h⟩)
      fun hh ↦ hne (hf _ hy' (hb x) hh.symm)
  exact Prod.Lex.left _ _ hl

/-- A T₁ space with a point-countable neighbourhood assignment is a D-space. -/
theorem vanDouwen [T1Space X] (V : X → Set X) (hv : ∀ x, x ∈ V x ∧ IsOpen (V x))
    (hc : ∀ x, {y | x ∈ V y}.Countable) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨r, wf, ho⟩ := ordering V hv hc
  choose U hu hou hr using ho
  let W (x) := N x ∩ U x
  let D : Set X := {x | wf.fix (C := fun _ ↦ Prop)
    (fun y previous ↦ ∀ z, ∀ h : r z y, previous z h → y ∉ W z) x}
  have hd (x) : x ∈ D ↔ ∀ z, r z x → z ∈ D → x ∉ W z := by
    simp only [D, mem_ofPred_eq]
    rw [WellFounded.fix_eq]
  have cover (x) : ∃ z ∈ D, x ∈ W z := by
    by_cases hx : x ∈ D
    · exact ⟨x, hx, (hn x).1, hu x⟩
    rw [hd] at hx
    push Not at hx
    obtain ⟨z, _, hz, h⟩ := hx
    exact ⟨z, hz, h⟩
  have cd : IsClosed D ∧ IsDiscrete D := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    obtain ⟨z, hz, h⟩ := cover x
    have ho' : IsOpen (W z) := (hn z).2.inter (hou z)
    have aux (y) (hy : y ∈ W z) (hdy : y ∈ D) : y = z := by
      by_contra hne
      exact (hd y).mp hdy z (hr z y hy.2 hne) hz hy
    by_cases he : x = z
    · obtain ⟨y, ⟨hy, hdy⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho'.mem_nhds h)
      exact hne ((aux y hy hdy).trans he.symm)
    obtain ⟨y, ⟨⟨hy, hne⟩, hdy⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((ho'.sdiff (isClosed_singleton (x := z))).mem_nhds ⟨h, he⟩)
    exact hne (aux y hy hdy)
  refine ⟨D, cd.1, cd.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨z, hz, h⟩ := cover x
  exact mem_iUnion₂.mpr ⟨z, hz, h.1⟩

end PointCountableAssignment

namespace MarkedBalogh

/-- The neighbourhoods given by the marks form a point-countable assignment. -/
theorem vanDouwen : VanDouwenDSpace Space := by
  apply PointCountableAssignment.vanDouwen (fun x ↦ patch x.index (1 + x.height))
  · exact fun x ↦ ⟨by simp [patch, system.own], op _ _⟩
  intro x
  apply ((system.support x.index).biUnion fun a _ ↦
    countable_range (fun n : ℕ ↦ (⟨a, n⟩ : Space))).mono
  rintro ⟨a, n⟩ h
  exact mem_iUnion₂.mpr ⟨a, h.1.ne', n, rfl⟩

end MarkedBalogh

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.OpenSpectrum
section _Consolidated_007

/-!
# Spectral spaces of prime filters of opens

The prime filters on the lattice of opens, with basic opens given by
membership, form a spectral space. For compact Hausdorff spaces the
neighbourhood map has a continuous left inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- Prime filters on the lattice of open subsets. -/
@[ext]
structure OpenSpectrum (X : Type*) [TopologicalSpace X] where
  /-- Membership of an open set. -/
  has : Opens X → Prop
  /-- The whole space belongs. -/
  top : has ⊤
  /-- The empty set does not. -/
  bot : ¬has ⊥
  /-- Finite intersections belong exactly when both opens do. -/
  inter : ∀ U V, has (U ⊓ V) ↔ has U ∧ has V
  /-- A union of two opens belongs exactly when one of them does. -/
  union : ∀ U V, has (U ⊔ V) ↔ has U ∨ has V

namespace OpenSpectrum

variable {X : Type*} [TopologicalSpace X]

/-- Basic open given by membership of U. -/
def basic (U : Opens X) : Set (OpenSpectrum X) := {p | p.has U}

private theorem basic_top : basic (⊤ : Opens X) = univ := eq_univ_of_forall fun p ↦ p.top

private theorem basic_bot : basic (⊥ : Opens X) = ∅ :=
  eq_empty_iff_forall_notMem.mpr fun p ↦ p.bot

private theorem basic_inter (U V : Opens X) : basic (U ⊓ V) = basic U ∩ basic V :=
  Set.ext fun p ↦ p.inter U V

private theorem basic_union (U V : Opens X) : basic (U ⊔ V) = basic U ∪ basic V :=
  Set.ext fun p ↦ p.union U V

instance : TopologicalSpace (OpenSpectrum X) := generateFrom (range basic)

private theorem basis : IsTopologicalBasis (range (basic (X := X))) := by
  apply isTopologicalBasis_of_subbasis_of_finiteInter rfl
  refine ⟨⟨_, basic_top⟩, ?_⟩
  rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩
  exact ⟨_, basic_inter U V⟩

private theorem open_basic (U : Opens X) : IsOpen (basic U) :=
  basis.isOpen (mem_range_self _)

private theorem smaller {p : OpenSpectrum X} {O : Set (OpenSpectrum X)} (h : O ∈ 𝓝 p) :
    ∃ U : Opens X, p.has U ∧ basic U ⊆ O := by
  obtain ⟨_, ⟨U, rfl⟩, hp, hs⟩ := basis.mem_nhds_iff.mp h
  exact ⟨U, hp, hs⟩

instance : T0Space (OpenSpectrum X) := by
  rw [t0Space_iff_inseparable]
  intro p q h
  exact OpenSpectrum.ext (funext fun U ↦ propext (h.mem_open_iff (open_basic U)))

private def ultralimit (L : Ultrafilter (OpenSpectrum X)) : OpenSpectrum X where
  has U := basic U ∈ L
  top := by rw [basic_top]; exact Filter.univ_mem
  bot := by rw [basic_bot]; exact Filter.empty_notMem (L : Filter (OpenSpectrum X))
  inter U V := by rw [basic_inter]; exact Filter.inter_mem_iff
  union U V := by rw [basic_union]; exact Ultrafilter.union_mem_iff

private theorem compact_basic (U : Opens X) : IsCompact (basic U) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun L hL ↦ ⟨ultralimit L, hL, ?_⟩
  intro O ho
  obtain ⟨V, hv, hs⟩ := smaller ho
  exact mem_of_superset hv hs

private def generic {C : Set (OpenSpectrum X)} (hc : IsIrreducible C) : OpenSpectrum X where
  has U := (C ∩ basic U).Nonempty
  top := by rw [basic_top, inter_univ]; exact hc.1
  bot := by simp only [basic_bot, empty_subset, inf_of_le_right, Set.not_nonempty_empty,
      not_false_eq_true]
  inter U V := by
    rw [basic_inter]
    refine ⟨?_, fun h ↦ hc.2 _ _ (open_basic U) (open_basic V) h.1 h.2⟩
    rintro ⟨x, hx, hu, hv⟩
    exact ⟨⟨x, hx, hu⟩, ⟨x, hx, hv⟩⟩
  union U V := by rw [basic_union, inter_union_distrib_left, union_nonempty]

instance : QuasiSober (OpenSpectrum X) := by
  constructor
  intro C hc hC
  let p := generic hc
  have hm : p ∈ C := by
    by_contra hn
    obtain ⟨U, hu, hs⟩ := smaller (hC.isOpen_compl.mem_nhds hn)
    obtain ⟨q, hq, h⟩ := hu
    exact hs h hq
  refine ⟨p, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hm) hC) ?_⟩
  intro q hq
  apply mem_closure_iff.mpr
  intro O ho h
  obtain ⟨U, hu, hs⟩ := smaller (ho.mem_nhds h)
  exact ⟨p, hs ⟨q, hq, hu⟩, rfl⟩

/-- The basic opens are compact, and irreducible closed sets have generic points. -/
instance spectral : SpectralSpace (OpenSpectrum X) where
  isCompact_univ := (basic_top (X := X)) ▸ compact_basic (⊤ : Opens X)
  __ := QuasiSeparatedSpace.of_isTopologicalBasis basis fun i j ↦
    (basic_inter i j) ▸ compact_basic (i ⊓ j)
  __ := PrespectralSpace.of_isTopologicalBasis' basis compact_basic

/-- The prime filter of open neighbourhoods of a point. -/
def atPoint (x : X) : OpenSpectrum X where
  has U := x ∈ U
  top := trivial
  bot := id
  inter _ _ := Iff.rfl
  union _ _ := Iff.rfl

private theorem cont_point : Continuous (atPoint (X := X)) := by
  refine continuous_def.mpr fun O ho ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hs⟩ := smaller (ho.mem_nhds (show atPoint x ∈ O from hx))
  exact mem_of_superset (U.isOpen.mem_nhds hu) fun y hy ↦ hs hy

private theorem has_centre [CompactSpace X] (p : OpenSpectrum X) :
    ∃ x : X, ∀ U : Opens X, x ∈ U → p.has U := by
  classical
  by_contra! hn
  choose U hu h using hn
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (U x : Set X))
    (fun x ↦ (U x).isOpen) (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  have ht : I.sup U = ⊤ := by
    apply top_unique
    intro x _
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hi (mem_univ x))
    exact (show U y ≤ I.sup U from Finset.le_sup hy) hxy
  have he (J : Finset X) : ¬p.has (J.sup U) := by
    induction J using Finset.induction_on with
    | empty => simpa only [Finset.sup_empty] using p.bot
    | @insert x s hx ih =>
      rw [Finset.sup_insert, p.union]
      exact not_or.mpr ⟨h x, ih⟩
  exact he I (ht.symm ▸ p.top)

/-- Every compact Hausdorff space is a retract of the spectrum of its open sets. -/
theorem retraction [CompactSpace X] [T2Space X] :
    ∃ i : C(X, OpenSpectrum X), ∃ r : C(OpenSpectrum X, X), LeftInverse r i := by
  choose r hr using fun p : OpenSpectrum X ↦ has_centre p
  have hcl (p : OpenSpectrum X) (U : Opens X) (hu : p.has U) : r p ∈ closure (U : Set X) := by
    apply mem_closure_iff.mpr
    intro V hv hx
    let W : Opens X := ⟨V, hv⟩
    by_contra hn
    have he : W ⊓ U = ⊥ := by
      ext x
      exact ⟨fun h ↦ (hn ⟨x, h⟩).elim, fun h ↦ h.elim⟩
    exact p.bot (he ▸ (p.inter W U).mpr ⟨hr p W hx, hu⟩)
  have hc : Continuous r := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    obtain ⟨W, hw, hrp, hs⟩ := normal_exists_closure_subset isClosed_singleton hv
      (singleton_subset_iff.mpr (show r p ∈ V from hp))
    exact mem_of_superset ((open_basic ⟨W, hw⟩).mem_nhds (hr p _ (hrp rfl)))
      fun q hq ↦ hs (hcl q _ hq)
  refine ⟨⟨atPoint, cont_point⟩, ⟨r, hc⟩, fun x ↦ ?_⟩
  by_contra hn
  exact (hr (atPoint x) ⟨{x}ᶜ, isOpen_compl_singleton⟩ hn) rfl

end OpenSpectrum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restricting a shrinking of a pulled-back cover preserves its multiplicity bound. -/
theorem CoveringDimLe.of_retract {n : ℕ} (h : CoveringDimLe Y n) (i : C(X, Y))
    (r : C(Y, X)) (hi : LeftInverse r i) : CoveringDimLe X n := by
  intro m U hu hc
  obtain ⟨V, hv, hs, hv', hh⟩ := h m (fun j ↦ r ⁻¹' U j)
    (fun j ↦ (hu j).preimage r.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun j ↦ i ⁻¹' V j, fun j ↦ (hv j).preimage i.continuous, fun j x hx ↦ ?_,
    by rw [← preimage_iUnion, hv', preimage_univ], fun x ↦ hh (i x)⟩
  exact hi x ▸ (show r (i x) ∈ U j from hs j hx)

/-- Strong zero-dimensionality descends along a retraction. -/
theorem StronglyZeroDimensionalSpace.of_retract (h : StronglyZeroDimensionalSpace Y)
    (i : C(X, Y)) (r : C(Y, X)) (hi : LeftInverse r i) : StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  have pull (S : Set X) (hs : ZeroSets.IsZeroSet S) : ZeroSets.IsZeroSet (r ⁻¹' S) := by
    obtain ⟨f, hf, rfl⟩ := hs
    exact ⟨f ∘ r, hf.comp r.continuous, rfl⟩
  obtain ⟨U, hu, hA, hB⟩ := h.out _ _ (pull A ha) (pull B hb) (hd.preimage r)
  exact ⟨_, hu.preimage i.continuous, fun x hx ↦ hA (show r (i x) ∈ A from (hi x).symm ▸ hx),
    fun x hx ↦ hB (show r (i x) ∈ B from (hi x).symm ▸ hx)⟩

namespace OpenSpectrum

variable [CompactSpace X] [T2Space X]

/-- Finite covering dimension of the spectrum passes to its compact Hausdorff retract. -/
theorem finiteDimensional [h : FiniteDimensionalSpace (OpenSpectrum X)] :
    FiniteDimensionalSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, hn.of_retract i r hi⟩

/-- Clopen separators of zero sets in the spectrum restrict to its compact Hausdorff retract. -/
theorem stronglyZero [h : StronglyZeroDimensionalSpace (OpenSpectrum X)] :
    StronglyZeroDimensionalSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact h.of_retract i r hi

/-- Abelian fundamental groups of the spectrum imply the same for a compact Hausdorff input. -/
theorem abelian [AbelianFundamentalGroupSpace (OpenSpectrum X)] :
    AbelianFundamentalGroupSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact abelianFundamentalGroupSpace_of_retract i r hi

/-- Semilocal simple connectivity of the spectrum restricts to the compact Hausdorff input. -/
theorem semi (h : LocalHomotopy.SemiSimple (OpenSpectrum X)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact h.of_retract i r hi

end OpenSpectrum

namespace FigureEightSpectrum

/-- Prime filters of opens of the countable power of the figure-eight. -/
abbrev Space := OpenSpectrum (ℕ → FigureEight)

local instance : CompactSpace FigureEight := FigureEight.compactSpace

/-- The figure-eight is also a retract by taking constant sequences. -/
theorem figure_eight_retract :
    ∃ i : C(FigureEight, Space), ∃ r : C(Space, FigureEight), LeftInverse r i := by
  obtain ⟨i, r, hi⟩ := OpenSpectrum.retraction (X := ℕ → FigureEight)
  exact ⟨i.comp ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩,
    ⟨fun p ↦ r p 0, (continuous_apply 0).comp r.continuous⟩, fun x ↦
      congrFun (hi (fun _ ↦ x)) 0⟩

instance : Nontrivial Space := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  obtain ⟨_, _, hi⟩ := figure_eight_retract
  exact hi.injective.nontrivial

/-- The constant sequences give distinct points of the power. -/
theorem nontrivial_power : Nontrivial (ℕ → FigureEight) := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  infer_instance

end FigureEightSpectrum

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.WalledTwoEndedQuadrant
section _Consolidated_008

/-!
# Walled two-ended quadrant

The first quadrant `[0, ∞)²` with its Euclidean topology, adjoined with two ends `c` and `r` whose
basic neighbourhoods avoid thick vertical walls `⋃_m [m, m + 1/2] × [0, ∞)` and thick horizontal
walls `⋃_n [0, ∞) × [n, n + 1/2]`, respectively.

This space is semiregular and has closed retracts (hence is T₁ and semi-Hausdorff), while failing
unique sequential limits (hence failing KC, k₁-Hausdorff, k₂-Hausdorff, and KC square) and failing
path connectedness.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The walled two-ended quadrant: the Euclidean quadrant `ℝ≥0 × ℝ≥0` with two ends `colEnd` and
`rowEnd` whose neighbourhoods avoid the vertical and horizontal walls respectively. -/
inductive WalledQuadrant : Type
  /-- A point in the Euclidean quadrant `[0, ∞)²`. -/
  | pt : ℝ≥0 × ℝ≥0 → WalledQuadrant
  /-- The horizontal end avoiding vertical walls. -/
  | colEnd : WalledQuadrant
  /-- The vertical end avoiding horizontal walls. -/
  | rowEnd : WalledQuadrant

namespace WalledQuadrant

instance : Nonempty WalledQuadrant := ⟨pt (0, 0)⟩

/-- Membership in the `m`-th open strip `(m + 1/2, m + 1)`. -/
def inStrip (m : ℕ) (x : ℝ≥0) : Prop :=
  (m : ℝ) + 1 / 2 < (x : ℝ) ∧ (x : ℝ) < (m : ℝ) + 1

private theorem inStrip_inj {m k : ℕ} {x : ℝ≥0} (hm : inStrip m x) (hk : inStrip k x) :
    m = k := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hle : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hlt
    linarith [hm.2, hk.1]
  · have hle : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
    linarith [hk.2, hm.1]

/-- A set is open if its trace on the quadrant is Euclidean-open and it contains tails of open
vertical (resp. horizontal) strips whenever it contains `colEnd` (resp. `rowEnd`). -/
instance : TopologicalSpace WalledQuadrant where
  IsOpen U :=
    IsOpen (pt ⁻¹' U) ∧
      (colEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ m ≥ N, inStrip m p.1) → pt p ∈ U) ∧
      (rowEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ n ≥ N, inStrip n p.2) → pt p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hcU, hcV⟩ ↦ ?_, fun ⟨hrU, hrV⟩ ↦ ?_⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.1 hcU
      obtain ⟨N₂, hN₂⟩ := hV.2.1 hcV
      refine ⟨max N₁ N₂, fun p ⟨m, hm, hms⟩ ↦ ⟨hN₁ p ⟨m, le_trans (le_max_left _ _) hm, hms⟩,
        hN₂ p ⟨m, le_trans (le_max_right _ _) hm, hms⟩⟩⟩
    · obtain ⟨N₁, hN₁⟩ := hU.2.2 hrU
      obtain ⟨N₂, hN₂⟩ := hV.2.2 hrV
      refine ⟨max N₁ N₂, fun p ⟨n, hn, hns⟩ ↦ ⟨hN₁ p ⟨n, le_trans (le_max_left _ _) hn, hns⟩,
        hN₂ p ⟨n, le_trans (le_max_right _ _) hn, hns⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hUS, hcU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.1 hcU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩
    · rintro ⟨U, hUS, hrU⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2.2 hrU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩

theorem isOpen_iff {U : Set WalledQuadrant} :
    IsOpen U ↔
      IsOpen (pt ⁻¹' U) ∧
        (colEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ m ≥ N, inStrip m p.1) → pt p ∈ U) ∧
        (rowEnd ∈ U → ∃ N : ℕ, ∀ p : ℝ≥0 × ℝ≥0, (∃ n ≥ N, inStrip n p.2) → pt p ∈ U) :=
  Iff.rfl

theorem pt_injective : Function.Injective pt := fun _ _ h ↦ by injection h

theorem isOpenEmbedding_pt : IsOpenEmbedding pt := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ pt_injective ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro V hV
    rw [isOpen_iff]
    refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_, ?_⟩
    · rintro ⟨_, _, h⟩; cases h
    · rintro ⟨_, _, h⟩; cases h

/-- Basic open neighbourhood `{colEnd} ∪ ⋃_{m ≥ N} S_m` of `colEnd`. -/
def colNbhd (N : ℕ) : Set WalledQuadrant :=
  {x | match x with
    | pt p => ∃ m ≥ N, inStrip m p.1
    | colEnd => True
    | rowEnd => False}

/-- Basic open neighbourhood `{rowEnd} ∪ ⋃_{n ≥ N} T_n` of `rowEnd`. -/
def rowNbhd (N : ℕ) : Set WalledQuadrant :=
  {x | match x with
    | pt p => ∃ n ≥ N, inStrip n p.2
    | colEnd => False
    | rowEnd => True}

/-- The `m`-th open vertical strip `S_m = (m + 1/2, m + 1) × [0, ∞)`. -/
def vStrip (m : ℕ) : Set WalledQuadrant :=
  pt '' {p : ℝ≥0 × ℝ≥0 | inStrip m p.1}

/-- The `n`-th open horizontal strip `T_n = [0, ∞) × (n + 1/2, n + 1)`. -/
def hStrip (n : ℕ) : Set WalledQuadrant :=
  pt '' {p : ℝ≥0 × ℝ≥0 | inStrip n p.2}

private theorem isOpen_inStrip_fst (m : ℕ) : IsOpen {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} :=
  (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
    (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)

private theorem isOpen_inStrip_snd (n : ℕ) : IsOpen {p : ℝ≥0 × ℝ≥0 | inStrip n p.2} :=
  (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)).inter
    (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const)

theorem isOpen_vStrip (m : ℕ) : IsOpen (vStrip m) :=
  isOpenEmbedding_pt.isOpenMap _ (isOpen_inStrip_fst m)

theorem isOpen_hStrip (n : ℕ) : IsOpen (hStrip n) :=
  isOpenEmbedding_pt.isOpenMap _ (isOpen_inStrip_snd n)

theorem isOpen_colNbhd (N : ℕ) : IsOpen (colNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩, fun h ↦ False.elim h⟩
  have heq : pt ⁻¹' colNbhd N = ⋃ m ≥ N, {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} := by
    ext p; simp only [colNbhd, ge_iff_le, preimage_ofPred_eq, mem_ofPred_eq, mem_iUnion,
        exists_prop]
  rw [heq]
  exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ isOpen_inStrip_fst m

theorem isOpen_rowNbhd (N : ℕ) : IsOpen (rowNbhd N) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ False.elim h, fun _ ↦ ⟨N, fun _ hp ↦ hp⟩⟩
  have heq : pt ⁻¹' rowNbhd N = ⋃ n ≥ N, {p : ℝ≥0 × ℝ≥0 | inStrip n p.2} := by
    ext p; simp only [rowNbhd, ge_iff_le, preimage_ofPred_eq, mem_ofPred_eq, mem_iUnion,
        exists_prop]
  rw [heq]
  exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_inStrip_snd n

/-- The coordinate-swap involution of the walled quadrant. -/
def swapFun : WalledQuadrant → WalledQuadrant
  | pt p => pt (p.2, p.1)
  | colEnd => rowEnd
  | rowEnd => colEnd

theorem swapFun_involutive : Function.Involutive swapFun := by
  intro x; cases x <;> rfl

theorem continuous_swapFun : Continuous swapFun := by
  rw [continuous_def]
  intro U hU
  obtain ⟨hpt, hcol, hrow⟩ := isOpen_iff.mp hU
  rw [isOpen_iff]
  refine ⟨?_, fun hc ↦ ?_, fun hr ↦ ?_⟩
  · have heq : pt ⁻¹' (swapFun ⁻¹' U) = Prod.swap ⁻¹' (pt ⁻¹' U) := rfl
    rw [heq]
    exact hpt.preimage continuous_swap
  · obtain ⟨N, hN⟩ := hrow hc
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩
  · obtain ⟨N, hN⟩ := hcol hr
    exact ⟨N, fun p hp ↦ hN (p.2, p.1) hp⟩

/-- The coordinate-swap homeomorphism exchanging `colEnd` and `rowEnd`. -/
def swap : WalledQuadrant ≃ₜ WalledQuadrant where
  toFun := swapFun
  invFun := swapFun
  left_inv := swapFun_involutive
  right_inv := swapFun_involutive
  continuous_toFun := continuous_swapFun
  continuous_invFun := continuous_swapFun

/-- Any quadrant point is Hausdorff-separated from every other point of `WalledQuadrant`. -/
theorem t2_separation_pt (p : ℝ≥0 × ℝ≥0) {y : WalledQuadrant} (hy : pt p ≠ y) :
    ∃ U V : Set WalledQuadrant, IsOpen U ∧ IsOpen V ∧ pt p ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | pt q =>
    have hpq : p ≠ q := fun h ↦ hy (congrArg pt h)
    obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hpq
    exact ⟨pt '' U, pt '' V, isOpenEmbedding_pt.isOpenMap _ hU,
      isOpenEmbedding_pt.isOpenMap _ hV, ⟨p, hpU, rfl⟩, ⟨q, hqV, rfl⟩,
      disjoint_image_of_injective pt_injective hUV⟩
  | colEnd =>
    obtain ⟨N, hN⟩ := exists_nat_gt (p.1 : ℝ)
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | (q.1 : ℝ) < N}
    refine ⟨U, colNbhd N,
      isOpenEmbedding_pt.isOpenMap _
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const),
      isOpen_colNbhd N, ⟨p, hN, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, ⟨m, hm, hms⟩⟩
    have hmN : (N : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
    have hq' : (q.1 : ℝ) < (N : ℝ) := hq
    linarith [hq', hms.1]
  | rowEnd =>
    obtain ⟨N, hN⟩ := exists_nat_gt (p.2 : ℝ)
    let U := pt '' {q : ℝ≥0 × ℝ≥0 | (q.2 : ℝ) < N}
    refine ⟨U, rowNbhd N,
      isOpenEmbedding_pt.isOpenMap _
        (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const),
      isOpen_rowNbhd N, ⟨p, hN, rfl⟩, trivial, ?_⟩
    rw [Set.disjoint_iff]
    rintro _ ⟨⟨q, hq, rfl⟩, ⟨n, hn, hns⟩⟩
    have hnN : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hq' : (q.2 : ℝ) < (N : ℝ) := hq
    linarith [hq', hns.1]

instance t1Space : T1Space WalledQuadrant := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  cases x with
  | pt p =>
    obtain ⟨U, _, hU, _, hpU, hyV, hUV⟩ := t2_separation_pt p hxy
    exact ⟨U, hU, hpU, fun hyU ↦ disjoint_left.mp hUV hyU hyV⟩
  | colEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, _, hV, hqU, hcV, hUV⟩ := t2_separation_pt q hxy.symm
      exact ⟨V, hV, hcV, fun hqV ↦ disjoint_left.mp hUV hqU hqV⟩
    | colEnd => exact absurd rfl hxy
    | rowEnd => exact ⟨colNbhd 0, isOpen_colNbhd 0, trivial, id⟩
  | rowEnd =>
    cases y with
    | pt q =>
      obtain ⟨U, V, _, hV, hqU, hrV, hUV⟩ := t2_separation_pt q hxy.symm
      exact ⟨V, hV, hrV, fun hqV ↦ disjoint_left.mp hUV hqU hqV⟩
    | colEnd => exact ⟨rowNbhd 0, isOpen_rowNbhd 0, trivial, id⟩
    | rowEnd => exact absurd rfl hxy

/-- The sets `colNbhd N` form a neighbourhood basis at `colEnd`. -/
theorem hasBasis_nhds_colEnd :
    (𝓝 colEnd).HasBasis (fun _ : ℕ ↦ True) colNbhd := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVopen, hcV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hVopen).2.1 hcV
    refine ⟨N, trivial, fun x hx ↦ hVU ?_⟩
    cases x with
    | colEnd => exact hcV
    | rowEnd => exact False.elim hx
    | pt p => exact hN p hx
  · rintro ⟨N, -, hsub⟩
    exact mem_nhds_iff.mpr ⟨colNbhd N, hsub, isOpen_colNbhd N, trivial⟩

/-! ### Semiregularity -/

/-- Every basic neighbourhood `colNbhd N` is regular open. -/
theorem isRegularOpen_colNbhd (N : ℕ) : IsRegularOpen (colNbhd N) := by
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure (isOpen_colNbhd N))
  let F : Set WalledQuadrant :=
    {x | match x with
      | pt p => ∃ m ≥ N, (m : ℝ) + 1 / 2 ≤ (p.1 : ℝ) ∧ (p.1 : ℝ) ≤ (m : ℝ) + 1
      | colEnd => True
      | rowEnd => True}
  have hFclosed : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun h ↦ False.elim (h trivial), fun h ↦ False.elim (h trivial)⟩
    have heq : pt ⁻¹' Fᶜ = {p : ℝ≥0 × ℝ≥0 | (p.1 : ℝ) < (N : ℝ) + 1 / 2} ∪
        ⋃ m ≥ N, {p : ℝ≥0 × ℝ≥0 | (m : ℝ) + 1 < (p.1 : ℝ) ∧ (p.1 : ℝ) < (m : ℝ) + 3 / 2} := by
      ext p
      simp only [mem_preimage, mem_compl_iff, mem_union, mem_iUnion, mem_ofPred_eq, F]
      constructor
      · intro hnot
        by_cases hlt : (p.1 : ℝ) < (N : ℝ) + 1 / 2
        · exact Or.inl hlt
        · right
          have hge : (N : ℝ) + 1 / 2 ≤ (p.1 : ℝ) := le_of_not_gt hlt
          let m : ℕ := Nat.floor ((p.1 : ℝ) - 1 / 2)
          have hmN : N ≤ m := by
            exact Nat.le_floor (by linarith)
          have hmle : (m : ℝ) ≤ (p.1 : ℝ) - 1 / 2 := Nat.floor_le (by linarith)
          have hmlt : (p.1 : ℝ) - 1 / 2 < (m : ℝ) + 1 := Nat.lt_floor_add_one _
          refine ⟨m, hmN, ?_, by linarith⟩
          by_contra hle
          exact hnot ⟨m, hmN, by linarith, le_of_not_gt hle⟩
      · rintro (hlt | ⟨m, hmN, hgt, hlt⟩) ⟨k, hkN, hkle, hkge⟩
        · have : (N : ℝ) ≤ (k : ℝ) := by exact_mod_cast hkN
          linarith
        · rcases lt_trichotomy k m with hkm | rfl | hmk
          · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
            linarith
          · linarith
          · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
            linarith
    rw [heq]
    refine (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).union ?_
    exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
      (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)
  have hcl : closure (colNbhd N) ⊆ F := by
    refine closure_minimal (fun x hx ↦ ?_) hFclosed
    cases x with
    | colEnd => trivial
    | rowEnd => exact False.elim hx
    | pt p =>
      obtain ⟨m, hmN, hms⟩ := hx
      exact ⟨m, hmN, hms.1.le, hms.2.le⟩
  intro x hx
  cases x with
  | colEnd => trivial
  | rowEnd =>
    obtain ⟨M, hM⟩ := (isOpen_iff.mp isOpen_interior).2.2 hx
    let q : ℝ≥0 × ℝ≥0 := (0, Real.toNNReal ((M : ℝ) + 3 / 4))
    have hq_strip : inStrip M q.2 := by
      have hnn : 0 ≤ (M : ℝ) + 3 / 4 := by positivity
      change (M : ℝ) + 1 / 2 < (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) < (M : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hqF : pt q ∈ F := hcl (interior_subset (hM q ⟨M, le_rfl, hq_strip⟩))
    obtain ⟨m, _, hmle, _⟩ := hqF
    have h0 : (q.1 : ℝ) = 0 := rfl
    linarith [Nat.cast_nonneg (α := ℝ) m]
  | pt p =>
    have hpF : pt p ∈ F := hcl (interior_subset hx)
    obtain ⟨m, hmN, hle1, hle2⟩ := hpF
    have hopen : IsOpen (pt ⁻¹' interior (closure (colNbhd N))) :=
      (isOpen_iff.mp isOpen_interior).1
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen p hx
    let δ : ℝ := min (1 / 4) (ε / 2)
    have hδpos : 0 < δ := lt_min (by norm_num) (half_pos hε)
    have hδlt : δ < ε := lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε)
    have hδ4 : δ ≤ 1 / 4 := min_le_left _ _
    refine ⟨m, hmN, ?_, ?_⟩
    · by_contra hnot
      have heq1 : (p.1 : ℝ) = (m : ℝ) + 1 / 2 := le_antisymm (le_of_not_gt hnot) hle1
      have hqnn : 0 ≤ (p.1 : ℝ) - δ := by linarith [Nat.cast_nonneg (α := ℝ) m]
      let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((p.1 : ℝ) - δ), p.2)
      have hdist : dist q p < ε := by
        rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq]
        change |(Real.toNNReal ((p.1 : ℝ) - δ) : ℝ) - (p.1 : ℝ)| < ε
        rw [Real.coe_toNNReal _ hqnn, sub_sub_cancel_left, abs_neg, abs_of_pos hδpos]
        exact hδlt
      obtain ⟨k, _, hkle, hkge⟩ := hcl (interior_subset (hball hdist))
      have hq1 : (q.1 : ℝ) = (m : ℝ) + 1 / 2 - δ := by
        change (Real.toNNReal ((p.1 : ℝ) - δ) : ℝ) = (m : ℝ) + 1 / 2 - δ
        rw [Real.coe_toNNReal _ hqnn, heq1]
      rcases lt_trichotomy k m with hkm | rfl | hmk
      · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
        linarith
      · linarith
      · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
        linarith
    · by_contra hnot
      have heq2 : (p.1 : ℝ) = (m : ℝ) + 1 := le_antisymm hle2 (le_of_not_gt hnot)
      have hqnn : 0 ≤ (p.1 : ℝ) + δ := by positivity
      let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((p.1 : ℝ) + δ), p.2)
      have hdist : dist q p < ε := by
        rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, NNReal.dist_eq]
        change |(Real.toNNReal ((p.1 : ℝ) + δ) : ℝ) - (p.1 : ℝ)| < ε
        rw [Real.coe_toNNReal _ hqnn, add_sub_cancel_left, abs_of_pos hδpos]
        exact hδlt
      obtain ⟨k, _, hkle, hkge⟩ := hcl (interior_subset (hball hdist))
      have hq1 : (q.1 : ℝ) = (m : ℝ) + 1 + δ := by
        change (Real.toNNReal ((p.1 : ℝ) + δ) : ℝ) = (m : ℝ) + 1 + δ
        rw [Real.coe_toNNReal _ hqnn, heq2]
      rcases lt_trichotomy k m with hkm | rfl | hmk
      · have : (k : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hkm
        linarith
      · linarith
      · have : (m : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hmk
        linarith

/-- The walled two-ended quadrant is semiregular. -/
theorem semiregularSpace : SemiregularSpace WalledQuadrant := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  cases x with
  | colEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.1 hx
    refine ⟨colNbhd N, isRegularOpen_colNbhd N, trivial, fun y hy ↦ ?_⟩
    cases y with
    | colEnd => exact hx
    | rowEnd => exact False.elim hy
    | pt p => exact hN p hy
  | rowEnd =>
    obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2.2 hx
    have hreg : IsRegularOpen (rowNbhd N) := by
      have heq : rowNbhd N = swap ⁻¹' colNbhd N := by ext z; cases z <;> rfl
      rw [heq, isRegularOpen_iff, ← swap.preimage_closure, ← swap.preimage_interior,
        isRegularOpen_iff.mp (isRegularOpen_colNbhd N)]
    refine ⟨rowNbhd N, hreg, trivial, fun y hy ↦ ?_⟩
    cases y with
    | rowEnd => exact hx
    | colEnd => exact False.elim hy
    | pt p => exact hN p hy
  | pt p =>
    have hptU : IsOpen (pt ⁻¹' U) := (isOpen_iff.mp hU).1
    obtain ⟨δ, hδ, hcb⟩ := Metric.mem_nhds_iff.mp (hptU.mem_nhds hx)
    let r := δ / 2
    have hr : 0 < r := half_pos hδ
    have hcbSub : Metric.closedBall p r ⊆ pt ⁻¹' U :=
      Subset.trans (Metric.closedBall_subset_ball (half_lt_self hδ)) hcb
    let W : Set (ℝ≥0 × ℝ≥0) := interior (closure (Metric.ball p r))
    have hpW : p ∈ W := interior_maximal subset_closure Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hWsub : W ⊆ Metric.closedBall p r :=
      Subset.trans interior_subset
        (closure_minimal Metric.ball_subset_closedBall Metric.isClosed_closedBall)
    have hcbClosed : IsClosed (pt '' Metric.closedBall p r) := by
      rw [← isOpen_compl_iff, isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · have heq : pt ⁻¹' (pt '' Metric.closedBall p r)ᶜ = (Metric.closedBall p r)ᶜ := by
          rw [preimage_compl, preimage_image_eq _ pt_injective]
        rw [heq]
        exact Metric.isClosed_closedBall.isOpen_compl
      · intro _
        obtain ⟨N, hN⟩ := exists_nat_gt ((p.1 : ℝ) + r + 1)
        refine ⟨N, fun q ⟨m, hm, hms⟩ hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        rw [pt_injective hEq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h1 : (q.1 : ℝ) - (p.1 : ℝ) ≤ r := by
          calc (q.1 : ℝ) - (p.1 : ℝ) ≤ |(q.1 : ℝ) - (p.1 : ℝ)| := le_abs_self _
            _ = dist q.1 p.1 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_left _ _
            _ ≤ r := hd
        have hmN : (N : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
        linarith [hms.1]
      · intro _
        obtain ⟨N, hN⟩ := exists_nat_gt ((p.2 : ℝ) + r + 1)
        refine ⟨N, fun q ⟨n, hn, hns⟩ hmem ↦ ?_⟩
        obtain ⟨q', hq'cb, hEq⟩ := hmem
        rw [pt_injective hEq] at hq'cb
        have hd : dist q p ≤ r := Metric.mem_closedBall.mp hq'cb
        have h2 : (q.2 : ℝ) - (p.2 : ℝ) ≤ r := by
          calc (q.2 : ℝ) - (p.2 : ℝ) ≤ |(q.2 : ℝ) - (p.2 : ℝ)| := le_abs_self _
            _ = dist q.2 p.2 := (NNReal.dist_eq _ _).symm
            _ ≤ dist q p := le_max_right _ _
            _ ≤ r := hd
        have hnN : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
        linarith [hns.1]
    have hclSub : closure (pt '' W) ⊆ range pt :=
      Subset.trans (closure_minimal (image_mono hWsub) hcbClosed) (image_subset_range _ _)
    have hclEq : closure (pt '' W) = pt '' closure W := by
      refine subset_antisymm ?_ (image_closure_subset_closure_image isOpenEmbedding_pt.continuous)
      intro y hy
      obtain ⟨q, rfl⟩ := hclSub hy
      refine ⟨q, ?_, rfl⟩
      rw [mem_closure_iff]
      intro V hV hqV
      obtain ⟨z, hzV, hzW⟩ := mem_closure_iff.mp hy (pt '' V) (isOpenEmbedding_pt.isOpenMap _ hV)
        ⟨q, hqV, rfl⟩
      obtain ⟨q', hq'V, rfl⟩ := hzV
      obtain ⟨q'', hq''W, hEq⟩ := hzW
      exact ⟨q', hq'V, pt_injective hEq ▸ hq''W⟩
    have hintEq : interior (closure (pt '' W)) = pt '' interior (closure W) := by
      refine subset_antisymm ?_ ?_
      · intro y hy
        obtain ⟨q, rfl⟩ := hclSub (interior_subset hy)
        refine ⟨q, ?_, rfl⟩
        have hopen : IsOpen (pt ⁻¹' interior (closure (pt '' W))) :=
          isOpen_interior.preimage isOpenEmbedding_pt.continuous
        have hsub : pt ⁻¹' interior (closure (pt '' W)) ⊆ closure W := by
          intro q' hq'
          have hmem : pt q' ∈ pt '' closure W := hclEq ▸ interior_subset hq'
          obtain ⟨q'', hq'', hEq⟩ := hmem
          exact pt_injective hEq ▸ hq''
        exact interior_maximal hsub hopen hy
      · rw [hclEq]
        exact interior_maximal (image_mono interior_subset)
          (isOpenEmbedding_pt.isOpenMap _ isOpen_interior)
    refine ⟨pt '' W, ?_, ⟨p, hpW, rfl⟩, image_subset_iff.mpr (Subset.trans hWsub hcbSub)⟩
    rw [mem_ofPred_eq, isRegularOpen_iff, hintEq,
      isRegularOpen_iff.mp (isRegularOpen_interior_closure (Metric.ball p r))]

/-! ### Failure of unique sequential limits -/

/-- The sequence `(n + 3/4, n + 3/4)` converges to both `colEnd` and `rowEnd`. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace WalledQuadrant := by
  intro h
  let u : ℕ → WalledQuadrant := fun n ↦
    pt (Real.toNNReal ((n : ℝ) + 3 / 4), Real.toNNReal ((n : ℝ) + 3 / 4))
  have hcol : Tendsto u atTop (𝓝 colEnd) := by
    rw [hasBasis_nhds_colEnd.tendsto_right_iff]
    intro N _
    filter_upwards [eventually_ge_atTop N] with n hn
    refine ⟨n, hn, ?_⟩
    have hnn : 0 ≤ (n : ℝ) + 3 / 4 := by positivity
    change (n : ℝ) + 1 / 2 < (Real.toNNReal ((n : ℝ) + 3 / 4) : ℝ) ∧
      (Real.toNNReal ((n : ℝ) + 3 / 4) : ℝ) < (n : ℝ) + 1
    rw [Real.coe_toNNReal _ hnn]
    constructor <;> linarith
  have hrow : Tendsto u atTop (𝓝 rowEnd) := by
    have hsw : swap ∘ u = u := by ext n; rfl
    rw [← hsw]
    exact (swap.continuous.tendsto colEnd).comp hcol
  exact absurd (h.eq_of_tendsto hcol hrow) (by simp only [reduceCtorEq, not_false_eq_true])

/-! ### Failure of path connectedness -/

/-- The complement of `hStrip n` inside `rowNbhd 0` is open in `WalledQuadrant`. -/
private theorem isOpen_rowNbhd_diff_hStrip (n : ℕ) :
    IsOpen (rowNbhd 0 \ hStrip n) := by
  have heq : rowNbhd 0 \ hStrip n = rowNbhd (n + 1) ∪ ⋃ k < n, hStrip k := by
    ext x
    cases x with
    | colEnd => simp only [rowNbhd, ge_iff_le, zero_le, true_and, hStrip, Set.mem_sdiff,
        mem_ofPred_eq, mem_image, reduceCtorEq, and_false, exists_const, not_false_eq_true,
        and_true, Order.add_one_le_iff, mem_union, mem_iUnion, exists_false, or_self]
    | rowEnd => simp only [rowNbhd, ge_iff_le, zero_le, true_and, hStrip, Set.mem_sdiff,
        mem_ofPred_eq, mem_image, reduceCtorEq, and_false, exists_const, not_false_eq_true,
        and_self, Order.add_one_le_iff, mem_union, mem_iUnion, exists_false, or_false]
    | pt p =>
      simp only [Set.mem_sdiff, mem_union, mem_iUnion, rowNbhd, hStrip, mem_image, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨k, -, hks⟩, hnot⟩
        rcases lt_trichotomy k n with hlt | rfl | hgt
        · exact Or.inr ⟨k, hlt, p, hks, rfl⟩
        · exact absurd ⟨p, hks, rfl⟩ hnot
        · exact Or.inl ⟨k, hgt, hks⟩
      · rintro (⟨k, hk, hks⟩ | ⟨k, hk, q, hqs, hEq⟩)
        · refine ⟨⟨k, Nat.zero_le k, hks⟩, ?_⟩
          rintro ⟨q, hqs, hEq⟩
          have hqn := pt_injective hEq ▸ hqs
          have hkn := inStrip_inj hks hqn
          omega
        · have hpk := pt_injective hEq ▸ hqs
          refine ⟨⟨k, Nat.zero_le k, hpk⟩, ?_⟩
          rintro ⟨q', hq's, hEq'⟩
          have hpn := pt_injective hEq' ▸ hq's
          have hkn := inStrip_inj hpk hpn
          omega
  rw [heq]
  exact (isOpen_rowNbhd (n + 1)).union (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ isOpen_hStrip k)

/-- No path joins `rowEnd` to `pt (0, 0)`, so the walled quadrant is not path connected. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace WalledQuadrant := by
  intro h
  obtain ⟨γ⟩ := h.joined rowEnd (pt (0, 0))
  let S : Set ℝ := {r : ℝ | ∃ hr : r ∈ I, γ ⟨r, hr⟩ = rowEnd}
  have hS0 : (0 : ℝ) ∈ S := ⟨unitInterval.zero_mem, γ.source⟩
  have hSsub : S ⊆ I := fun _ hr ↦ hr.1
  have hSbdd : BddAbove S := ⟨1, fun _ hr ↦ hr.1.2⟩
  have hSclosed : IsClosed S := by
    have heq : S = Subtype.val '' (γ ⁻¹' ({rowEnd} : Set WalledQuadrant)) := by
      ext r
      simp only [S, mem_ofPred_eq, mem_image, mem_preimage, mem_singleton_iff]
      exact ⟨fun ⟨hr, hγ⟩ ↦ ⟨⟨r, hr⟩, hγ, rfl⟩, fun ⟨t, ht, hEq⟩ ↦ ⟨hEq ▸ t.property, by
        subst hEq; exact ht⟩⟩
    rw [heq]
    have hcl : IsClosed (γ ⁻¹' ({rowEnd} : Set WalledQuadrant)) :=
      isClosed_singleton.preimage γ.continuous
    exact (isClosed_Icc.isClosedEmbedding_subtypeVal.isClosedMap _ hcl)
  let r₀ : ℝ := sSup S
  have hr₀S : r₀ ∈ S := hSclosed.csSup_mem ⟨0, hS0⟩ hSbdd
  let t₀ : I := ⟨r₀, hr₀S.1⟩
  have hγt₀ : γ t₀ = rowEnd := hr₀S.2
  have ht₀_lt1 : (t₀ : ℝ) < 1 := by
    refine lt_of_le_of_ne t₀.property.2 fun h1 ↦ ?_
    have ht1 : t₀ = 1 := Subtype.ext h1
    rw [ht1, γ.target] at hγt₀
    cases hγt₀
  have hopen : IsOpen (γ ⁻¹' rowNbhd 0) := (isOpen_rowNbhd 0).preimage γ.continuous
  have ht₀_mem : t₀ ∈ γ ⁻¹' rowNbhd 0 := by change γ t₀ ∈ rowNbhd 0; rw [hγt₀]; trivial
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen t₀ ht₀_mem
  let r₁ : ℝ := min 1 ((t₀ : ℝ) + ε / 2)
  have hr₀_lt_r₁ : (t₀ : ℝ) < r₁ := lt_min ht₀_lt1 (by linarith)
  have hr₁_le1 : r₁ ≤ 1 := min_le_left _ _
  have hr₁_mem : r₁ ∈ I := ⟨le_trans t₀.property.1 hr₀_lt_r₁.le, hr₁_le1⟩
  let t₁ : I := ⟨r₁, hr₁_mem⟩
  have hIoc_sub : ∀ s : I, (t₀ : ℝ) < (s : ℝ) → (s : ℝ) ≤ r₁ → γ s ∈ rowNbhd 0 ∧ γ s ≠ rowEnd := by
    intro s hs1 hs2
    have hdist : dist s t₀ < ε := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hs1)]
      have : r₁ ≤ (t₀ : ℝ) + ε / 2 := min_le_right _ _
      linarith
    refine ⟨hball hdist, fun hEq ↦ ?_⟩
    have hsS : (s : ℝ) ∈ S := ⟨s.property, hEq⟩
    exact not_le_of_gt hs1 (le_csSup hSbdd hsS)
  obtain ⟨ht₁_row, ht₁_ne⟩ := hIoc_sub t₁ hr₀_lt_r₁ le_rfl
  cases hγt₁ : γ t₁ with
  | colEnd => rw [hγt₁] at ht₁_row; exact False.elim ht₁_row
  | rowEnd => exact ht₁_ne hγt₁
  | pt p =>
    rw [hγt₁] at ht₁_row
    obtain ⟨n, -, hpn⟩ := ht₁_row
    let J : Set I := {s : I | (t₀ : ℝ) < (s : ℝ) ∧ (s : ℝ) ≤ r₁}
    have hJconn : IsPreconnected J := by
      let clamp : ℝ → I := fun x ↦ ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hclamp_cont : Continuous clamp :=
        (continuous_const.max (continuous_const.min continuous_id)).subtype_mk _
      have himg : clamp '' Ioc (t₀ : ℝ) r₁ = J := by
        ext s
        simp only [J, mem_image, mem_Ioc, mem_ofPred_eq]
        constructor
        · rintro ⟨x, ⟨hx1, hx2⟩, rfl⟩
          have hx0 : 0 ≤ x := le_trans t₀.property.1 hx1.le
          have hxle1 : x ≤ 1 := le_trans hx2 hr₁_le1
          have hceq : (clamp x : ℝ) = x := by
            dsimp only [clamp]
            rw [min_eq_right hxle1, max_eq_right hx0]
          rw [hceq]
          exact ⟨hx1, hx2⟩
        · rintro ⟨hs1, hs2⟩
          refine ⟨(s : ℝ), ⟨hs1, hs2⟩, Subtype.ext ?_⟩
          dsimp only [clamp]
          rw [min_eq_right s.property.2, max_eq_right s.property.1]
      exact himg ▸ isPreconnected_Ioc.image clamp hclamp_cont.continuousOn
    have hγJ_conn : IsPreconnected (γ '' J) := hJconn.image γ γ.continuous.continuousOn
    have hγJ_sub : γ '' J ⊆ hStrip n ∪ (rowNbhd 0 \ hStrip n) := by
      rintro _ ⟨s, ⟨hs1, hs2⟩, rfl⟩
      by_cases hmem : γ s ∈ hStrip n
      · exact Or.inl hmem
      · exact Or.inr ⟨(hIoc_sub s hs1 hs2).1, hmem⟩
    have hdisj : Disjoint (hStrip n) (rowNbhd 0 \ hStrip n) := disjoint_sdiff_self_right
    have hmeet : (γ '' J ∩ hStrip n).Nonempty :=
      ⟨γ t₁, ⟨t₁, ⟨hr₀_lt_r₁, le_rfl⟩, rfl⟩, hγt₁ ▸ ⟨p, hpn, rfl⟩⟩
    have hnot_meet : ¬ (γ '' J ∩ (rowNbhd 0 \ hStrip n)).Nonempty := by
      intro hmeet2
      obtain ⟨z, hzJ, hz1, hz2⟩ :=
        hγJ_conn (hStrip n) (rowNbhd 0 \ hStrip n) (isOpen_hStrip n) (isOpen_rowNbhd_diff_hStrip n)
          hγJ_sub hmeet hmeet2
      exact disjoint_left.mp hdisj hz1 hz2
    have hopen2 : IsOpen (γ ⁻¹' rowNbhd (n + 1)) := (isOpen_rowNbhd (n + 1)).preimage γ.continuous
    have ht₀_mem2 : t₀ ∈ γ ⁻¹' rowNbhd (n + 1) := by
      change γ t₀ ∈ rowNbhd (n + 1); rw [hγt₀]; trivial
    obtain ⟨δ, hδ, hball2⟩ := Metric.isOpen_iff.mp hopen2 t₀ ht₀_mem2
    let r₂ : ℝ := min r₁ ((t₀ : ℝ) + δ / 2)
    have hr₀_lt_r₂ : (t₀ : ℝ) < r₂ := lt_min hr₀_lt_r₁ (by linarith)
    have hr₂_le_r₁ : r₂ ≤ r₁ := min_le_left _ _
    let t₂ : I := ⟨r₂, le_trans t₀.property.1 hr₀_lt_r₂.le, le_trans hr₂_le_r₁ hr₁_le1⟩
    have hdist2 : dist t₂ t₀ < δ := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_of_pos (sub_pos.mpr hr₀_lt_r₂)]
      have : r₂ ≤ (t₀ : ℝ) + δ / 2 := min_le_right _ _
      linarith
    have hγt₂_n1 : γ t₂ ∈ rowNbhd (n + 1) := hball2 hdist2
    have hγt₂_not_hn : γ t₂ ∉ hStrip n := by
      rintro ⟨q, hqn, hEq⟩
      rw [← hEq] at hγt₂_n1
      obtain ⟨k, hk, hkq⟩ := hγt₂_n1
      have hkn := inStrip_inj hkq hqn
      omega
    exact hnot_meet ⟨γ t₂, ⟨t₂, ⟨hr₀_lt_r₂, hr₂_le_r₁⟩, rfl⟩,
      (hIoc_sub t₂ hr₀_lt_r₂ hr₂_le_r₁).1, hγt₂_not_hn⟩

/-! ### Closed retracts -/

/-- Every vertical strip `vStrip m` is preconnected. -/
private theorem isPreconnected_vStrip (m : ℕ) : IsPreconnected (vStrip m) := by
  have heq : {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} =
      {x : ℝ≥0 | inStrip m x} ×ˢ (univ : Set ℝ≥0) := by
    ext p; simp only [mem_ofPred_eq, mem_prod, mem_univ, and_true]
  have h1 : IsPreconnected {x : ℝ≥0 | inStrip m x} := by
    have himg : Real.toNNReal '' Ioo ((m : ℝ) + 1 / 2) ((m : ℝ) + 1) = {x : ℝ≥0 | inStrip m x} := by
      ext x
      simp only [mem_image, mem_Ioo, mem_ofPred_eq, inStrip]
      constructor
      · rintro ⟨r, ⟨hr1, hr2⟩, rfl⟩
        have hr0 : 0 ≤ r := by linarith [Nat.cast_nonneg (α := ℝ) m]
        rw [Real.coe_toNNReal r hr0]
        exact ⟨hr1, hr2⟩
      · rintro ⟨hx1, hx2⟩
        exact ⟨(x : ℝ), ⟨hx1, hx2⟩, Real.toNNReal_coe⟩
    exact himg ▸ isPreconnected_Ioo.image Real.toNNReal continuous_real_toNNReal.continuousOn
  have hprod : IsPreconnected {p : ℝ≥0 × ℝ≥0 | inStrip m p.1} :=
    heq ▸ h1.prod isPreconnected_univ
  exact hprod.image pt isOpenEmbedding_pt.continuous.continuousOn

/-- Key step for `ClosedRetracts`: no retraction can have `colEnd ∈ closure A \ A` with
`ρ colEnd = rowEnd`. -/
private theorem not_colEnd_closure_diff {A : Set WalledQuadrant}
    {ρ : WalledQuadrant → WalledQuadrant} (hρ : Continuous ρ)
    (hA : ∀ x, ρ x ∈ A) (hEq : EqOn ρ id A)
    (hc_cl : colEnd ∈ closure A) (hc_not : colEnd ∉ A) (hρc : ρ colEnd = rowEnd) : False := by
  have hrA : rowEnd ∈ A := hρc ▸ hA colEnd
  have hρr : ρ rowEnd = rowEnd := hEq hrA
  have hopen1 : IsOpen (ρ ⁻¹' rowNbhd 0) := (isOpen_rowNbhd 0).preimage hρ
  obtain ⟨N, hN⟩ := (isOpen_iff.mp hopen1).2.1 (by change ρ colEnd ∈ rowNbhd 0; rw [hρc]; trivial)
  obtain ⟨a, haN, haA⟩ := mem_closure_iff.mp hc_cl (colNbhd N) (isOpen_colNbhd N) trivial
  cases a with
  | colEnd => exact hc_not haA
  | rowEnd => exact False.elim haN
  | pt p =>
    obtain ⟨m, hmN, hpm⟩ := haN
    have hρp : ρ (pt p) = pt p := hEq haA
    have hp_row : pt p ∈ rowNbhd 0 := hρp ▸ hN p ⟨m, hmN, hpm⟩
    obtain ⟨n, -, hpn⟩ := hp_row
    have hρSm_sub : ρ '' vStrip m ⊆ hStrip n ∪ (rowNbhd 0 \ hStrip n) := by
      rintro _ ⟨_, ⟨q, hqm, rfl⟩, rfl⟩
      have hq_row : ρ (pt q) ∈ rowNbhd 0 := hN q ⟨m, hmN, hqm⟩
      by_cases hmem : ρ (pt q) ∈ hStrip n
      · exact Or.inl hmem
      · exact Or.inr ⟨hq_row, hmem⟩
    have hρSm_conn : IsPreconnected (ρ '' vStrip m) :=
      (isPreconnected_vStrip m).image ρ hρ.continuousOn
    have hmeet : (ρ '' vStrip m ∩ hStrip n).Nonempty :=
      ⟨pt p, ⟨pt p, ⟨p, hpm, rfl⟩, hρp⟩, ⟨p, hpn, rfl⟩⟩
    have hnot_meet : ¬ (ρ '' vStrip m ∩ (rowNbhd 0 \ hStrip n)).Nonempty := by
      intro hmeet2
      obtain ⟨z, _, hz1, hz2⟩ :=
        hρSm_conn (hStrip n) (rowNbhd 0 \ hStrip n) (isOpen_hStrip n) (isOpen_rowNbhd_diff_hStrip n)
          hρSm_sub hmeet hmeet2
      exact hz2.2 hz1
    have hopen2 : IsOpen (ρ ⁻¹' rowNbhd (n + 1)) := (isOpen_rowNbhd (n + 1)).preimage hρ
    obtain ⟨M, hM⟩ := (isOpen_iff.mp hopen2).2.2
      (by change ρ rowEnd ∈ rowNbhd (n + 1); rw [hρr]; trivial)
    let q : ℝ≥0 × ℝ≥0 := (Real.toNNReal ((m : ℝ) + 3 / 4), Real.toNNReal ((M : ℝ) + 3 / 4))
    have hqm : inStrip m q.1 := by
      have hnn : 0 ≤ (m : ℝ) + 3 / 4 := by positivity
      change (m : ℝ) + 1 / 2 < (Real.toNNReal ((m : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((m : ℝ) + 3 / 4) : ℝ) < (m : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hqM : inStrip M q.2 := by
      have hnn : 0 ≤ (M : ℝ) + 3 / 4 := by positivity
      change (M : ℝ) + 1 / 2 < (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) ∧
        (Real.toNNReal ((M : ℝ) + 3 / 4) : ℝ) < (M : ℝ) + 1
      rw [Real.coe_toNNReal _ hnn]
      constructor <;> linarith
    have hρq_n1 : ρ (pt q) ∈ rowNbhd (n + 1) := hM q ⟨M, le_rfl, hqM⟩
    have hρq_not_hn : ρ (pt q) ∉ hStrip n := by
      rintro ⟨r, hrn, hEqr⟩
      rw [← hEqr] at hρq_n1
      obtain ⟨k, hk, hkr⟩ := hρq_n1
      have hkn := inStrip_inj hkr hrn
      omega
    exact hnot_meet ⟨ρ (pt q), ⟨pt q, ⟨q, hqm, rfl⟩, rfl⟩, hN q ⟨m, hmN, hqm⟩, hρq_not_hn⟩

/-- Every retract of the walled two-ended quadrant is closed. -/
theorem closedRetracts : ClosedRetracts WalledQuadrant := by
  constructor
  intro A ρ hρ hA hEq
  rw [← closure_subset_iff_isClosed]
  intro z hz
  by_contra hzA
  have hnot_t2 : ∀ U V : Set WalledQuadrant, IsOpen U → IsOpen V →
      z ∈ U → ρ z ∈ V → ¬ Disjoint U V := by
    intro U V hU hV hzU hρzV hdisj
    have hopen : IsOpen (U ∩ ρ ⁻¹' V) := hU.inter (hV.preimage hρ)
    obtain ⟨a, ⟨haU, haV⟩, haA⟩ := mem_closure_iff.mp hz (U ∩ ρ ⁻¹' V) hopen ⟨hzU, hρzV⟩
    have hρa : ρ a = a := hEq haA
    exact disjoint_left.mp hdisj haU (hρa ▸ haV)
  have hne : z ≠ ρ z := fun h ↦ hzA (h ▸ hA z)
  cases z with
  | pt p =>
    obtain ⟨U, V, hU, hV, hpU, hρV, hUV⟩ := t2_separation_pt p hne
    exact hnot_t2 U V hU hV hpU hρV hUV
  | colEnd =>
    cases hρc : ρ colEnd with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hcV, hUV⟩ := t2_separation_pt q (hρc ▸ hne.symm)
      exact hnot_t2 V U hV hU hcV (hρc ▸ hqU) hUV.symm
    | colEnd => exact hne hρc.symm
    | rowEnd => exact not_colEnd_closure_diff hρ hA hEq hz hzA hρc
  | rowEnd =>
    cases hρr : ρ rowEnd with
    | pt q =>
      obtain ⟨U, V, hU, hV, hqU, hrV, hUV⟩ := t2_separation_pt q (hρr ▸ hne.symm)
      exact hnot_t2 V U hV hU hrV (hρr ▸ hqU) hUV.symm
    | rowEnd => exact hne hρr.symm
    | colEnd =>
      have hρ' : Continuous (swap ∘ ρ ∘ swap) :=
        swap.continuous.comp (hρ.comp swap.continuous)
      have hA' : ∀ x, (swap ∘ ρ ∘ swap) x ∈ swap ⁻¹' A := fun x ↦ by
        change swapFun (swapFun (ρ (swap x))) ∈ A
        rw [swapFun_involutive]
        exact hA (swap x)
      have hEq' : EqOn (swap ∘ ρ ∘ swap) id (swap ⁻¹' A) := fun x hx ↦ by
        change swapFun (ρ (swap x)) = x
        rw [hEq hx]
        exact swapFun_involutive x
      have hc_cl' : colEnd ∈ closure (swap ⁻¹' A) := by
        rw [← swap.preimage_closure]
        exact hz
      have hc_not' : colEnd ∉ swap ⁻¹' A := hzA
      have hρc' : (swap ∘ ρ ∘ swap) colEnd = rowEnd := by
        change swap (ρ rowEnd) = rowEnd
        rw [hρr]
        rfl
      exact not_colEnd_closure_diff hρ' hA' hEq' hc_cl' hc_not' hρc'

end WalledQuadrant

end TopologyByExample

end
end _Consolidated_008
