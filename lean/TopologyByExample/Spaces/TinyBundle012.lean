/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle010
public import TopologyByExample.Spaces.TinyBundle011
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle033

/-!
# `TopologyByExample.Spaces.TinyBundle012`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ClosureComplementSubsets
section _Consolidated_001

/-!
# The real subset giving fourteen closure–complement sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter
namespace TopologyByExample.ClosureComplementSubsets
open ReciprocalSubsets

/-- The rational component includes its left endpoint seven. -/
def rationalPiece : Set ℝ := range (fun q : ℚ ↦ (q : ℝ)) ∩ Ico 7 8

/-- The countable parts of the displayed subset. -/
def exceptional : Set ℝ := reciprocalSet ∪ {9 / 2} ∪ rationalPiece

/-- The original subset in Example 32, item 9. -/
def original : Set ℝ := exceptional ∪ (Ioo 2 3 ∪ Ioo 3 4 ∪ Icc 5 6)

/-- The original real subspace. -/
abbrev OriginalSpace := ↥original

/-- Its complement, with the real subspace topology. -/
abbrev ComplementSpace := ↥(originalᶜ)

/-- The rational component is countable. -/
theorem countable_rationalPiece : rationalPiece.Countable :=
  (countable_range (fun q : ℚ ↦ (q : ℝ))).mono inter_subset_left

/-- All exceptional parts together are countable. -/
theorem countable_exceptional : exceptional.Countable :=
  ((countable_range reciprocal).union (countable_singleton _)).union countable_rationalPiece

/-- The exceptional parts have empty interior. -/
theorem interior_exceptional : interior exceptional = ∅ :=
  interior_eq_empty_iff_dense_compl.mpr (countable_exceptional.dense_compl ℝ)

