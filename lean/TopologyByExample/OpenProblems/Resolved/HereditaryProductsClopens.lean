/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.OpenProblems.Resolved.Krasinkiewicz
import Mathlib.Order.Disjointed
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic

/-!
# Clopen neighbourhoods and the product of weakly one-dimensional spaces

We construct one side of a rectangular neighbourhood as in the proof of Tomaszewski's
theorem by van Mill and Pol, *On spaces without non-trivial subcontinua and the dimension
of their products*, section 6. A countable family of clopen sets settles membership
everywhere except possibly where both factors lack small clopen neighbourhoods.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Points with a neighbourhood basis of clopen sets. -/
def good (X : Type) [TopologicalSpace X] : Set X :=
  {x | ∀ U : Set X, IsOpen U → x ∈ U → ∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ U}

/-- The condition on the exceptional set in weak dimension one. -/
def Weak (X : Type) [TopologicalSpace X] : Prop :=
  ZeroDimensionalSpace ↥(good X)ᶜ

/-- A clopen neighbourhood basis pulls back along an inducing map. -/
theorem good_of_inducing {f : X → Y} (hf : IsInducing f) {x : X} (hx : f x ∈ good Y) :
    x ∈ good X := by
  intro U hU h
  obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.1 hU
  obtain ⟨C, hC, hc, hs⟩ := hx V hV h
  exact ⟨_, hC.preimage hf.continuous, hc, preimage_mono hs⟩

/-- The subspace of good points is zero-dimensional. -/
theorem zero_good : ZeroDimensionalSpace (good X) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  exact isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hU ↦
    good_of_inducing IsInducing.subtypeVal x.property U hU hx

variable [SecondCountableTopology X]

private theorem clopen_choice {A D O : Set X} (hAD : A ⊆ D)
    (h : ∀ x ∈ D, ∃ C, IsClopen C ∧ x ∈ C ∧ (C ⊆ O ∨ Disjoint C A)) :
    ∃ W, IsOpen W ∧ A ⊆ W ∧ W ⊆ O ∧ Disjoint (frontier W) D := by
  classical
  let S : Set (Set X) := {C | IsClopen C ∧ (C ⊆ O ∨ Disjoint C A)}
  obtain ⟨T, ht, hts, he⟩ := TopologicalSpace.isOpen_sUnion_countable S fun _ hs ↦ hs.1.isOpen
  have ht' := ht.insert ∅
  have : Countable ↥(insert (∅ : Set X) T) := ht'.to_subtype
  have : Nonempty ↥(insert (∅ : Set X) T) := ⟨⟨∅, mem_insert _ _⟩⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat ↥(insert (∅ : Set X) T)
  let f (i : ℕ) := (e i).val
  have hf (i) : f i ∈ S := by
    rcases (e i).property with hi | hi
    · rw [show f i = ∅ from hi]
      exact ⟨isClopen_empty, Or.inl (empty_subset _)⟩
    · exact hts hi
  have hd (i) : IsOpen (disjointed f i) := by
    rw [disjointed_eq_inter_compl]
    exact (hf i).1.isOpen.inter ((finite_Iio i).isOpen_biInter fun j _ ↦
      (hf j).1.isClosed.isOpen_compl)
  have hc : D ⊆ ⋃ i, disjointed f i := by
    rw [iUnion_disjointed]
    intro x hx
    obtain ⟨C, hC, hxC, hCO⟩ := h x hx
    have hxT : x ∈ ⋃₀ T := he.symm ▸ mem_sUnion.2 ⟨C, ⟨hC, hCO⟩, hxC⟩
    obtain ⟨C', hC', hxC'⟩ := mem_sUnion.1 hxT
    obtain ⟨i, hi⟩ := he' ⟨C', mem_insert_of_mem _ hC'⟩
    exact mem_iUnion.2 ⟨i, by simpa [f, hi] using hxC'⟩
  let W := ⋃ i, ⋃ (_ : f i ⊆ O), disjointed f i
  have hw : IsOpen W := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hd i
  refine ⟨W, hw, fun x hx ↦ ?_, iUnion_subset fun i ↦ iUnion_subset fun hi ↦
    (disjointed_subset f i).trans hi, disjoint_left.2 fun x hx hxD ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hc (hAD hx))
    exact mem_iUnion₂.2 ⟨i, (hf i).2.resolve_right fun h' ↦
      disjoint_left.1 h' (disjointed_subset f i hi) hx, hi⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hc hxD)
    obtain ⟨z, hzi, hz⟩ := mem_closure_iff.1 hx.1 _ (hd i) hi
    obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 hz
    have : i = j := by
      by_contra hne
      exact disjoint_left.1 (disjoint_disjointed f hne) hzi hzj
    subst j
    exact hx.2 (hw.interior_eq.symm ▸ mem_iUnion₂.2 ⟨i, hj, hi⟩)

