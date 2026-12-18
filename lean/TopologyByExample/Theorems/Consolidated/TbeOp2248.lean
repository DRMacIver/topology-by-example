/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Tactic.Basify
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp2248`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2248/LocalComplete.lean
section _Consolidated_001

/-!
# The nowhere completely metrizable part

Complete metrizability is local among metrizable spaces. Removing the largest open
completely metrizable subspace leaves a closed set with no completely metrizable
nonempty relatively open subset.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace Function UniformSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private theorem gdelta_local {X ι : Type*} [MetricSpace X] (s : Set X) (U : ι → Set X)
    (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (hs : ∀ i, IsGδ (s ∩ U i)) :
    IsGδ s := by
  classical
  obtain ⟨V, hV, hVc, hf, hVU⟩ := precise_refinement U hU hc
  have h (i : ι) : IsGδ ((V i)ᶜ ∪ (s ∩ U i)) :=
    ((hV i).isClosed_compl.isGδ).union (hs i)
  choose O hO hEq using fun i => (h i).eq_iInter_nat
  have hsmall (i : ι) (n : ℕ) : (O i n)ᶜ ⊆ V i := by
    intro z hz
    by_contra hn
    have hz' : z ∈ (V i)ᶜ ∪ (s ∩ U i) := Or.inl hn
    exact hz (mem_iInter.1 (hEq i ▸ hz') n)
  have ho (n : ℕ) : IsOpen (⋂ i, O i n) := by
    rw [← isClosed_compl_iff, compl_iInter]
    exact (hf.subset fun i => hsmall i n).isClosed_iUnion fun i => (hO i n).isClosed_compl
  convert IsGδ.iInter_of_isOpen ho using 1
  rw [iInter_comm]
  simp_rw [← hEq]
  ext z
  constructor
  · intro hz
    exact mem_iInter.2 fun i => by
      by_cases hv : z ∈ V i
      · exact Or.inr ⟨hz, hVU i hv⟩
      · exact Or.inl hv
  · intro hz
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hVc z
    exact ((mem_iInter.1 hz i).resolve_left fun hn => hn hi).1

private theorem completely_metrizable_of_open_cover {X ι : Type*} [MetricSpace X]
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hs : ∀ i, IsCompletelyMetrizableSpace (U i)) : IsCompletelyMetrizableSpace X := by
  classical
  let e : X → Completion X := (↑)
  have he : IsEmbedding e := (Completion.isUniformEmbedding_coe X).isEmbedding
  choose V hV heq using fun i => he.isInducing.isOpen_iff.1 (hU i)
  let W := ⋃ i, V i
  have hW : IsOpen W := isOpen_iUnion hV
  have heW (x : X) : e x ∈ W := by
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hc x
    exact mem_iUnion.2 ⟨i, show x ∈ e ⁻¹' V i from (heq i).symm ▸ hi⟩
  let g : X → W := fun x => ⟨e x, heW x⟩
  have hg : IsEmbedding g := he.codRestrict W heW
  have hWc : IsCompletelyMetrizableSpace W := hW.isCompletelyMetrizableSpace
  let T (i : ι) := ((↑) : W → Completion X) ⁻¹' V i
  have hT (i : ι) : IsOpen (T i) := (hV i).preimage continuous_subtypeVal
  have hTc : ⋃ i, T i = univ :=
    iUnion_eq_univ_iff.2 fun x => by
      obtain ⟨i, hi⟩ := mem_iUnion.1 x.property
      exact ⟨i, hi⟩
  have hG (i : ι) : IsGδ (range g ∩ T i) := by
    have := hs i
    have hgi := hg.comp (IsEmbedding.subtypeVal (p := (· ∈ U i)))
    convert isGδ_range_of_isEmbedding hgi using 1
    rw [range_comp, Subtype.range_coe]
    ext z
    constructor
    · rintro ⟨⟨x, rfl⟩, hx⟩
      exact ⟨x, heq i ▸ hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨_, rfl⟩, show x ∈ e ⁻¹' V i from (heq i).symm ▸ hx⟩
  have := (gdelta_local _ T hT hTc hG).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff hg.toHomeomorph).2 this

private theorem good_union {X ι : Type*} [MetricSpace X] (U : ι → Set X)
    (hU : ∀ i, IsOpen (U i)) (hs : ∀ i, IsCompletelyMetrizableSpace (U i)) :
    IsCompletelyMetrizableSpace (⋃ i, U i : Set X) := by
  let W := ⋃ i, U i
  let T (i : ι) := ((↑) : W → X) ⁻¹' U i
  apply completely_metrizable_of_open_cover T (fun i => (hU i).preimage continuous_subtypeVal)
    (iUnion_eq_univ_iff.2 fun x => by
      obtain ⟨i, hi⟩ := mem_iUnion.1 x.property
      exact ⟨i, hi⟩)
  intro i
  have := hs i
  let e : T i ≃ₜ U i :=
    { toFun x := ⟨x.val.val, x.property⟩
      invFun x := ⟨⟨x.val, mem_iUnion.2 ⟨i, x.property⟩⟩, x.property⟩
      left_inv _ := rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
  exact (Homeomorph.isCompletelyMetrizableSpace_iff e).2 this

/-- An incompletely metrizable space contains a nonempty closed subspace in which
every nonempty relatively open set fails to be completely metrizable. -/
theorem exists_bad_core {X : Type*} [MetricSpace X] (h : ¬ IsCompletelyMetrizableSpace X) :
    ∃ B : Set X, IsClosed B ∧ B.Nonempty ∧
      ∀ U : Set B, IsOpen U → U.Nonempty → ¬ IsCompletelyMetrizableSpace U := by
  classical
  let I := {U : Set X // IsOpen U ∧ IsCompletelyMetrizableSpace U}
  let G := ⋃ i : I, i.val
  have hG : IsOpen G := isOpen_iUnion fun i => i.property.1
  have hGc : IsCompletelyMetrizableSpace G :=
    good_union Subtype.val (fun (i : I) => i.property.1) fun i => i.property.2
  have hmax (V : Set X) (hV : IsOpen V) (hVc : IsCompletelyMetrizableSpace V) : V ⊆ G :=
    fun _ hx => mem_iUnion.2 ⟨⟨V, hV, hVc⟩, hx⟩
  refine ⟨Gᶜ, hG.isClosed_compl, ?_, ?_⟩
  · by_contra! hn
    have hu : G = univ := compl_empty_iff.1 hn
    exact h ((Homeomorph.isCompletelyMetrizableSpace_iff (Homeomorph.Set.univ X).symm).2
      (hu ▸ hGc))
  intro U hU hne hc
  obtain ⟨O, hO, heq⟩ := isOpen_induced_iff.1 hU
  have hm (x : ↥(Gᶜ : Set X)) : x ∈ U ↔ x.val ∈ O := by rw [← heq]; rfl
  let V := G ∪ O
  have hV : IsOpen V := hG.union hO
  let e : X → Completion X := (↑)
  have he : IsEmbedding e := (Completion.isUniformEmbedding_coe X).isEmbedding
  have h1 := isGδ_range_of_isEmbedding (he.comp (IsEmbedding.subtypeVal (p := (· ∈ G))))
  have h2 := isGδ_range_of_isEmbedding
    (he.comp (IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal (p := (· ∈ U)))))
  have hVV : range (e ∘ ((↑) : G → X)) ∪
      range (e ∘ ((↑) : ↥(Gᶜ : Set X) → X) ∘ ((↑) : U → ↥(Gᶜ : Set X))) = e '' V := by
    ext y
    constructor
    · rintro (⟨x, rfl⟩ | ⟨x, rfl⟩)
      · exact ⟨_, Or.inl x.property, rfl⟩
      · exact ⟨_, Or.inr ((hm _).1 x.property), rfl⟩
    · rintro ⟨x, hx, rfl⟩
      by_cases hxG : x ∈ G
      · exact Or.inl ⟨⟨x, hxG⟩, rfl⟩
      · exact Or.inr ⟨⟨⟨x, hxG⟩, (hm ⟨x, hxG⟩).2 (hx.resolve_left hxG)⟩, rfl⟩
  have hg : IsGδ (e '' V) := hVV ▸ (h1.union h2)
  have hg' : IsGδ (range (e ∘ ((↑) : V → X))) := by simpa [range_comp] using hg
  have := hg'.isCompletelyMetrizableSpace
  have hcV := (Homeomorph.isCompletelyMetrizableSpace_iff
    (he.comp (IsEmbedding.subtypeVal (p := (· ∈ V)))).toHomeomorph).2 this
  obtain ⟨x, hx⟩ := hne
  exact x.property (hmax _ hV hcV (Or.inr ((hm _).1 hx)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_001

-- Source: TbeOp2248/LocalNets.lean
section _Consolidated_002

/-!
# Locally finite families in a metric space

Small-mesh locally finite refinements provide a sequence of closed discrete sets dense
in any given subset. Noncompact closed sets support infinite locally finite families of
nonempty open neighborhoods.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace Function Filter Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-- A locally finite union of closed discrete sets is closed and discrete. -/
theorem closed_discrete_union {X ι : Type*} [TopologicalSpace X] {D : ι → Set X}
    (h : LocallyFinite D) (hc : ∀ i, IsClosed (D i)) (hd : ∀ i, IsDiscrete (D i)) :
    IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) := by
  refine ⟨h.isClosed_iUnion hc, isDiscrete_iff_forall_mem_exists_isClosed.2 ?_⟩
  intro S hS
  refine ⟨S, ?_, inter_eq_left.2 hS⟩
  have he : S = ⋃ i, S ∩ D i := by rw [← inter_iUnion, inter_eq_left.2 hS]
  rw [he]
  exact (h.subset fun _ => inter_subset_right).isClosed_iUnion fun i =>
    isClosed_of_subset_discrete_closed inter_subset_right (hd i) (hc i)

private theorem exists_net {X : Type*} [MetricSpace X] (s : Set X) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : Set X, d ⊆ s ∧ IsClosed d ∧ IsDiscrete d ∧ ∀ x ∈ s, ∃ y ∈ d, dist x y < ε := by
  classical
  obtain ⟨V, _, hcov, hf, hsub⟩ := precise_refinement (fun x : X => ball x (ε / 2))
    (fun _ => isOpen_ball) (iUnion_eq_univ_iff.2 fun x => ⟨x, mem_ball_self (by positivity)⟩)
  let I := {x : X // (V x ∩ s).Nonempty}
  let f (i : I) := i.property.choose
  have hmem (i : I) : f i ∈ V i.val ∩ s := i.property.choose_spec
  have hlf : LocallyFinite (fun i : I => ({f i} : Set X)) :=
    (hf.comp_injective (g := ((↑) : I → X)) Subtype.val_injective).subset
      fun i => singleton_subset_iff.2 (hmem i).1
  have hcd := closed_discrete_union hlf (fun _ => isClosed_singleton)
    (fun _ => subsingleton_singleton.isDiscrete)
  rw [iUnion_singleton_eq_range] at hcd
  refine ⟨range f, range_subset_iff.2 fun i => (hmem i).2, hcd.1, hcd.2, ?_⟩
  intro x hx
  obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.1 hcov x
  let i : I := ⟨a, x, ha, hx⟩
  refine ⟨f i, mem_range_self _, ?_⟩
  have h1 := mem_ball.1 (hsub a ha)
  have h2 := mem_ball.1 (hsub a (hmem i).1)
  linarith [dist_triangle_right x (f i) a]

/-- A countable union of closed discrete subsets of any set is dense in it. The sets are
closed and discrete in the ambient metric space. -/
theorem exists_dense_nets {X : Type*} [MetricSpace X] (s : Set X) :
    ∃ D : ℕ → Set X, (∀ n, D n ⊆ s ∧ IsClosed (D n) ∧ IsDiscrete (D n)) ∧
      s ⊆ closure (⋃ n, D n) := by
  choose D hD hc hd hnet using fun n : ℕ =>
    exists_net s (show 0 < 1 / (n + 1 : ℝ) by positivity)
  refine ⟨D, fun n => ⟨hD n, hc n, hd n⟩, fun x hx => Metric.mem_closure_iff.2 ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨z, hz, hz'⟩ := hnet n x hx
  exact ⟨z, mem_iUnion.2 ⟨n, hz⟩, hz'.trans hn⟩

/-- Inside an open neighborhood of a closed noncompact subset of a metric space there
are countably infinitely many locally finite, nonempty open sets. -/
theorem exists_probe_regions {X : Type*} [MetricSpace X] {F W : Set X} (hF : IsClosed F)
    (hn : ¬ IsCompact F) (hW : IsOpen W) (hFW : F ⊆ W) :
    ∃ V : ℕ → Set X, LocallyFinite V ∧ ∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ W := by
  classical
  rw [isCompact_iff_finite_subcover] at hn
  push Not at hn
  obtain ⟨ι, U, hU, hcov, hno⟩ := hn
  obtain ⟨V, hV, hVc, hVf, hVU⟩ := precise_refinement_set hF (fun i => U i ∩ W)
    (fun i => (hU i).inter hW) (by simpa [← iUnion_inter] using subset_inter hcov hFW)
  let I := {i : ι // (V i).Nonempty}
  have hI : Infinite I := by
    by_contra! hn
    have := Fintype.ofFinite I
    obtain ⟨x, hx, hx'⟩ := not_subset.1 (hno (Finset.univ.image ((↑) : I → ι)))
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hVc hx)
    let j : I := ⟨i, x, hi⟩
    exact hx' (mem_iUnion₂.2 ⟨i, Finset.mem_image.2 ⟨j, Finset.mem_univ _, rfl⟩, (hVU i hi).1⟩)
  let e : ℕ ↪ I := Infinite.natEmbedding I
  exact ⟨fun n => V (e n).val,
    hVf.comp_injective (Subtype.val_injective.comp e.injective),
    fun n => ⟨hV _, (e n).property, (hVU _).trans inter_subset_right⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_002

-- Source: TbeOp2248/LocalSize.lean
section _Consolidated_003

/-!
# Sizing a closed discrete probe set

Suppose every somewhere dense set has cardinal at least κ. A region supporting an
infinite locally finite sequence of nonempty open subsets contains a closed discrete
set of cardinal at least κ. Nets in the individual open sets suffice even at cardinals
of countable cofinality.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Cardinal Set Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private theorem union_size_le {X : Type} (A : ℕ → Set X) {μ : Cardinal} (hμ : ℵ₀ ≤ μ)
    (h : ∀ i, #(A i) ≤ μ) : #(⋃ i, A i) ≤ μ := by
  calc
    #(⋃ i, A i) ≤ #ℕ * ⨆ i, #(A i) := mk_iUnion_le _
    _ ≤ ℵ₀ * μ := by rw [mk_nat]; exact mul_le_mul' le_rfl (ciSup_le' h)
    _ = μ := aleph0_mul_eq hμ

/-- A countable locally finite sequence of open sets in a region provides a closed
discrete set as large as the minimum cardinality of a somewhere dense subset. -/
theorem exists_large_probe {X : Type} [MetricSpace X] (κ : Cardinal)
    (hκ : ∀ S : Set X, (interior (closure S)).Nonempty → κ ≤ #S)
    (W : Set X) (V : ℕ → Set X) (hlf : LocallyFinite V)
    (hV : ∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ W) :
    ∃ P : Set X, P ⊆ W ∧ IsClosed P ∧ IsDiscrete P ∧ κ ≤ #P := by
  classical
  choose p hp using fun n => (hV n).2.1
  have hsing : LocallyFinite (fun n => ({p n} : Set X)) :=
    hlf.subset fun n => singleton_subset_iff.2 (hp n)
  have hcd := closed_discrete_union hsing (fun _ => isClosed_singleton)
    fun _ => subsingleton_singleton.isDiscrete
  rw [iUnion_singleton_eq_range] at hcd
  have hpinf : (range p).Infinite := by
    intro hf
    have h := hf.preimage' (f := p) (fun x _ =>
      (hlf.point_finite x).subset fun n (hn : p n = x) => hn ▸ hp n)
    exact infinite_univ (α := ℕ) (by simpa using h)
  by_cases hsmall : κ ≤ ℵ₀
  · have := hpinf.to_subtype
    exact ⟨_, range_subset_iff.2 fun n => (hV n).2.2 (hp n), hcd.1, hcd.2,
      hsmall.trans (aleph0_le_mk _)⟩
  have hk : ℵ₀ < κ := lt_of_not_ge hsmall
  by_contra! hnone
  choose N hN hcover using fun n => exists_dense_nets (V n)
  have hmin (n : ℕ) : κ ≤ #(⋃ j, N n j) := hκ _ ((hV n).2.1.mono
    ((hV n).1.subset_interior_iff.2 (hcover n)))
  have hlt (n j : ℕ) : #(N n j) < κ := hnone _ ((hN n j).1.trans (hV n).2.2)
    (hN n j).2.1 (hN n j).2.2
  have hex (n : ℕ) : ∃ j, #(N 0 n) ≤ #(N n j) := by
    by_contra! h
    let μ := max ℵ₀ (#(N 0 n))
    have hle : #(⋃ j, N n j) ≤ μ := union_size_le _ (le_max_left ..)
      fun j => (h j).le.trans (le_max_right ..)
    exact (not_lt_of_ge (hmin n)) (hle.trans_lt (max_lt hk (hlt 0 n)))
  choose j hj using hex
  let P := ⋃ n, N n (j n)
  have hfP := hlf.subset (fun n => (hN n (j n)).1)
  obtain ⟨hPc, hPd⟩ := closed_discrete_union hfP (fun n => (hN n (j n)).2.1)
    fun n => (hN n (j n)).2.2
  have hPW : P ⊆ W := iUnion_subset fun n => ((hN n (j n)).1.trans (hV n).2.2)
  have hle : #(⋃ j, N 0 j) ≤ max ℵ₀ (#P) := union_size_le _ (le_max_left ..) fun n =>
    ((hj n).trans (mk_le_mk_of_subset (subset_iUnion (fun n => N n (j n)) n))).trans
      (le_max_right ..)
  exact (not_lt_of_ge (hmin 0)) (hle.trans_lt (max_lt hk (hnone P hPW hPc hPd)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_003

-- Source: TbeOp2248/ProbeMetric.lean
section _Consolidated_004

/-!
# A compatible metric with prescribed distance probes

A closed discrete set supplies points whose large distances detect small neighborhoods of
assigned centers in a disjoint closed set. The coordinates live in a supremum-norm space;
Dugundji extension provides the continuous interpolation away from the discrete set.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Function Topology Metric BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

variable {X : Type} [old : MetricSpace X]

private def cut (x y : X) := min (dist x y) (1 / 4)

private theorem cut_triangle (x y z : X) : cut x z ≤ cut x y + cut y z := by
  dsimp [cut]
  rcases le_total (dist x y) (1 / 4) with h | h <;>
    rcases le_total (dist y z) (1 / 4) with k | k <;>
    simp only [min_eq_left h, min_eq_right h, min_eq_left k, min_eq_right k] <;>
    first | exact (min_le_left _ _).trans (dist_triangle ..)
          | linarith [min_le_right (dist x z) (1 / 4), dist_nonneg (x := x) (y := y),
              dist_nonneg (x := y) (y := z)]

private theorem continuous_cut (x : X) : Continuous (cut x) := by unfold cut; fun_prop

@[instance_reducible] private def combine {E : Type*} [MetricSpace E] (f : X → E)
    (hf : Continuous f) : MetricSpace X :=
  MetricSpace.ofDistTopology (fun x y ↦ max (cut x y) (dist (f x) (f y)))
    (fun x ↦ by norm_num [cut])
    (fun x y ↦ by simp only [cut, dist_comm x y, dist_comm (f x) (f y)])
    (fun x y z ↦ max_le
      ((cut_triangle ..).trans (add_le_add (le_max_left ..) (le_max_left ..)))
      ((dist_triangle ..).trans (add_le_add (le_max_right ..) (le_max_right ..))))
    (fun s ↦ by
      constructor
      · intro hs x hx
        obtain ⟨r, hr, hsub⟩ := isOpen_iff.mp hs x hx
        refine ⟨min r (1 / 4), lt_min hr (by norm_num), fun y hy ↦ hsub ?_⟩
        have hc := (le_max_left _ _).trans_lt hy
        change min (dist x y) (1 / 4) < min r (1 / 4) at hc
        rcases min_lt_iff.mp hc with hd | hd
        · exact mem_ball.mpr (dist_comm x y ▸ hd.trans_le (min_le_left ..))
        · exact (hd.not_ge (min_le_right ..)).elim
      · intro h
        apply isOpen_iff_mem_nhds.mpr
        intro x hx
        obtain ⟨r, hr, hsub⟩ := h x hx
        have hc : Continuous (fun y ↦ max (cut x y) (dist (f x) (f y))) :=
          (continuous_cut x).max (continuous_const.dist hf)
        apply Filter.mem_of_superset ((isOpen_lt hc continuous_const).mem_nhds (x := x) ?_) hsub
        simp [cut, hr])
    (fun x y h ↦ by
      apply dist_eq_zero.mp
      have hmin := (le_max_left _ _).trans h.le
      dsimp [cut] at hmin
      rcases min_le_iff.mp hmin with hd | hd
      · exact hd.antisymm dist_nonneg
      · norm_num at hd)

private def distances {P Y : Set X} [DiscreteTopology P] (c : P → Y) (x : X) : P →ᵇ ℝ :=
  mkOfBound ⟨fun p ↦ cut x (c p).val, continuous_of_discreteTopology⟩ 1 fun a b ↦ by
    change dist (cut x (c a).val) (cut x (c b).val) ≤ 1
    rw [Real.dist_eq, abs_le]
    have h (p : P) : cut x (c p).val ∈ Icc 0 (1 / 4) :=
      ⟨le_min dist_nonneg (by norm_num), min_le_right ..⟩
    constructor <;> linarith [(h a).1, (h a).2, (h b).1, (h b).2]

private theorem continuous_distances {P Y : Set X} [DiscreteTopology P] (c : P → Y) :
    Continuous (distances c) := by
  apply LipschitzWith.continuous (K := 1)
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [NNReal.coe_one, one_mul]
  apply (BoundedContinuousFunction.dist_le dist_nonneg).mpr
  intro p
  change dist (min (dist x (c p).val) (1 / 4)) (min (dist y (c p).val) (1 / 4)) ≤ dist x y
  rw [Real.dist_eq]
  apply (abs_min_sub_min_le_max ..).trans (max_le ?_ ?_)
  · rw [abs_le]
    constructor <;> linarith [dist_triangle x y (c p).val, dist_triangle y x (c p).val,
      dist_comm y x]
  · simp


private def peak {P : Set X} [DiscreteTopology P] (p : P) : P →ᵇ ℝ := by
  classical
  exact mkOfBound ⟨fun q ↦ if p = q then 1 else 1 / 2, continuous_of_discreteTopology⟩ 1
    fun a b ↦ by dsimp; split_ifs <;> norm_num [Real.dist_eq]

/-- Given closed disjoint target and probe sets with the latter discrete, a compatible metric
makes distance from each probe detect proximity to its assigned target. -/
theorem exists_probe_metric {P Y : Set X} (hP : IsClosed P) (hY : IsClosed Y)
    [DiscreteTopology P] (hd : Disjoint Y P) (c : P → Y) :
    ∃ m : MetricSpace X,
      m.toUniformSpace.toTopologicalSpace = old.toUniformSpace.toTopologicalSpace ∧
      (∀ (p : P) (x : X), @dist X m.toDist p x ≤
        1 - min (@dist X old.toDist x (c p).val) (1 / 4)) ∧
      ∀ (p : P) (y : Y), 1 - min (@dist X old.toDist y.val (c p).val) (1 / 4) ≤
        @dist X m.toDist p y := by
  classical
  obtain ⟨w, hwY, hwP, hw⟩ := exists_continuous_zero_one_of_isClosed hY hP hd
  obtain ⟨E, hE, he⟩ := TbeOp3116.exists_continuous_extension_of_isClosed_of_metricSpace
    hP (peak (P := P)) continuous_of_discreteTopology
  let mid : P →ᵇ ℝ := BoundedContinuousFunction.const P (1 / 2)
  let one : P →ᵇ ℝ := BoundedContinuousFunction.const P 1
  let F (x : X) := distances c x ⊔ (w x • ((E x ⊔ mid) ⊓ one))
  have hF : Continuous F := (continuous_distances c).sup
    (w.continuous.smul ((hE.sup continuous_const).inf continuous_const))
  have b (x : X) (p : P) : cut x (c p).val ∈ Icc 0 (1 / 4) :=
    ⟨le_min dist_nonneg (by norm_num), min_le_right ..⟩
  have calcF (x : X) (q : P) : F x q = max (cut x (c q).val)
      (w x * min (max (E x q) (1 / 2)) 1) := rfl
  have bounds (x : X) (q : P) : cut x (c q).val ≤ F x q ∧ F x q ≤ 1 := by
    rw [calcF]
    refine ⟨le_max_left .., max_le ((b x q).2.trans (by norm_num)) ?_⟩
    exact (mul_le_mul_of_nonneg_left (min_le_right ..) (hw x).1).trans (by simpa using (hw x).2)
  have hp (p q : P) : F p.val q = if p = q then 1 else 1 / 2 := by
    rw [calcF, he p, show w p = 1 from hwP p.property]
    change max (cut p.val (c q).val)
      (1 * min (max (if p = q then 1 else 1 / 2) (1 / 2)) 1) = _
    split_ifs <;> norm_num <;> linarith [(b p q).2]
  have hy (y : Y) (p : P) : F y.val p = cut y.val (c p).val := by
    rw [calcF, show w y = 0 from hwY y.property, zero_mul, max_eq_left (b y p).1]
  refine ⟨combine F hF, rfl, fun p x ↦ ?_, fun p y ↦ ?_⟩
  · change max (cut p.val x) (dist (F p.val) (F x)) ≤ 1 - cut x (c p).val
    have hbig : (1 / 2 : ℝ) ≤ 1 - cut x (c p).val := by linarith [(b x p).2]
    apply max_le (by linarith [show cut p.val x ≤ 1 / 4 from min_le_right ..])
    apply (BoundedContinuousFunction.dist_le (by linarith : 0 ≤ 1 - cut x (c p).val)).mpr
    intro q
    rw [Real.dist_eq, hp, abs_le]
    have hb := bounds x q
    have hpos := (b x q).1
    by_cases h : p = q
    · subst q
      simp only [ite_true]
      constructor <;> linarith
    · simp only [ite_eq_right h]
      constructor <;> linarith
  · change 1 - cut y.val (c p).val ≤ max _ (dist (F p.val) (F y.val))
    have h := dist_coe_le_dist (f := F p.val) (g := F y.val) p
    rw [Real.dist_eq, hp, hy, ite_eq_left (rfl : p = p),
      abs_of_nonneg (by linarith [(b y p).2])] at h
    exact h.trans (le_max_right ..)

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_004

-- Source: TbeOp2248/Local.lean
section _Consolidated_005

/-!
# Disjoint closed target and probes in an incompletely metrizable space

On the nowhere completely metrizable part, choose a smallest somewhere dense set.
One closed region retains a dense subset of at most this size. A disjoint region
contains a closed discrete set of at least this size.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private theorem bad_superset {B : Type} [MetricSpace B] {U T : Set B}
    (hn : ¬ IsCompletelyMetrizableSpace U) (hU : IsOpen U) (hUT : U ⊆ T) :
    ¬ IsCompletelyMetrizableSpace T := by
  intro hc
  have he : IsOpenEmbedding (inclusion hUT) :=
    .inclusion _ (hU.preimage continuous_subtypeVal)
  have := he.isOpen_range.isCompletelyMetrizableSpace
  exact hn ((Homeomorph.isCompletelyMetrizableSpace_iff he.isEmbedding.toHomeomorph).2 this)

private theorem on_core {B : Type} [MetricSpace B] [Nonempty B]
    (hbad : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ IsCompletelyMetrizableSpace U) :
    ∃ P Y : Set B, IsClosed P ∧ IsClosed Y ∧ Disjoint Y P ∧ IsDiscrete P ∧
      ¬ IsCompletelyMetrizableSpace Y ∧ ∃ c : P → Y, DenseRange c := by
  classical
  let K := {κ : Cardinal | ∃ D : Set B, (interior (closure D)).Nonempty ∧ #D = κ}
  have hK : K.Nonempty := ⟨_, univ, by simp, rfl⟩
  obtain ⟨D, hD, heq⟩ := csInf_mem hK
  let A := interior (closure D)
  obtain ⟨x, hx⟩ := hD
  have hntriv : ∃ y : B, y ≠ x := by
    by_contra! h
    have : Subsingleton B := ⟨fun a b => (h a).trans (h b).symm⟩
    exact hbad univ isOpen_univ univ_nonempty inferInstance
  obtain ⟨y, hy⟩ := hntriv
  obtain ⟨U, hxU, hU, V, hyV, hV, huv⟩ := exists_open_nhds_disjoint_closure hy.symm
  let O := U ∩ A
  have hO : IsOpen O := hU.inter isOpen_interior
  have hOne : O.Nonempty := ⟨x, hxU, hx⟩
  let S := O ∩ D
  have hOS : O ⊆ closure S := fun z hz => hO.inter_closure ⟨hz, interior_subset hz.2⟩
  let Y := closure S
  have hY : ¬ IsCompletelyMetrizableSpace Y := bad_superset (hbad O hO hOne) hO hOS
  let W := (closure U)ᶜ
  have hVW : closure V ⊆ W := huv.subset_compl_left
  have hnc : ¬ IsCompact (closure V) := by
    intro hc
    have := isCompact_iff_compactSpace.1 hc
    exact bad_superset (hbad V hV ⟨y, hyV⟩) hV subset_closure inferInstance
  obtain ⟨R, hlf, hR⟩ := exists_probe_regions isClosed_closure hnc
    isClosed_closure.isOpen_compl hVW
  obtain ⟨P, hPW, hPc, hPd, hPk⟩ := exists_large_probe (sInf K)
    (fun E hE => csInf_le' (show #E ∈ K from ⟨E, hE, rfl⟩)) W R hlf hR
  have hSY : Y ⊆ closure U := closure_mono (inter_subset_left.trans inter_subset_left)
  refine ⟨P, Y, hPc, isClosed_closure, disjoint_compl_right.mono hSY hPW, hPd, hY, ?_⟩
  have hSn : S.Nonempty := by
    by_contra! hs
    exact hOne.ne_empty (eq_empty_of_subset_empty (by simpa [hs] using hOS))
  obtain ⟨f, hf⟩ : ∃ f : P → S, Surjective f := exists_surjective_iff.2
    ⟨⟨fun _ => ⟨hSn.choose, hSn.choose_spec⟩⟩,
      (mk_le_mk_of_subset (show S ⊆ D from inter_subset_right)).trans (heq ▸ hPk)⟩
  exact ⟨inclusion subset_closure ∘ f,
    ((denseRange_inclusion_iff subset_closure).2 Subset.rfl).comp hf.denseRange
      (continuous_inclusion _)⟩

/-- Every incompletely metrizable space contains disjoint closed subsets, one still
incompletely metrizable and the other discrete with a map of dense range into the first. -/
theorem exists_probe_target {X : Type} [MetricSpace X] (h : ¬ IsCompletelyMetrizableSpace X) :
    ∃ P Y : Set X, IsClosed P ∧ IsClosed Y ∧ Disjoint Y P ∧ DiscreteTopology P ∧
      ¬ IsCompletelyMetrizableSpace Y ∧ ∃ c : P → Y, DenseRange c := by
  obtain ⟨B, hB, hBn, hb⟩ := exists_bad_core h
  have := hBn.to_subtype
  obtain ⟨P, Y, hP, hY, hd, hdisc, hn, c, hc⟩ := on_core hb
  let eP := IsEmbedding.subtypeVal.homeomorphImage P
  let eY := IsEmbedding.subtypeVal.homeomorphImage Y
  refine ⟨Subtype.val '' P, Subtype.val '' Y, hB.isClosedMap_subtypeVal _ hP,
    hB.isClosedMap_subtypeVal _ hY, disjoint_image_of_injective Subtype.val_injective hd,
    isDiscrete_iff_discreteTopology.1 (hdisc.image IsInducing.subtypeVal), ?_, eY ∘ c ∘ eP.symm, ?_⟩
  · exact fun h => hn ((Homeomorph.isCompletelyMetrizableSpace_iff eY).2 h)
  · exact eY.surjective.denseRange.comp (hc.mono (by rw [range_comp, eP.symm.surjective.range_eq,
      image_univ])) eY.continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_005