/-- Closing the positive reciprocal sequence adds exactly zero. -/
theorem closure_reciprocalSet : closure reciprocalSet = FortSpaces.harmonicSet := by
  apply subset_antisymm
  · exact closure_minimal (subset_insert 0 reciprocalSet) FortSpaces.isCompact_harmonicSet.isClosed
  · apply insert_subset_iff.mpr
    refine ⟨?_, subset_closure⟩
    exact mem_closure_of_tendsto (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
      (Eventually.of_forall (fun n ↦ mem_range_self n))

/-- The rational component is dense in the corresponding closed interval. -/
theorem closure_rationalPiece : closure rationalPiece = Icc (7 : ℝ) 8 := by
  apply subset_antisymm
  · exact closure_minimal (fun _ h ↦ ⟨h.2.1, h.2.2.le⟩) isClosed_Icc
  · have hd : Ioo (7 : ℝ) 8 ⊆ closure rationalPiece := by
      apply (Rat.denseRange_cast.open_subset_closure_inter isOpen_Ioo).trans
      apply closure_mono
      intro x hx
      exact ⟨hx.2, hx.1.1.le, hx.1.2⟩
    have hc := closure_minimal hd isClosed_closure
    simpa only [closure_Ioo (by norm_num : (7 : ℝ) ≠ 8)] using hc

/-- The exact closure of the original set. -/
theorem closure_original : closure original =
    FortSpaces.harmonicSet ∪ {9 / 2} ∪ Icc 7 8 ∪ (Icc 2 4 ∪ Icc 5 6) := by
  unfold original exceptional
  rw [closure_union, closure_union, closure_union, closure_reciprocalSet,
    closure_singleton, closure_rationalPiece, closure_union, closure_union,
    closure_Ioo (by norm_num : (2 : ℝ) ≠ 3), closure_Ioo (by norm_num : (3 : ℝ) ≠ 4),
    isClosed_Icc.closure_eq, Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]

/-- The two separated closed interval components have the expected interior. -/
theorem interior_twoIntervals :
    interior (Icc (2 : ℝ) 4 ∪ Icc 5 6) = Ioo 2 4 ∪ Ioo 5 6 := by
  rw [interior_union_of_disjoint_closure]
  · simp only [interior_Icc]
  · rw [isClosed_Icc.closure_eq, isClosed_Icc.closure_eq]
    exact Set.disjoint_left.mpr (fun x hx hy ↦ by linarith [hx.2, hy.1])

/-- Three is omitted from the original set. -/
theorem three_not_mem_original : (3 : ℝ) ∉ original := by
  rintro (((⟨n, hn⟩ | hp) | hq) | ((h23 | h34) | h56))
  · have h := reciprocal_le_one n
    rw [hn] at h
    norm_num at h
  · norm_num at hp
  · have h := hq.2.1
    norm_num at h
  · exact (lt_irrefl _ h23.2)
  · exact (lt_irrefl _ h34.1)
  · have h := h56.1
    norm_num at h

/-- The exact interior of the original set. -/
theorem interior_original : interior original = Ioo (2 : ℝ) 3 ∪ Ioo 3 4 ∪ Ioo 5 6 := by
  apply subset_antisymm
  · have hsub : original ⊆ (Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ exceptional := by
      rintro x (he | ((h23 | h34) | h56))
      · exact Or.inr he
      · exact Or.inl (Or.inl ⟨h23.1.le, by linarith [h23.2]⟩)
      · exact Or.inl (Or.inl ⟨by linarith [h34.1], h34.2.le⟩)
      · exact Or.inl (Or.inr h56)
    have hi := interior_mono hsub
    rw [interior_union_isClosed_of_interior_empty (isClosed_Icc.union isClosed_Icc)
      interior_exceptional, interior_twoIntervals] at hi
    intro x hx
    have hne : x ≠ 3 := fun he ↦ three_not_mem_original (he ▸ interior_subset hx)
    rcases hi hx with h24 | h56
    · rcases lt_or_gt_of_ne hne with h3 | h3
      · exact Or.inl (Or.inl ⟨h24.1, h3⟩)
      · exact Or.inl (Or.inr ⟨h3, h24.2⟩)
    · exact Or.inr h56
  · apply interior_maximal
    · rintro x ((h23 | h34) | h56)
      · exact Or.inr (Or.inl (Or.inl h23))
      · exact Or.inr (Or.inl (Or.inr h34))
      · exact Or.inr (Or.inr ⟨h56.1.le, h56.2.le⟩)
    · exact (isOpen_Ioo.union isOpen_Ioo).union isOpen_Ioo

/-- Closing the interior gives exactly two closed intervals. -/
theorem closure_interior_original : closure (interior original) = Icc (2 : ℝ) 4 ∪ Icc 5 6 := by
  rw [interior_original, closure_union, closure_union,
    closure_Ioo (by norm_num : (2 : ℝ) ≠ 3), closure_Ioo (by norm_num : (3 : ℝ) ≠ 4),
    closure_Ioo (by norm_num : (5 : ℝ) ≠ 6),
    Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]

/-- Taking the interior once more leaves two open intervals. -/
theorem interior_closure_interior_original :
    interior (closure (interior original)) = Ioo (2 : ℝ) 4 ∪ Ioo 5 6 := by
  rw [closure_interior_original, interior_twoIntervals]

/-- The three closed interval components have three open interval interiors. -/
theorem interior_threeIntervals :
    interior ((Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8) =
      (Ioo 2 4 ∪ Ioo 5 6) ∪ Ioo 7 8 := by
  rw [interior_union_of_disjoint_closure]
  · rw [interior_twoIntervals, interior_Icc]
  · rw [(isClosed_Icc.union isClosed_Icc).closure_eq, isClosed_Icc.closure_eq]
    apply Set.disjoint_left.mpr
    rintro x (hx | hx) hy <;> linarith [hx.2, hy.1]

/-- The interior of the closure consists of three open intervals. -/
theorem interior_closure_original : interior (closure original) =
    (Ioo (2 : ℝ) 4 ∪ Ioo 5 6) ∪ Ioo 7 8 := by
  have hc : (FortSpaces.harmonicSet ∪ {(9 : ℝ) / 2}).Countable :=
    ((countable_range reciprocal).insert 0).union (countable_singleton _)
  have he : closure original = ((Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8) ∪
      (FortSpaces.harmonicSet ∪ {9 / 2}) := by
    rw [closure_original]
    ext x
    simp only [mem_union]
    tauto
  rw [he, interior_union_isClosed_of_interior_empty
    ((isClosed_Icc.union isClosed_Icc).union isClosed_Icc)
    (interior_eq_empty_iff_dense_compl.mpr (hc.dense_compl ℝ)), interior_threeIntervals]

/-- Closing that interior gives exactly three closed intervals. -/
theorem closure_interior_closure_original : closure (interior (closure original)) =
    (Icc (2 : ℝ) 4 ∪ Icc 5 6) ∪ Icc 7 8 := by
  rw [interior_closure_original, closure_union, closure_union,
    closure_Ioo (by norm_num : (2 : ℝ) ≠ 4), closure_Ioo (by norm_num : (5 : ℝ) ≠ 6),
    closure_Ioo (by norm_num : (7 : ℝ) ≠ 8)]

end TopologyByExample.ClosureComplementSubsets
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompleteErdosClopen
section _Consolidated_002

/-!
# A clopen obstruction in the complete Erdős-type space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped lp
namespace TopologyByExample.CompleteErdosSpace
open ErdosSpace (initialSum partial_succ partial_apply single inclusion_single)

/-- A clopen neighbourhood of zero cannot lie in the unit ball. -/
theorem not_clopen_small {U : Set CompleteErdosSpace} (hU : IsClopen U) (h0 : 0 ∈ U)
    (hb : ∀ x ∈ U, ‖inclusion x‖ < 1) : False := by
  classical
  let State (n : ℕ) := {x : U // ∀ k, n ≤ k → x.val.val k = 0}
  let pick (n : ℕ) (x : State n) := Nat.find
    (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))
  let next (n : ℕ) (x : State n) : State (n + 1) :=
    ⟨⟨append x.val.val n (pick n x) (x.property n le_rfl), Nat.find_spec
      (exists_dyadic_append hU.isOpen x.val.property n (x.property n le_rfl))⟩, by
      intro k hk
      have hkn : k ≠ n := by omega
      change x.val.val.val k +
        Pi.single (M := fun _ : ℕ ↦ ℝ) n ((1 / 2 : ℝ) ^ pick n x) k = 0
      simp [hkn, x.property k (by omega)]⟩
  let u : (n : ℕ) → State n := Nat.rec ⟨⟨0, h0⟩, fun _ _ ↦ rfl⟩ next
  let m : ℕ → ℕ := fun n ↦ pick n (u n)
  let q : ℕ → ℚ := fun n ↦ (1 / 2 : ℚ) ^ m n
  have hu : ∀ n, inclusion (u n).val.val = initialSum q n := by
    intro n
    induction n with
    | zero => simp [u]
    | succ n ih =>
      change inclusion (append (u n).val.val n (m n) ((u n).property n le_rfl)) =
        initialSum q (n + 1)
      rw [inclusion_append, ih, partial_succ]
  have hm : ∀ n, m n ≠ 0 := by
    intro n hn
    have hc : ErdosSpace.inclusion (initialSum q (n + 1)) n = 1 := by
      simp [partial_apply, q, hn]
    have hlt : ‖initialSum q (n + 1)‖ < 1 := by
      rw [← hu (n + 1)]
      exact hb _ (u (n + 1)).val.property
    have he : ‖ErdosSpace.inclusion (initialSum q (n + 1))‖ = ‖initialSum q (n + 1)‖ := by
      simpa only [dist_zero_right, ErdosSpace.inclusion_zero] using
        ErdosSpace.isometry_inclusion.dist_eq (initialSum q (n + 1)) 0
    have hnorm : 1 ≤ ‖initialSum q (n + 1)‖ := by
      rw [← he]
      have h := lp.norm_apply_le_norm (p := 2) (by norm_num)
        (ErdosSpace.inclusion (initialSum q (n + 1))) n
      rw [hc, norm_one] at h
      exact h
    exact (not_lt_of_ge hnorm) hlt
  have hout : ∀ n, initialSum q n + single n (2 * q n) ∈ inclusion '' Uᶜ := by
    intro n
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (hm n)
    have hp : (1 / 2 : ℚ) ^ k = 2 * q n := by
      dsimp [q]
      rw [hk, pow_succ]
      ring
    have hf := Nat.find_min
      (exists_dyadic_append hU.isOpen (u n).val.property n ((u n).property n le_rfl))
      (show k < pick n (u n) by change k < m n; omega)
    refine ⟨append (u n).val.val n k ((u n).property n le_rfl), hf, ?_⟩
    rw [inclusion_append, hu, hp]
  obtain ⟨x, _, hlim⟩ := ErdosSpace.exists_limit_of_bounded_partial q 1
    (fun n ↦ (hu n ▸ hb (u n).val.val (u n).val.property).le)
  have hx : x ∈ inclusion '' U :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap U hU.isClosed).mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ ⟨(u n).val.val, (u n).val.property, hu n⟩)
  have hshift : Tendsto (fun n ↦ initialSum q (n + 1)) atTop (𝓝 x) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hterm : Tendsto (fun n ↦ single n (q n)) atTop (𝓝 0) := by
    simpa only [partial_succ, add_sub_cancel_left, sub_self] using hshift.sub hlim
  have hlim' : Tendsto (fun n ↦ initialSum q n + single n (2 * q n)) atTop (𝓝 x) := by
    have he : ∀ n, initialSum q n + single n (2 * q n) =
        initialSum q (n + 1) + single n (q n) := by
      intro n
      rw [two_mul, ErdosSpace.single_add, partial_succ, add_assoc]
    simpa only [he, add_zero] using hshift.add hterm
  have hx' : x ∈ inclusion '' Uᶜ :=
    (isometry_inclusion.isClosedEmbedding.isClosedMap Uᶜ hU.compl.isClosed).mem_of_tendsto
      hlim' (Eventually.of_forall hout)
  obtain ⟨y, hy, hye⟩ := hx
  obtain ⟨z, hz, hze⟩ := hx'
  exact hz (isometry_inclusion.injective (hye.trans hze.symm) ▸ hy)

/-- The complete Erdős-type space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace CompleteErdosSpace := by
  intro h
  obtain ⟨U, hU, h0, hsub⟩ := exists_isClopen_mem_of_isOpen Metric.isOpen_ball
    (Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1) :
      (0 : CompleteErdosSpace) ∈ Metric.ball 0 1)
  apply not_clopen_small hU h0
  intro x hx
  have hd := hsub hx
  change dist x 0 < 1 at hd
  simpa only [← isometry_inclusion.dist_eq x 0, inclusion_zero, dist_zero_right] using hd

end TopologyByExample.CompleteErdosSpace
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.IrrationalCoordinateCategory
section _Consolidated_003

/-!
# Compactness and category of the irrational-coordinate plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.IrrationalCoordinatePlane

/-- The irrational-coordinate plane is dense in the real plane. -/
theorem dense_set : Dense irrationalCoordinateSet := by
  have h : Dense ({x : ℝ | Irrational x} ×ˢ (univ : Set ℝ)) :=
    dense_irrational.prod dense_univ
  have hsub : ({x : ℝ | Irrational x} ×ˢ (univ : Set ℝ)) ⊆ irrationalCoordinateSet := by
    intro p hp
    exact Or.inl hp.1
  exact Dense.mono hsub h

/-- The rational pairs are also dense in the real plane. -/
theorem dense_compl : Dense irrationalCoordinateSetᶜ := by
  apply (Rat.denseRange_cast.prodMap Rat.denseRange_cast).mono
  rintro p ⟨⟨a, b⟩, rfl⟩ hp
  rcases hp with hp | hp
  · exact a.not_irrational hp
  · exact b.not_irrational hp

/-- No compact subset contains a neighbourhood of any point. -/
theorem not_mem_nhds_of_isCompact {K : Set IrrationalCoordinatePlane}
    (hK : IsCompact K) (x : IrrationalCoordinatePlane) : K ∉ 𝓝 x := by
  intro hx
  obtain ⟨t, ht, htK⟩ := (mem_nhds_subtype _ _ _).mp hx
  obtain ⟨U, hUt, hU, hxU⟩ := mem_nhds_iff.mp ht
  have hc : IsClosed (Subtype.val '' K : Set (ℝ × ℝ)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hsub : U ⊆ Subtype.val '' K := by
    calc
      U ⊆ closure (U ∩ irrationalCoordinateSet) := dense_set.open_subset_closure_inter hU
      _ ⊆ Subtype.val '' K := closure_minimal (fun y hy ↦
        ⟨⟨y, hy.2⟩, htK (hUt hy.1), rfl⟩) hc
  obtain ⟨y, hyU, hyC⟩ := dense_compl.inter_open_nonempty U hU ⟨x.val, hxU⟩
  obtain ⟨z, _, hz⟩ := hsub hyU
  exact hyC (hz ▸ z.property)

/-- Every compact subset has empty interior. -/
theorem interior_compact_eq_empty {K : Set IrrationalCoordinatePlane} (hK : IsCompact K) :
    interior K = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  exact not_mem_nhds_of_isCompact hK x (mem_interior_iff_mem_nhds.mp hx)

/-- The space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace IrrationalCoordinatePlane := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty IrrationalCoordinatePlane)
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  exact not_mem_nhds_of_isCompact hK x hx

/-- The space is of second category. -/
theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set IrrationalCoordinatePlane) :=
  not_isMeagre_of_isOpen isOpen_univ univ_nonempty