variable [MetrizableSpace X] [SecondCountableTopology Y] [MetrizableSpace Y]

private theorem good_boundary (h : Weak X) {x : X} {O : Set X} (hO : IsOpen O) (hx : x ∈ O) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ closure U ⊆ O ∧ frontier U ⊆ good X := by
  let S := (good X)ᶜ
  have : ZeroDimensionalSpace S := h
  obtain ⟨N, hN, hxN, hNO⟩ := normal_exists_closure_subset (isClosed_singleton (x := x)) hO
    (singleton_subset_iff.2 hx)
  obtain ⟨M, hM, hOM, hMN⟩ := normal_exists_closure_subset hO.isClosed_compl
    isClosed_closure.isOpen_compl (compl_subset_compl.2 hNO)
  obtain ⟨P, Q, hp, hq, hd, hP, hQ, hu⟩ :=
    PolishSpaces.exists_clopen_sep_of_zeroDimensional_lindelof
      (A := (Subtype.val : S → X) ⁻¹' closure N) (B := Subtype.val ⁻¹' closure M)
      (isClosed_closure.preimage continuous_subtypeVal)
      (isClosed_closure.preimage continuous_subtypeVal)
      ((disjoint_left.2 fun _ hn hm ↦ hMN hm hn).preimage _)
  obtain ⟨L, ⟨-, U, V, hU, hV, hd', hu', hv', he⟩, hL⟩ :=
    WobblingLines.exists_partition_extension (S := S) (P := ∅)
      isClosed_singleton hO.isClosed_compl hN hM hxN hOM subset_closure subset_closure
      (by simpa using hx)
      ⟨isClosed_empty, P, Q, hp, hq, hd, hP, hQ, by simpa using hu⟩
  refine ⟨U, hU, hu' rfl, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
  · by_contra hn
    obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hy V hV (hv' hn)
    exact disjoint_left.1 hd' hzU hzV
  by_contra hn
  apply hL (a := ⟨y, hn⟩)
  change y ∈ L
  by_contra hyL
  rcases (show y ∈ U ∪ V from he.symm ▸ hyL) with h1 | h2
  · exact hy.2 (hU.interior_eq.symm ▸ h1)
  · obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hy.1 V hV h2
    exact disjoint_left.1 hd' hzU hzV

omit [MetrizableSpace X] [MetrizableSpace Y] [SecondCountableTopology X]
    [SecondCountableTopology Y] in
private theorem boundary_union {Z : Type} [MetricSpace Z] (W : ℕ → Set (Z × Y))
    {L : Set Z} (hL : IsClosed L)
    (hs : ∀ n, W n ⊆ Metric.thickening (1 / (n + 1)) L ×ˢ univ) :
    frontier (⋃ n, W n) ⊆ L ×ˢ univ ∪ ⋃ n, frontier (W n) := by
  rintro ⟨x, y⟩ h
  by_cases hx : x ∈ L
  · exact Or.inl ⟨hx, trivial⟩
  right
  obtain ⟨ε, he, heL⟩ := Metric.isOpen_iff.1 hL.isOpen_compl x hx
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos he)
  have hc : (x, y) ∈ closure (⋃ n ∈ Iio N, W n) := by
    refine mem_closure_iff.2 fun U hU hu ↦ ?_
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab⟩ := mem_closure_iff.1 h.1 _
      (hU.inter (Metric.isOpen_ball.preimage continuous_fst))
      ⟨hu, Metric.mem_ball_self (half_pos he)⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hab
    refine ⟨(a, b), ha, mem_iUnion₂.2 ⟨n, ?_, hn⟩⟩
    rw [mem_Iio]
    by_contra! hn'
    obtain ⟨z, hz, haz⟩ := Metric.mem_thickening_iff.1 (hs n hn).1
    have hle : 1 / (n + 1 : ℝ) ≤ 1 / (N + 1) :=
      one_div_le_one_div_of_le (by positivity) (by gcongr)
    refine heL ?_ hz
    change dist a x < ε / 2 at hb
    rw [Metric.mem_ball, dist_comm]
    linarith [dist_triangle x a z, dist_comm x a]
  rw [(finite_Iio N).closure_biUnion] at hc
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.1 hc
  exact mem_iUnion.2 ⟨i, hi, fun hin ↦ h.2
    (interior_mono (subset_iUnion W i) hin)⟩