/-- The space is not a countable union of compact subsets. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace IrrationalCoordinatePlane := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering
    (X := IrrationalCoordinatePlane)
  apply not_isMeagre_univ
  rw [← hcover]
  apply isMeagre_iUnion
  intro n
  apply IsNowhereDense.isMeagre
  change interior (closure (K n)) = ∅
  rw [(hK n).isClosed.closure_eq]
  exact interior_compact_eq_empty (hK n)

end TopologyByExample.IrrationalCoordinatePlane
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.LambdaNaturalGDelta
section _Consolidated_004

/-!
# The open real subspace and the natural-number Gδ in Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample.GillmanJerisonLambda

/-- A dense embedded real line is open in any Hausdorff space. -/
theorem isOpen_range_of_real_embedding {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {e : ℝ → Y} (he : IsEmbedding e) (hd : DenseRange e) : IsOpen (range e) := by
  apply isOpen_iff_mem_nhds.2
  rintro _ ⟨x, rfl⟩
  obtain ⟨V, hV, htrace⟩ := he.isInducing.isOpen_iff.1
    (isOpen_Ioo : IsOpen (Ioo (x - 1) (x + 1)))
  let K := e '' Icc (x - 1) (x + 1)
  have hK : IsClosed K := (isCompact_Icc.image he.continuous).isClosed
  have hcover : ∀ p ∈ V, p ∈ K := by
    intro p hp
    have hclosed : IsClosed {p | p ∈ V → p ∈ K} := by
      convert hV.isClosed_compl.union hK using 1
      ext z
      simp only [mem_ofPred_eq, mem_union, mem_compl_iff, imp_iff_not_or]
    have hbase (y : ℝ) : e y ∈ V → e y ∈ K := by
      intro hy
      have hy' : y ∈ e ⁻¹' V := hy
      rw [htrace] at hy'
      exact ⟨y, ⟨hy'.1.le, hy'.2.le⟩, rfl⟩
    have hwhole : p ∈ V → p ∈ K := hd.induction_on p hclosed hbase
    exact hwhole hp
  have hx : e x ∈ V := by
    have h : x ∈ Ioo (x - 1) (x + 1) := ⟨by linarith, by linarith⟩
    change x ∈ e ⁻¹' V
    rwa [htrace]
  exact Filter.mem_of_superset (hV.mem_nhds hx) (fun p hp ↦
    let ⟨y, _, he⟩ := hcover p hp
    ⟨y, he⟩)

/-- The dense real subspace of Λ is open. -/
theorem isOpen_range_real : IsOpen (range real) :=
  isOpen_range_of_real_embedding isEmbedding_real denseRange_real

/-- The real inclusion is an open embedding. -/
theorem isOpenEmbedding_real : IsOpenEmbedding real := ⟨isEmbedding_real, isOpen_range_real⟩

/-- The closed natural-number subspace of Λ is a Gδ set. -/
theorem isGδ_range_natural : IsGδ (range natural) := by
  obtain ⟨U, hU, he⟩ := Nat.isClosedEmbedding_coe_real.isClosed_range.isGδ.eq_iInter_nat
  have hnat : range natural = real '' range (Nat.cast : ℕ → ℝ) := range_comp real Nat.cast
  rw [hnat, he, isEmbedding_real.injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen (fun n ↦ isOpenEmbedding_real.isOpenMap (U n) (hU n))

/-- The natural-number subspace is not a zero-set in Λ. -/
theorem not_zeroSet_range_natural :
    ¬∃ f : GillmanJerisonLambda → ℝ, Continuous f ∧ f ⁻¹' {0} = range natural := by
  rintro ⟨f, hf, hzero⟩
  let a : ℕ → I := fun n ↦ ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · apply (div_le_one (by positivity : (0 : ℝ) < n + 1)).2
      nlinarith [Nat.cast_nonneg (α := ℝ) n]⟩
  obtain ⟨h, hh, he⟩ := exists_natural_interval_extension a
  have hfzero (n : ℕ) : f (natural n) = 0 := by
    have hm : natural n ∈ f ⁻¹' {0} := hzero.symm ▸ mem_range_self n
    exact hm
  have hpos (x : GillmanJerisonLambda) : 0 < |f x| + (h x : ℝ) := by
    have hn := (h x).property.1
    have ha := abs_nonneg (f x)
    by_contra hnot
    have hsum : |f x| + (h x : ℝ) = 0 := le_antisymm (not_lt.1 hnot) (add_nonneg ha hn)
    have hfx : f x = 0 := abs_eq_zero.1 (by linarith)
    have hx : x ∈ range natural := hzero ▸ (show x ∈ f ⁻¹' {0} from hfx)
    obtain ⟨n, rfl⟩ := hx
    rw [hfzero, abs_zero, zero_add, he] at hsum
    have hp : 0 < (a n : ℝ) := by dsimp [a]; positivity
    exact hp.ne' hsum
  apply not_exists_natural_unbounded_extension
  refine ⟨fun x ↦ (|f x| + (h x : ℝ))⁻¹ - 1, ?_, ?_⟩
  · exact ((hf.abs.add (continuous_subtypeVal.comp hh)).inv₀
      (fun x ↦ (hpos x).ne')).sub continuous_const
  · intro n
    change (|f (natural n)| + (h (natural n) : ℝ))⁻¹ - 1 = n
    rw [hfzero, abs_zero, zero_add, he]
    change (1 / ((n : ℝ) + 1))⁻¹ - 1 = n
    simp

end TopologyByExample.GillmanJerisonLambda
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.NovakAccumulation
section _Consolidated_005

/-!
# Accumulation sets for the Novak recursion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.NovakAccumulation

/-- The size of beta N. -/
abbrev κ : Cardinal := 2 ^ continuum

/-- The principal ultrafilters. -/
def principals : Set (Ultrafilter ℕ) := range pure

/-- The principal ultrafilters form a countably infinite set. -/
theorem principals_countable : principals.Countable := countable_range _

/-- The principal ultrafilters are infinite. -/
theorem principals_infinite : principals.Infinite :=
  infinite_range_of_injective Ultrafilter.pure_injective

/-- The size of beta N is strictly uncountable. -/
theorem aleph0_lt_kappa : ℵ₀ < κ := aleph0_lt_continuum.trans (cantor continuum)

/-- The ambient cardinality. -/
theorem cardinal_ambient : #(Ultrafilter ℕ) = κ := by
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

/-- The countably infinite subsets considered in the source recursion. -/
def Family := {S : Set (Ultrafilter ℕ) // S.Countable ∧ S.Infinite}

/-- Eligible points avoid both the enumerated set and the principal ultrafilters. -/
def eligible (S : Family) : Set (Ultrafilter ℕ) := closure S.val \ (S.val ∪ principals)

/-- Deleting the countable forbidden set leaves the full ambient cardinality. -/
theorem cardinal_eligible (S : Family) : #(eligible S) = κ := by
  have hi : (closure S.val).Infinite := S.property.2.mono subset_closure
  have hc := NovakDisjointSupports.cardinal_infinite_closed isClosed_closure hi
  have hs : #(S.val ∪ principals : Set (Ultrafilter ℕ)) < #(closure S.val) := by
    rw [hc]
    exact (le_aleph0_iff_set_countable.mpr
      (S.property.1.union principals_countable)).trans_lt aleph0_lt_kappa
  exact (mk_sdiff_eq_left hi hs).trans hc

/-- The remainder of beta N has full cardinality. -/
theorem cardinal_remainder : #↥(principalsᶜ : Set (Ultrafilter ℕ)) = κ := by
  have hi : (univ : Set (Ultrafilter ℕ)).Infinite := by
    exact principals_infinite.mono (subset_univ _)
  have hs : #principals < #(univ : Set (Ultrafilter ℕ)) := by
    rw [mk_univ, cardinal_ambient]
    exact (le_aleph0_iff_set_countable.mpr principals_countable).trans_lt aleph0_lt_kappa
  simpa only [← compl_eq_univ_sdiff, mk_univ, cardinal_ambient] using mk_sdiff_eq_left hi hs

/-- A countable enumeration chosen for each member of the family. -/
def listing (S : Family) : ℕ → Ultrafilter ℕ :=
  (S.property.1.exists_eq_range S.property.2.nonempty).choose

/-- The listing has exactly the required range. -/
theorem range_listing (S : Family) : range (listing S) = S.val :=
  (S.property.1.exists_eq_range S.property.2.nonempty).choose_spec.symm

/-- Different subsets have different listings. -/
theorem listing_injective : Function.Injective listing := by
  intro S T h
  apply Subtype.ext
  rw [← range_listing S, ← range_listing T, h]

/-- There are at most two to the continuum many countably infinite subsets. -/
theorem cardinal_family_le : #Family ≤ κ := by
  have hc : #(ℕ → Ultrafilter ℕ) = κ := by
    rw [mk_arrow, mk_nat, cardinal_ambient, lift_id, lift_id]
    change ((2 : Cardinal) ^ continuum) ^ ℵ₀ = (2 : Cardinal) ^ continuum
    rw [← power_mul, continuum_mul_aleph0]
  exact hc ▸ mk_le_of_injective listing_injective

/-- Adjoin one nonprincipal ultrafilter to the principal set. -/
def adjoin (p : ↥(principalsᶜ : Set (Ultrafilter ℕ))) : Family :=
  ⟨insert p.val principals, principals_countable.insert _,
    principals_infinite.mono (subset_insert _ _)⟩

/-- The adjoined point can be recovered from the resulting set. -/
theorem adjoin_injective : Function.Injective adjoin := by
  intro p q h
  have he := congrArg Subtype.val h
  change insert p.val principals = insert q.val principals at he
  have hm : p.val ∈ insert q.val principals := he ▸ mem_insert _ _
  rcases hm with h | h
  · exact Subtype.ext h
  · exact False.elim (p.property h)

/-- There are exactly two to the continuum many countably infinite subsets. -/
theorem cardinal_family : #Family = κ := by
  apply le_antisymm cardinal_family_le
  rw [← cardinal_remainder]
  exact mk_le_of_injective adjoin_injective

/-- The source family enumerated once each by the initial ordinal of its cardinality. -/
def enumeration : NovakRecursion.Index κ ≃ Family :=
  (Cardinal.eq.mp ((Cardinal.mk_ord_toType κ).trans cardinal_family.symm)).some

end TopologyByExample.NovakAccumulation
end

end _Consolidated_005