/-- A neighbourhood bounded in the first direction. On its frontier either both
coordinates are good points or neither is. The first case is relatively closed. -/
theorem exists_side (h : Weak X) {x : X} {O : Set X} (hO : IsOpen O) (hx : x ∈ O) :
    ∃ (W : Set (X × Y)) (C : Set (X × Y)), IsOpen W ∧ IsClosed C ∧
      {x} ×ˢ univ ⊆ W ∧ W ⊆ O ×ˢ univ ∧
      frontier W ∩ C ⊆ good X ×ˢ good Y ∧ frontier W \ C ⊆ (good X)ᶜ ×ˢ (good Y)ᶜ := by
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  obtain ⟨U, hu, hxu, hsub, hgood⟩ := good_boundary h hO hx
  let L := frontier U
  let r (n : ℕ) : ℝ := 1 / (n + 1)
  let B (n : ℕ) := {y : Y | ¬ ∃ C, IsClopen C ∧ y ∈ C ∧ C ⊆ Metric.ball y (r n)}
  let D := (good X ×ˢ (univ : Set Y)) ∪ (univ ×ˢ good Y)
  let N (n : ℕ) := O ∩ Metric.thickening (r n) L
  have hN (n) : L ⊆ N n :=
    subset_inter (frontier_subset_closure.trans hsub)
      (Metric.self_subset_thickening (by unfold r; positivity) L)
  have hw (n) : ∃ W, IsOpen W ∧ L ×ˢ B n ⊆ W ∧ W ⊆ N n ×ˢ univ ∧ Disjoint (frontier W) D := by
    refine clopen_choice (fun z hz ↦ Or.inl ⟨hgood hz.1, trivial⟩) ?_
    rintro ⟨a, b⟩ (⟨ha, -⟩ | ⟨-, hb⟩)
    · by_cases haL : a ∈ L
      · obtain ⟨C, hc, hac, hs⟩ := ha (N n) (hO.inter Metric.isOpen_thickening) (hN n haL)
        exact ⟨_, hc.preimage continuous_fst, hac, Or.inl fun _ h' ↦ ⟨hs h', trivial⟩⟩
      · obtain ⟨C, hc, hac, hs⟩ := ha Lᶜ isClosed_frontier.isOpen_compl haL
        exact ⟨_, hc.preimage continuous_fst, hac, Or.inr
          (disjoint_left.2 fun _ h' hz ↦ hs h' hz.1)⟩
    · obtain ⟨C, hc, hbc, hs⟩ := hb _ Metric.isOpen_ball
        (Metric.mem_ball_self (show 0 < r n / 2 by unfold r; positivity))
      refine ⟨_, hc.preimage continuous_snd, hbc, Or.inr (disjoint_left.2 fun z h' hz ↦
        hz.2 ⟨C, hc, h', fun w hw ↦ ?_⟩)⟩
      have h1 := Metric.mem_ball.1 (hs hw)
      have h2 : dist z.2 b < r n / 2 := hs h'
      rw [Metric.mem_ball]
      linarith [dist_triangle w b z.2, dist_comm b z.2]
  choose V hv hlv hvs hd using hw
  let W := U ×ˢ (univ : Set Y) ∪ ⋃ n, V n
  have hW : IsOpen W := (hu.prod isOpen_univ).union (isOpen_iUnion hv)
  refine ⟨W, L ×ˢ univ, hW, isClosed_frontier.prod isClosed_univ,
    fun z hz ↦ Or.inl ⟨(show z.1 = x from hz.1).symm ▸ hxu, trivial⟩,
    union_subset (prod_mono (subset_closure.trans hsub) Subset.rfl)
      (iUnion_subset fun n ↦ (hvs n).trans (prod_mono inter_subset_left Subset.rfl)),
    fun z hz ↦ ⟨hgood hz.2.1, ?_⟩, fun z hz ↦ ?_⟩
  · intro P hp hzp
    obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.1 hp _ hzp
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
    by_contra hc
    have hb : z.2 ∈ B n := fun ⟨C, hC, hzc, hcs⟩ ↦
      hc ⟨C, hC, hzc, hcs.trans ((Metric.ball_subset_ball hn.le).trans hs)⟩
    exact disjoint_left.1 (disjoint_frontier_iff_isOpen.2 hW) hz.1
      (Or.inr (mem_iUnion.2 ⟨n, hlv n ⟨hz.2.1, hb⟩⟩))
  · have hf := frontier_union_subset _ _ hz.1
    rw [frontier_prod_univ_eq] at hf
    have hh := boundary_union V (L := L) isClosed_frontier
      (fun n ↦ (hvs n).trans (prod_mono inter_subset_right Subset.rfl))
      (hf.resolve_left fun h ↦ hz.2 h.1).2
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hh.resolve_left hz.2)
    exact ⟨fun h' ↦ disjoint_left.1 (hd n) hn (Or.inl ⟨h', trivial⟩),
      fun h' ↦ disjoint_left.1 (hd n) hn (Or.inr ⟨trivial, h'⟩)⟩

end TopologyByExample.OpenProblems.Resolved.UnionProduct
