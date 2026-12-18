/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Lemma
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
# `TopologyByExample.Theorems.Consolidated.GeneralLayer029`

DAG-level domain-clustered bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MauldinMatching.lean
section _Consolidated_001

/-!
# A Borel family of dense intersections of open sets

Use a sequence of indices in a countable basis to choose an open dense set. At every basic
open set choose a smaller basic open set, using the original one if an index is invalid.
A sequence of these choices codes a countable intersection of dense open sets. Every meagre
set misses some coded intersection. Evaluation is Borel in the point and the code.

The second ingredient is the countable chain condition for Borel sets modulo meagre sets.
Pairwise disjoint nonmeagre Borel sets agree, modulo meagre sets, with pairwise disjoint
nonempty open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.MauldinMatching

/-- The closed unit interval with its Borel structure. -/
abbrev Site := Set.Icc (0 : ℝ) 1
/-- A sequence of choices of refinements of the countable basis. -/
abbrev Code := ℕ → ℕ → ℕ

/-- Uncountably many pairwise disjoint Borel subsets of the interval cannot all be nonmeagre. -/
theorem some_meagre (F : ℝ → Set Site) (hm : ∀ i, MeasurableSet (F i))
    (hd : Pairwise (fun i j ↦ Disjoint (F i) (F j))) : ∃ i, IsMeagre (F i) := by
  classical
  by_contra! hn
  choose U hopen heq using fun i ↦ (hm i).residualEq_isOpen
  have nonempty (i : ℝ) : (U i).Nonempty := by
    by_contra! h
    have E : U i = ∅ := h
    apply hn i
    filter_upwards [heq i] with x hx
    simpa only [mem_compl_iff, E, mem_empty_iff_false, iff_false] using hx
  have disjoint : (univ : Set ℝ).PairwiseDisjoint U := by
    intro i _ j _ hij
    apply Set.disjoint_left.mpr
    intro x hi hj
    apply not_isMeagre_of_isOpen ((hopen i).inter (hopen j)) ⟨x, hi, hj⟩
    filter_upwards [heq i, heq j] with t hti htj
    exact fun ht ↦ Set.disjoint_left.mp (hd hij) (hti.mpr ht.1) (htj.mpr ht.2)
  exact Cardinal.not_countable_real (disjoint.countable_of_isOpen (fun i _ ↦ hopen i)
    (fun i _ ↦ nonempty i))

/-- A countable basis for the unit interval. -/
noncomputable def basis : ℕ → Set Site := (TopologicalSpace.exists_seq_basis Site).choose

private theorem hb : IsTopologicalBasis (range basis) :=
  (TopologicalSpace.exists_seq_basis Site).choose_spec

/-- A basic refinement indexed by `j`, with the original basic set as a fallback. -/
noncomputable def slot (i j : ℕ) : Set Site := by
  classical exact if (basis j).Nonempty ∧ basis j ⊆ basis i then basis j else basis i

private theorem slot_open (i j : ℕ) : IsOpen (slot i j) := by
  unfold slot
  split <;> exact hb.isOpen (mem_range_self _)

private theorem slot_subset (i j : ℕ) : slot i j ⊆ basis i := by
  unfold slot
  split
  · exact ‹_ ∧ _›.2
  · rfl

private theorem slot_nonempty (i j : ℕ) (h : (basis i).Nonempty) : (slot i j).Nonempty := by
  unfold slot
  split
  · exact ‹_ ∧ _›.1
  · exact h

/-- The open dense union of the selected basic refinements. -/
noncomputable def level (a : ℕ → ℕ) : Set Site := ⋃ i, slot i (a i)

private theorem level_open (a : ℕ → ℕ) : IsOpen (level a) := isOpen_iUnion fun _ ↦ slot_open _ _

private theorem level_dense (a : ℕ → ℕ) : Dense (level a) := by
  rw [dense_iff_inter_open]
  intro U hU
  rintro ⟨x, hx⟩
  obtain ⟨_, ⟨i, rfl⟩, hi, his⟩ := hb.exists_subset_of_mem_open hx hU
  obtain ⟨y, hy⟩ := slot_nonempty i (a i) ⟨x, hi⟩
  exact ⟨y, his (slot_subset _ _ hy), mem_iUnion.mpr ⟨i, hy⟩⟩

private theorem level_refines {U : Set Site} (ho : IsOpen U) (hd : Dense U) :
    ∃ a, level a ⊆ U := by
  classical
  have ex (i) : ∃ j, slot i j ⊆ U := by
    by_cases hi : (basis i).Nonempty
    · have hi' := hb.isOpen (mem_range_self i)
      obtain ⟨x, hix, hxu⟩ := hd.inter_open_nonempty _ hi' hi
      obtain ⟨_, ⟨j, rfl⟩, hj, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ basis i ∩ U from ⟨hix, hxu⟩) (hi'.inter ho)
      refine ⟨j, ?_⟩
      rw [slot, ite_eq_left ⟨⟨x, hj⟩, hs.trans inter_subset_left⟩]
      exact hs.trans inter_subset_right
    · exact ⟨i, fun _ h ↦ (hi ⟨_, slot_subset _ _ h⟩).elim⟩
  choose a ha using ex
  exact ⟨a, iUnion_subset ha⟩

/-- Each parameter codes an intersection of dense open sets. -/
noncomputable def row (a : Code) : Set Site := ⋂ n, level (a n)

/-- Every coded set is residual in the interval. -/
theorem row_residual (a : Code) : row a ∈ residual Site :=
  (countable_iInter_mem).mpr fun n ↦ residual_of_dense_open (level_open _) (level_dense (a n))

/-- Every meagre set is disjoint from some coded set. -/
theorem row_refines {S : Set Site} (hm : IsMeagre S) : ∃ a : Code, row a ⊆ Sᶜ := by
  obtain ⟨T, hT, hd, hct, hs⟩ := mem_residual_iff.mp hm
  classical
  by_cases hne : T.Nonempty
  · obtain ⟨v, rfl⟩ := hct.exists_eq_range hne
    choose a ha using fun i : ℕ ↦ level_refines (hT (v i) (mem_range_self i))
      (hd (v i) (mem_range_self i))
    refine ⟨a, fun x hx ↦ hs ?_⟩
    rw [sInter_range, mem_iInter]
    exact fun i ↦ ha i ((mem_iInter.mp hx) i)
  · have he : T = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    exact ⟨0, fun x _ ↦ hs (by simp only [he, sInter_empty, mem_univ])⟩

/-- Membership in a coded set is jointly Borel. -/
theorem row_measurable : MeasurableSet {p : Code × Site | p.2 ∈ row p.1} := by
  have E : {p : Code × Site | p.2 ∈ row p.1} =
      ⋂ n : ℕ, ⋃ i : ℕ, ⋃ j : ℕ, {p : Code × Site | p.1 n i = j} ∩
        {p : Code × Site | p.2 ∈ slot i j} := by
    ext p
    simp only [row, level, mem_iInter, mem_iUnion, mem_ofPred_eq, mem_inter_iff, exists_eq_left']
  rw [E]
  refine MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun i ↦ MeasurableSet.iUnion fun j ↦ ?_
  have H : Measurable (fun p : Code × Site ↦ p.1 n i) :=
    (measurable_pi_apply i).comp ((measurable_pi_apply n).comp measurable_fst)
  exact (H (measurableSet_singleton j)).inter (measurable_snd (slot_open i j).measurableSet)

end TopologyByExample.OpenProblems.Solutions.MauldinMatching

end

end _Consolidated_001

-- Source: Moscow/Selection.lean
section _Consolidated_002

/-!
# A countable selection lemma for compact topological groups

Let `K` be a compact topological group and `(X i)` a family of subsets of `K`, each of which is
stable under right multiplication by some `G_δ`-set `P i` containing `1`. Then countably many
of the `X i` already have the whole union `⋃ i, X i` in the closure of their union
(`exists_countable_subset_closure_iUnion`). No separation axiom is assumed.

This is closely related to the compact case of a theorem of V. V. Uspenskii (*On continuous
images of Lindelöf topological groups*, Dokl. Akad. Nauk SSSR 285 (1985), Theorem 2(1)): in a
topological group that is a Lindelöf `Σ`-space (all spaces completely regular there), every family
of `G_δ` sets has a countable subfamily whose union has the same closure. Each `X i` here is the
union of the `G_δ` sets `x * P i` with `x ∈ X i`. The lemma is used for the theorem that a
Tychonoff paratopological group with a nonempty compact subset of countable character is Moscow
(Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, 6.4.8). The argument
below is the agents' own, not Uspenskii's: it avoids quotient groups and separation axioms. It is
not claimed as new.

## Proof

A *chain* is a sequence `c j` of open symmetric neighbourhoods of `1` with
`c (j + 1) * c (j + 1) ⊆ c j`. Every sequence of open neighbourhoods of `1` contains termwise a
chain. For a chain `c`, compactness gives finitely many translates `k * c (j + 1)` covering
`K`; choosing one index `i` for each translate that meets some `X i` produces a countable set
of indices `J` such that every `a ∈ X i` has, for every `j`, a point of some `X i'` (`i' ∈ J`)
in `a * c j`.

We build chains `cⁿ` and countable sets `Jₙ` (selected for `cⁿ`) recursively, shrinking
`cⁿ⁺¹` so that `⋂ⱼ cⁿ⁺¹ j` lies in `⋂_{i ∈ Jₙ} P i`, a `G_δ`-set. Let `J = ⋃ₙ Jₙ` and
`N = ⋂ₙ ⋂ⱼ cⁿ j`; then `N` is symmetric and lies in `P i` for every `i ∈ J`. Given `a ∈ X i`
and an open `a * M ∋ a`, the open set `M * N` contains `N = ⋂ₖ closure (cᵏ k)`, so by
compactness it contains some `cᵏ k`. A selected point `a * u ∈ X i'` with `u = m * z ∈ M * N`
gives `a * m = (a * u) * z⁻¹ ∈ X i'`, a point of `⋃_{i ∈ J} X i` in `a * M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Pointwise

namespace TopologyByExample.OpenProblems.Solutions.Moscow

variable {K : Type*} [Group K] [TopologicalSpace K]

/-- A *chain* of neighbourhoods of `1`: open, symmetric, each square inside the previous term. -/
def IsNhdsChain (c : ℕ → Set K) : Prop :=
  ∀ j, IsOpen (c j) ∧ (1 : K) ∈ c j ∧ (∀ x ∈ c j, x⁻¹ ∈ c j) ∧
    ∀ a ∈ c (j + 1), ∀ b ∈ c (j + 1), a * b ∈ c j

/-- The terms of a chain decrease. -/
lemma IsNhdsChain.succ_subset {c : ℕ → Set K} (hc : IsNhdsChain c) (j : ℕ) : c (j + 1) ⊆ c j :=
  fun x hx => by simpa only [mul_one] using (hc j).2.2.2 x hx 1 (hc (j + 1)).2.1

/-- A chain is antitone. -/
lemma IsNhdsChain.antitone {c : ℕ → Set K} (hc : IsNhdsChain c) : Antitone c :=
  antitone_nat_of_succ_le hc.succ_subset

variable [IsTopologicalGroup K]

/-- The closure of a term of a chain lies in the previous term. -/
lemma IsNhdsChain.closure_succ_subset {c : ℕ → Set K} (hc : IsNhdsChain c) (j : ℕ) :
    closure (c (j + 1)) ⊆ c j := by
  intro x hx
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hx ((fun y => x⁻¹ * y) ⁻¹' c (j + 1))
    ((hc (j + 1)).1.preimage (continuous_const.mul continuous_id))
    (by simpa only [mem_preimage, inv_mul_cancel] using (hc (j + 1)).2.1)
  have := (hc j).2.2.2 y hy2 _ ((hc (j + 1)).2.2.1 _ hy1)
  simpa only [mul_inv_rev, inv_inv, mul_inv_cancel_left] using this

/-- A symmetric open neighbourhood of `1` whose products lie in a given open neighbourhood. -/
lemma exists_half {U : Set K} (hU : IsOpen U) (h1 : (1 : K) ∈ U) :
    ∃ V : Set K, IsOpen V ∧ (1 : K) ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧
      ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  refine ⟨V ∩ V⁻¹, hVo.inter hVo.inv, ⟨hV1, by simpa only [mem_inv, inv_one] using hV1⟩, ?_, ?_⟩
  · rintro x ⟨hx, hx'⟩
    exact ⟨hx', by simpa only [mem_inv, inv_inv] using hx⟩
  · rintro a ⟨ha, -⟩ b ⟨hb, -⟩
    exact hVU (Set.mul_mem_mul ha hb)

/-- Every sequence of open neighbourhoods of `1` contains, termwise, a chain. -/
lemma exists_chain_subset (O : ℕ → Set K) (hO : ∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j) :
    ∃ c : ℕ → Set K, IsNhdsChain c ∧ ∀ j, c j ⊆ O j := by
  have hstep : ∀ U : Set K, ∃ V : Set K, IsOpen U → (1 : K) ∈ U →
      IsOpen V ∧ (1 : K) ∈ V ∧ (∀ x ∈ V, x⁻¹ ∈ V) ∧ ∀ a ∈ V, ∀ b ∈ V, a * b ∈ U := fun U => by
    by_cases hU : IsOpen U ∧ (1 : K) ∈ U
    · obtain ⟨V, hV⟩ := exists_half hU.1 hU.2
      exact ⟨V, fun _ _ => hV⟩
    · exact ⟨U, fun h1 h2 => absurd ⟨h1, h2⟩ hU⟩
  choose h hh using hstep
  have hsub : ∀ U : Set K, IsOpen U → (1 : K) ∈ U → h U ⊆ U := fun U h1 h2 x hx => by
    simpa only [mul_one] using (hh U h1 h2).2.2.2 x hx 1 (hh U h1 h2).2.1
  obtain ⟨d, hd0, hd⟩ : ∃ d : ℕ → Set K, d 0 = h (O 0) ∧ ∀ j, d (j + 1) = h (d j ∩ O (j + 1)) :=
    ⟨fun n => Nat.rec (h (O 0)) (fun j U => h (U ∩ O (j + 1))) n, rfl, fun _ => rfl⟩
  have hd1 : ∀ j, IsOpen (d j) ∧ (1 : K) ∈ d j := by
    intro j
    induction j with
    | zero => rw [hd0]; exact ⟨(hh _ (hO 0).1 (hO 0).2).1, (hh _ (hO 0).1 (hO 0).2).2.1⟩
    | succ j ih =>
      have h1 := hh _ (ih.1.inter (hO (j + 1)).1) ⟨ih.2, (hO (j + 1)).2⟩
      rw [hd]; exact ⟨h1.1, h1.2.1⟩
  have hdd : ∀ j, IsOpen (d j ∩ O (j + 1)) ∧ (1 : K) ∈ d j ∩ O (j + 1) := fun j =>
    ⟨(hd1 j).1.inter (hO (j + 1)).1, ⟨(hd1 j).2, (hO (j + 1)).2⟩⟩
  refine ⟨d, fun j => ⟨(hd1 j).1, (hd1 j).2, ?_, ?_⟩, fun j => ?_⟩
  · cases j with
    | zero => rw [hd0]; exact (hh _ (hO 0).1 (hO 0).2).2.2.1
    | succ j => rw [hd]; exact (hh _ (hdd j).1 (hdd j).2).2.2.1
  · intro a ha b hb
    rw [hd] at ha hb
    exact ((hh _ (hdd j).1 (hdd j).2).2.2.2 a ha b hb).1
  · cases j with
    | zero => rw [hd0]; exact hsub _ (hO 0).1 (hO 0).2
    | succ j => rw [hd]; exact fun x hx => (hsub _ (hdd j).1 (hdd j).2 hx).2

variable [CompactSpace K]

/-- For a chain `c`, countably many indices suffice to meet every set `a * c j` with
`a ∈ X i`. -/
lemma exists_countable_select {ι : Type*} (X : ι → Set K) {c : ℕ → Set K} (hc : IsNhdsChain c) :
    ∃ J : Set ι, J.Countable ∧ ∀ i, ∀ a ∈ X i, ∀ j, ∃ i' ∈ J, ∃ u ∈ c j, a * u ∈ X i' := by
  have hcov : ∀ j, ∃ t : Finset K, univ ⊆ ⋃ k ∈ t, (fun y => k⁻¹ * y) ⁻¹' c (j + 1) :=
    fun j => isCompact_univ.elim_finite_subcover (fun k : K => (fun y => k⁻¹ * y) ⁻¹' c (j + 1))
      (fun k => (hc (j + 1)).1.preimage (continuous_const.mul continuous_id))
      (fun y _ => mem_iUnion.2 ⟨y, by simpa using (hc (j + 1)).2.1⟩)
  choose t ht using hcov
  classical
  let S : ℕ → K → Set ι := fun j k =>
    if hk : ∃ i, ∃ x ∈ X i, k⁻¹ * x ∈ c (j + 1) then {hk.choose} else ∅
  refine ⟨⋃ j, ⋃ k ∈ t j, S j k, countable_iUnion fun j => (t j).countable_toSet.biUnion
    fun k _ => ?_, ?_⟩
  · dsimp only [S]; split_ifs
    · exact countable_singleton _
    · exact countable_empty
  · intro i a ha j
    obtain ⟨k, hkt, hka⟩ := mem_iUnion₂.1 (ht j (mem_univ a))
    have hk : ∃ i, ∃ x ∈ X i, k⁻¹ * x ∈ c (j + 1) := ⟨i, a, ha, hka⟩
    obtain ⟨hx, hkx⟩ := hk.choose_spec.choose_spec
    refine ⟨hk.choose, mem_iUnion.2 ⟨j, mem_iUnion₂.2 ⟨k, hkt, ?_⟩⟩,
      a⁻¹ * hk.choose_spec.choose, ?_, by simpa only [mul_inv_cancel_left] using hx⟩
    · simp only [hk, ↓reduceDIte, mem_singleton_iff, S]
    · have := (hc j).2.2.2 _ ((hc (j + 1)).2.2.1 _ hka) _ hkx
      simpa only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using this

/-- **Countable selection in a compact group.** If each `X i` is stable under right
multiplication by a `G_δ`-set containing `1`, then countably many of the `X i` have the whole
union in the closure of their union. -/
theorem exists_countable_subset_closure_iUnion {ι : Type*} (X : ι → Set K)
    (hX : ∀ i, ∃ P : Set K, IsGδ P ∧ (1 : K) ∈ P ∧ ∀ x ∈ X i, ∀ p ∈ P, x * p ∈ X i) :
    ∃ J : Set ι, J.Countable ∧ (⋃ i, X i) ⊆ closure (⋃ i ∈ J, X i) := by
  choose P hPg hP1 hPX using hX
  -- selection, shrinking and chain operators as total functions
  have hJ : ∀ c : ℕ → Set K, ∃ J : Set ι, J.Countable ∧
      (IsNhdsChain c → ∀ i, ∀ a ∈ X i, ∀ j, ∃ i' ∈ J, ∃ u ∈ c j, a * u ∈ X i') := fun c => by
    by_cases hc : IsNhdsChain c
    · obtain ⟨J, h1, h2⟩ := exists_countable_select X hc
      exact ⟨J, h1, fun _ => h2⟩
    · exact ⟨∅, countable_empty, fun h => absurd h hc⟩
  choose Jf hJc hJs using hJ
  have hQ : ∀ J : Set ι, ∃ Q : ℕ → Set K, J.Countable →
      (∀ j, IsOpen (Q j) ∧ (1 : K) ∈ Q j) ∧ ∀ i ∈ J, ⋂ j, Q j ⊆ P i := fun J => by
    by_cases hJ : J.Countable
    · obtain ⟨Q, hQo, hQ⟩ := isGδ_iff_eq_iInter_nat.1
        (IsGδ.biInter hJ (t := fun i _ => P i) fun i _ => hPg i)
      have h1 : (1 : K) ∈ ⋂ i ∈ J, P i := mem_iInter₂.2 fun i _ => hP1 i
      rw [hQ] at h1
      refine ⟨Q, fun _ => ⟨fun j => ⟨hQo j, mem_iInter.1 h1 j⟩, fun i hi => ?_⟩⟩
      rw [← hQ]
      exact biInter_subset_of_mem hi
    · exact ⟨fun _ => univ, fun h => absurd h hJ⟩
  choose Qf hQf using hQ
  have hC : ∀ O : ℕ → Set K, ∃ c : ℕ → Set K, (∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j) →
      IsNhdsChain c ∧ ∀ j, c j ⊆ O j := fun O => by
    by_cases hO : ∀ j, IsOpen (O j) ∧ (1 : K) ∈ O j
    · obtain ⟨c, h1, h2⟩ := exists_chain_subset O hO
      exact ⟨c, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨O, fun h => absurd h hO⟩
  choose Cf hCf using hC
  -- the stages
  obtain ⟨s, hs0, hs⟩ : ∃ s : ℕ → ℕ → Set K, s 0 = Cf (fun _ => univ) ∧
      ∀ n, s (n + 1) = Cf (fun j => s n j ∩ Qf (Jf (s n)) j) :=
    ⟨fun n => Nat.rec (Cf fun _ => univ) (fun _ c => Cf fun j => c j ∩ Qf (Jf c) j) n,
      rfl, fun _ => rfl⟩
  have hchain : ∀ n, IsNhdsChain (s n) ∧
      ∀ j, s (n + 1) j ⊆ s n j ∩ Qf (Jf (s n)) j := by
    intro n
    induction n with
    | zero =>
      have h0 : IsNhdsChain (s 0) := by
        rw [hs0]; exact (hCf _ fun _ => ⟨isOpen_univ, mem_univ _⟩).1
      have hO : ∀ j, IsOpen (s 0 j ∩ Qf (Jf (s 0)) j) ∧ (1 : K) ∈ s 0 j ∩ Qf (Jf (s 0)) j :=
        fun j => ⟨(h0 j).1.inter ((hQf _ (hJc _)).1 j).1, (h0 j).2.1, ((hQf _ (hJc _)).1 j).2⟩
      exact ⟨h0, by rw [hs]; exact (hCf _ hO).2⟩
    | succ n ih =>
      have h0 : IsNhdsChain (s (n + 1)) := by
        have hO : ∀ j, IsOpen (s n j ∩ Qf (Jf (s n)) j) ∧ (1 : K) ∈ s n j ∩ Qf (Jf (s n)) j :=
          fun j => ⟨(ih.1 j).1.inter ((hQf _ (hJc _)).1 j).1, (ih.1 j).2.1,
            ((hQf _ (hJc _)).1 j).2⟩
        rw [hs]; exact (hCf _ hO).1
      have hO : ∀ j, IsOpen (s (n + 1) j ∩ Qf (Jf (s (n + 1))) j) ∧
          (1 : K) ∈ s (n + 1) j ∩ Qf (Jf (s (n + 1))) j :=
        fun j => ⟨(h0 j).1.inter ((hQf _ (hJc _)).1 j).1, (h0 j).2.1, ((hQf _ (hJc _)).1 j).2⟩
      exact ⟨h0, by rw [hs (n + 1)]; exact (hCf _ hO).2⟩
  have hmono : ∀ {n m j k : ℕ}, n ≤ m → j ≤ k → s m k ⊆ s n j := by
    intro n m j k hnm hjk
    have hn : Antitone fun n => s n j :=
      antitone_nat_of_succ_le fun n => fun x hx => ((hchain n).2 j hx).1
    exact ((hchain m).1.antitone hjk).trans (hn hnm)
  set N : Set K := ⋂ n, ⋂ j, s n j with hN
  have hNinv : ∀ z ∈ N, z⁻¹ ∈ N := fun z hz => mem_iInter₂.2 fun n j =>
    ((hchain n).1 j).2.2.1 z (mem_iInter₂.1 hz n j)
  have hNP : ∀ n, ∀ i ∈ Jf (s n), N ⊆ P i := fun n i hi z hz =>
    (hQf _ (hJc _)).2 i hi (mem_iInter.2 fun j => ((hchain n).2 j (mem_iInter₂.1 hz _ j)).2)
  refine ⟨⋃ n, Jf (s n), countable_iUnion fun n => hJc (s n), ?_⟩
  intro a ha
  obtain ⟨i, hai⟩ := mem_iUnion.1 ha
  refine mem_closure_iff.2 fun O hO haO => ?_
  set M : Set K := (fun y => a * y) ⁻¹' O with hM
  have hMo : IsOpen M := hO.preimage (continuous_const.mul continuous_id)
  have hM1 : (1 : K) ∈ M := by simpa only [hM, mem_preimage, mul_one] using haO
  -- some stage lies inside `M * N`
  obtain ⟨k, hk⟩ : ∃ k, closure (s k k) ⊆ M * N := by
    refine exists_subset_nhds_of_compactSpace (Antitone.directed_ge fun p q hpq =>
      closure_mono (hmono hpq hpq)) (fun _ => isClosed_closure)
      ((hMo.mul_right).mem_nhdsSet.2 ?_)
    intro z hz
    refine ⟨1, hM1, z, mem_iInter₂.2 fun n j => ?_, one_mul z⟩
    have hzk := mem_iInter.1 hz (max n (j + 1))
    exact (hchain n).1.closure_succ_subset j
      (closure_mono (hmono (le_max_left _ _) (le_max_right _ _)) hzk)
  obtain ⟨i', hi', u, hu, hau⟩ := hJs (s k) (hchain k).1 i a hai k
  obtain ⟨m, hm, z, hz, rfl⟩ := hk (subset_closure hu)
  refine ⟨a * m, hm, mem_iUnion₂.2 ⟨i', mem_iUnion.2 ⟨k, hi'⟩, ?_⟩⟩
  have := hPX i' _ hau z⁻¹ (hNP k i' hi' (hNinv z hz))
  simpa only [mul_assoc, mul_inv_cancel, mul_one] using this

end TopologyByExample.OpenProblems.Solutions.Moscow

end

end _Consolidated_002

-- Source: PolResidual.lean
section _Consolidated_003

/-!
# Residual avoidance of intervals in fiber images

Containing any fixed interval in a fiber image is a closed condition on continuous
maps into the unit interval when the domain and codomain of the underlying map
are compact. Testing nondegenerate intervals with rational endpoints suffices.
If maps taking only finitely many values on each fiber are dense, each of these
closed conditions is nowhere dense. The maps whose fiber images contain no
nondegenerate interval therefore form a comeagre Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolResidual

section ClosedConditions

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X]
  [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {f : X → Y}

omit [CompactSpace Y] in
private theorem isClosed_has_fiber_value (hf : Continuous f) (t : ℝ) :
    IsClosed {p : C(X, unitInterval) × Y | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})} := by
  let A : Set ((C(X, unitInterval) × Y) × X) := {p | f p.2 = p.1.2 ∧ (p.1.1 p.2 : ℝ) = t}
  have hA : IsClosed A :=
    (isClosed_eq (hf.comp continuous_snd) (continuous_snd.comp continuous_fst)).inter
      (isClosed_eq (continuous_subtypeVal.comp
        ((continuous_fst.comp continuous_fst).eval continuous_snd)) continuous_const)
  have he : {p : C(X, unitInterval) × Y | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})} =
      Prod.fst '' A := by
    ext p
    constructor
    · rintro ⟨x, hx, he⟩
      exact ⟨(p, x), ⟨hx, he⟩, rfl⟩
    · rintro ⟨⟨q, x⟩, ⟨hx, he⟩, rfl⟩
      exact ⟨x, hx, he⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace A hA

/-- The maps whose image of some fiber contains a given closed interval. -/
private def containsInterval (f : X → Y) (a b : ℝ) : Set C(X, unitInterval) :=
  {u | ∃ y : Y, Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})}

private theorem isClosed_containsInterval (hf : Continuous f) (a b : ℝ) :
    IsClosed (containsInterval f a b) := by
  let A : Set (C(X, unitInterval) × Y) :=
    ⋂ t ∈ Icc a b, {p | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})}
  have hA : IsClosed A := isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
    isClosed_has_fiber_value hf t
  have he : containsInterval f a b = Prod.fst '' A := by
    ext u
    constructor
    · rintro ⟨y, hy⟩
      exact ⟨(u, y), mem_iInter₂.mpr fun t ht ↦ hy ht, rfl⟩
    · rintro ⟨⟨v, y⟩, hv, rfl⟩
      exact ⟨y, fun _ ht ↦ mem_iInter₂.mp hv _ ht⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace A hA

private abbrev RatInterval := {p : ℚ × ℚ // p.1 < p.2}

omit [CompactSpace X] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] in
private theorem no_interval_eq_iInter (f : X → Y) :
    {u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})} =
      ⋂ p : RatInterval, (containsInterval f (p.val.1 : ℝ) (p.val.2 : ℝ))ᶜ := by
  ext u
  constructor
  · intro hu
    apply mem_iInter.mpr
    intro p
    rintro ⟨y, hy⟩
    exact hu y _ _ (Rat.cast_lt.mpr p.property) hy
  · intro hu y a b hab hsub
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨s, hrs, hsb⟩ := exists_rat_btwn hrb
    let p : RatInterval := ⟨(r, s), Rat.cast_lt.mp hrs⟩
    exact mem_iInter.mp hu p ⟨y, (Icc_subset_Icc har.le hsb.le).trans hsub⟩

/-- The maps whose fiber images contain no nondegenerate interval form a Gδ set. -/
theorem isGδ_no_interval (hf : Continuous f) :
    IsGδ {u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})} := by
  rw [no_interval_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun p ↦ (isClosed_containsInterval hf _ _).isOpen_compl

end ClosedConditions

/-- If maps taking finitely many values on each fiber are dense, then the maps whose
fiber images contain no nondegenerate interval form a comeagre set. -/
theorem comeager_no_interval {X Y : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f)
    (h : Dense {u : C(X, unitInterval) | ∀ y : Y, (u '' (f ⁻¹' {y})).Finite}) :
    IsMeagre ({u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})}ᶜ) := by
  rw [no_interval_eq_iInter, compl_iInter]
  simp only [compl_compl]
  refine isMeagre_iUnion fun p ↦ ?_
  have hc := isClosed_containsInterval hf (p.val.1 : ℝ) (p.val.2 : ℝ)
  have hd : Dense (containsInterval f (p.val.1 : ℝ) (p.val.2 : ℝ))ᶜ :=
    h.mono fun u hu ↦ by
      intro hyu
      obtain ⟨y, hy⟩ := hyu
      have hfin : ((fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})).Finite := by
        simpa only [image_image, Function.comp_def] using (hu y).image (fun t : unitInterval ↦
          (t : ℝ))
      exact (Icc_infinite (Rat.cast_lt.mpr p.property)).not_finite (hfin.subset hy)
  exact (isClosed_isNowhereDense_iff_compl.mpr ⟨hc.isOpen_compl, hd⟩).2.isMeagre

end TopologyByExample.OpenProblems.Solutions.PolResidual

end

end _Consolidated_003

-- Source: RationalInterpolation.lean
section _Consolidated_004

/-!
# Rational-preserving interpolation on two irrational inputs

Trapezoidal functions with integral slopes and rational breakpoints approximate the indicator of
a singleton. Weighting them by successive rational approximations to the desired value gives a
uniformly convergent series. At every other point the sum is finite.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Filter Finset Topology

namespace TopologyByExample.OpenProblems.Solutions.RationalInterpolation

private noncomputable def bump (a : ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  max 0 (min 1 (2 - |(n : ℝ) * t - ⌊(n : ℝ) * a⌋|))

private theorem bounds (a : ℝ) (n : ℕ) (t : ℝ) :
    0 ≤ bump a n t ∧ bump a n t ≤ 1 := by
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

private theorem bump_self (a : ℝ) (n : ℕ) : bump a n a = 1 := by
  have hl := Int.floor_le ((n : ℝ) * a)
  have hu := Int.lt_floor_add_one ((n : ℝ) * a)
  simp only [bump, abs_of_nonneg (sub_nonneg.mpr hl)]
  rw [min_eq_left (by linarith), max_eq_right (by norm_num)]

private theorem bump_rat (a : ℝ) (n : ℕ) (q : ℚ) :
    ∃ r : ℚ, bump a n q = r := by
  refine ⟨max 0 (min 1 (2 - |(n : ℚ) * q - ⌊(n : ℝ) * a⌋|)), ?_⟩
  simp only [bump, Rat.cast_max, Rat.cast_zero, Rat.cast_min, Rat.cast_one, Rat.cast_sub,
      Rat.cast_ofNat, Rat.cast_abs, Rat.cast_mul, Rat.cast_natCast, Rat.cast_intCast]

private theorem eventually_off {a t : ℝ} (ht : t ≠ a) :
    ∃ N : ℕ, ∀ n ≥ N, bump a n t = 0 := by
  have hd : 0 < |t-a| := abs_pos.mpr (sub_ne_zero.mpr ht)
  obtain ⟨N, hN⟩ := exists_nat_gt (3 / |t-a|)
  refine ⟨N, fun n hn ↦ ?_⟩
  have hprod : 3 < (n : ℝ) * |t-a| :=
    (div_lt_iff₀ hd).mp (hN.trans_le (by exact_mod_cast hn))
  have htri := abs_sub_le ((n : ℝ) * t) (⌊(n : ℝ) * a⌋ : ℝ) ((n : ℝ) * a)
  rw [← mul_sub, abs_mul, abs_of_nonneg (Nat.cast_nonneg n)] at htri
  have hl := Int.floor_le ((n : ℝ) * a)
  have hu := Int.lt_floor_add_one ((n : ℝ) * a)
  rw [abs_of_nonpos (sub_nonpos.mpr hl)] at htri
  unfold bump
  apply max_eq_left
  exact (min_le_right _ _).trans (by linarith)

private theorem one_point {a : ℝ} (ha : Irrational a) (u : ℝ) :
    ∃ f : ℝ → ℝ, Continuous f ∧ (∀ q : ℚ, ∃ r : ℚ, f q = r) ∧ f a = u := by
  let w (n : ℕ) : ℝ := (1/2 : ℝ)^n
  have pos (n : ℕ) : 0 < w n := by dsimp only [w]; positivity
  choose r low high using fun n ↦ exists_rat_btwn (sub_lt_self u (pos n))
  let c (n : ℕ) : ℚ := r (n+1) - r n
  have hw : Summable w := summable_geometric_of_norm_lt_one (by norm_num)
  have hbound (n : ℕ) : |(c n : ℝ)| ≤ w (n+1) + w n := by
    simp only [c,Rat.cast_sub,abs_le]
    constructor <;> linarith [low n, high n, low (n+1), high (n+1), pos n, pos (n+1)]
  have weight : Summable (fun n ↦ w (n+1) + w n) :=
    (hw.comp_injective (show Function.Injective (fun n : ℕ ↦ n+1) from Nat.succ_injective)).add hw
  let term (n : ℕ) (t : ℝ) := (c n : ℝ) * bump a n t
  have est (n : ℕ) (t : ℝ) : ‖term n t‖ ≤ w (n+1) + w n := by
    change ‖(c n : ℝ) * bump a n t‖ ≤ _
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (bounds a n t).1]
    exact (mul_le_of_le_one_right (abs_nonneg _) (bounds a n t).2).trans (hbound n)
  have cont (n : ℕ) : Continuous (term n) := by dsimp only [bump, term]; fun_prop
  refine ⟨fun t ↦ (r 0 : ℝ) + ∑' n, term n t,
    continuous_const.add (continuous_tsum cont weight est),
    fun q ↦ ?_, ?_⟩
  · obtain ⟨N, hN⟩ := eventually_off (ha.ne_rat q).symm
    choose v hv using fun n ↦ bump_rat a n q
    refine ⟨r 0 + ∑ n ∈ range N, c n * v n, ?_⟩
    dsimp only
    rw [tsum_eq_sum (f := fun n ↦ term n (q : ℝ)) (s := range N) (fun n hn ↦ by
      simp [term,hN n (by simpa using hn)])]
    simp only [hv, Rat.cast_add, Rat.cast_sum, Rat.cast_mul, term]
  · have hr : Tendsto (fun n ↦ (r n : ℝ)) atTop (𝓝 u) := by
      apply tendsto_of_tendsto_of_tendsto_of_le_of_le
        (g := fun n ↦ u - w n) (h := fun _ : ℕ ↦ u)
      · simpa only [sub_zero] using tendsto_const_nhds.sub hw.tendsto_atTop_zero
      · exact tendsto_const_nhds
      · exact fun n ↦ (low n).le
      · exact fun n ↦ (high n).le
    have hpartial (N : ℕ) : ∑ n ∈ range N, term n a = (r N : ℝ) - (r 0 : ℝ) := by
      simpa [term,bump_self,c] using Finset.sum_range_sub (fun n ↦ (r n : ℝ)) N
    have hs := (weight.of_norm_bounded (fun n ↦ est n a)).hasSum.tendsto_sum_nat
    simp_rw [hpartial] at hs
    have eqn := tendsto_nhds_unique hs (hr.sub_const (r 0 : ℝ))
    linarith

/-- Interpolate two prescribed values at distinct irrational points, preserving rationality
on every rational input. -/
public theorem exists_pair {a b : ℝ} (ha : Irrational a) (hb : Irrational b) (hne : a ≠ b)
    (u v : ℝ) : ∃ f : ℝ → ℝ, Continuous f ∧ (∀ q : ℚ, ∃ r : ℚ, f (q : ℝ) = (r : ℝ)) ∧
      f a = u ∧ f b = v := by
  obtain ⟨f, hf, rf, hfa⟩ := one_point ha u
  obtain ⟨g, hg, rg, hgb⟩ := one_point hb v
  obtain ⟨n, hn⟩ := eventually_off hne.symm
  obtain ⟨m, hm⟩ := eventually_off hne
  refine ⟨fun t ↦ bump a n t * f t + bump b m t * g t, ?_, fun q ↦ ?_, ?_, ?_⟩
  · unfold bump
    fun_prop
  · obtain ⟨i, hi⟩ := bump_rat a n q
    obtain ⟨j, hj⟩ := bump_rat b m q
    obtain ⟨k, hk⟩ := rf q
    obtain ⟨l, hl⟩ := rg q
    exact ⟨i*k+j*l, by simp only [hi, hk, hj, hl, Rat.cast_add, Rat.cast_mul]⟩
  · simp only [bump_self, hfa, one_mul, hm m le_rfl, zero_mul, add_zero]
  · simp only [hn n le_rfl, zero_mul, bump_self, hgb, one_mul, zero_add]

end TopologyByExample.OpenProblems.Solutions.RationalInterpolation

end _Consolidated_004

-- Source: TbeOp0920/CircleArc.lean
section _Consolidated_005

/-!
# An oriented arc in the torus

The second endpoint winds once around the circle. The first travels over a proper closed arc.
The forward differences of the endpoints stay strictly between zero and half a turn.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

/-- The first endpoint, lifted to an interval inside the open unit interval. -/
noncomputable def red (t : unitInterval) : AddCircle (1 : ℝ) := ↑(1 / 16 + 7 * t.val / 8 : ℝ)

/-- The second endpoint traverses a full turn. -/
noncomputable def blue (t : unitInterval) : AddCircle (1 : ℝ) := ↑(5 / 16 + t.val : ℝ)

/-- Continuity of the shorter coordinate arc. -/
theorem continuous_red : Continuous red := by
  unfold red
  fun_prop

/-- Continuity of the coordinate that traverses the circle. -/
theorem continuous_blue : Continuous blue := by
  unfold blue
  fun_prop

/-- The shorter coordinate arc avoids the point at the cut. -/
theorem red_ne_zero (t : unitInterval) : red t ≠ 0 := by
  have ht := t.property
  intro he
  have ha : (1 / 16 + 7 * t.val / 8 : ℝ) ∈ Ico 0 (0 + 1) := by
    constructor <;> linarith [ht.1, ht.2]
  have hz : (0 : ℝ) ∈ Ico 0 (0 + 1) := by simp only [zero_add, mem_Ico, Std.le_refl, zero_lt_one,
      and_self]
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ha hz).mp he
  linarith [ht.1]

/-- The longer coordinate visits every point of the circle. -/
theorem surjective_blue : Function.Surjective blue := by
  intro x
  let z := x - (↑(5 / 16 : ℝ) : AddCircle (1 : ℝ))
  let u := AddCircle.equivIco (1 : ℝ) 0 z
  have hu := u.property
  refine ⟨⟨u.val, hu.1, by linarith [hu.2]⟩, ?_⟩
  change (↑(5 / 16 + u.val : ℝ) : AddCircle (1 : ℝ)) = x
  rw [AddCircle.coe_add, show (↑u.val : AddCircle (1 : ℝ)) = z from AddCircle.coe_equivIco]
  dsimp only [z]
  abel

private theorem displacement (t : unitInterval) :
    blue t - red t = (↑(1 / 4 + t.val / 8 : ℝ) : AddCircle (1 : ℝ)) := by
  rw [blue, red, ← AddCircle.coe_sub]
  congr 1
  ring

private theorem displacement_sum_ne_zero (s t : unitInterval) :
    (blue s - red s) + (blue t - red t) ≠ 0 := by
  rw [displacement, displacement, ← AddCircle.coe_add]
  intro he
  have ha : (1 / 4 + s.val / 8 + (1 / 4 + t.val / 8) : ℝ) ∈ Ico 0 (0 + 1) := by
    constructor <;> linarith [s.property.1, s.property.2, t.property.1, t.property.2]
  have hz : (0 : ℝ) ∈ Ico 0 (0 + 1) := by simp only [zero_add, mem_Ico, Std.le_refl, zero_lt_one,
      and_self]
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ha hz).mp he
  linarith [s.property.1, t.property.1]

/-- Reversing either pair never gives another pair from the same arc. -/
theorem no_swap (s t : unitInterval) : ¬(red s = blue t ∧ blue s = red t) := by
  rintro ⟨hs, ht⟩
  apply displacement_sum_ne_zero s t
  rw [hs, ht]
  abel

/-- The endpoints of each pair are distinct. -/
theorem red_ne_blue (t : unitInterval) : red t ≠ blue t := fun h => no_swap t t ⟨h, h.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0920

end

end _Consolidated_005

-- Source: TbeOp1328/Example.lean
section _Consolidated_006

/-!
# Two closed convex sets in `ℝ³` whose sum admits no continuous splitting

Write points of `Fin 3 → ℝ` as `(v₀, v₁, v₂)`. Let `D₀` be the parabolic region
`v₀ + v₁² ≤ 1`, `v₁ ≥ 0` in the plane `v₂ = 0`, and `D₁` the region `v₀ + v₁² ≤ 1`, `v₁ ≤ 0`
in the plane `v₂ = 1`. Let `A` be the closed convex hull of `D₀ ∪ D₁` and `B` the vertical
unit segment over the origin; both are closed and convex.

For `s > 0` the closed half-spaces `v₀ + 2 s v₁ + s² v₂ ≤ 1 + s²` and `v₂ ≥ 0` contain
`D₀ ∪ D₁`, hence `A`, and the only points of their intersection over `(1 - s², s)` have
height `0`. Symmetrically, for `s < 0` every point of `A` over `(1 - s², s)` has height `1`.
If `a : A + B → A` were continuous with `c - a(c) ∈ B`, then at the points
`(1 - s², s, 1)` of `A + B` the third coordinate of `a` would be `0` for `s > 0` and `1` for
`s < 0`, which contradicts continuity at `(1, 0, 1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1328

/-- The parabolic region with `v₁ ≥ 0` in the plane at height `0`. -/
def D0 : Set (Fin 3 → ℝ) := {v | v 0 + v 1 ^ 2 ≤ 1 ∧ 0 ≤ v 1 ∧ v 2 = 0}

/-- The parabolic region with `v₁ ≤ 0` in the plane at height `1`. -/
def D1 : Set (Fin 3 → ℝ) := {v | v 0 + v 1 ^ 2 ≤ 1 ∧ v 1 ≤ 0 ∧ v 2 = 1}

/-- The first summand: the closed convex hull of the two parabolic regions. -/
def setA : Set (Fin 3 → ℝ) := closedConvexHull ℝ (D0 ∪ D1)

/-- The second summand: the vertical unit segment over the origin. -/
def setB : Set (Fin 3 → ℝ) := {v | v 0 = 0 ∧ v 1 = 0 ∧ 0 ≤ v 2 ∧ v 2 ≤ 1}

/-- The Minkowski sum of `setA` and `setB`. -/
def setC : Set (Fin 3 → ℝ) := {z | ∃ x ∈ setA, ∃ y ∈ setB, z = x + y}

/-- `setA` is closed. -/
theorem isClosed_setA : IsClosed setA := isClosed_closedConvexHull

/-- `setA` is convex. -/
theorem convex_setA : Convex ℝ setA := convex_closedConvexHull

/-- A closed half-space of `Fin 3 → ℝ`. -/
def halfSpace (α₀ α₁ α₂ M : ℝ) : Set (Fin 3 → ℝ) := {v | α₀ * v 0 + α₁ * v 1 + α₂ * v 2 ≤ M}

/-- Closed half-spaces are closed. -/
lemma isClosed_halfSpace (α₀ α₁ α₂ M : ℝ) : IsClosed (halfSpace α₀ α₁ α₂ M) :=
  isClosed_le (f := fun v : Fin 3 → ℝ => α₀ * v 0 + α₁ * v 1 + α₂ * v 2) (by fun_prop)
    continuous_const

/-- Closed half-spaces are convex. -/
lemma convex_halfSpace (α₀ α₁ α₂ M : ℝ) : Convex ℝ (halfSpace α₀ α₁ α₂ M) := by
  intro x hx y hy a b ha hb hab
  simp only [halfSpace, Set.mem_ofPred_eq, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hx hy ⊢
  have h1 := mul_le_mul_of_nonneg_left hx ha
  have h2 := mul_le_mul_of_nonneg_left hy hb
  have hM : M = a * M + b * M := by rw [← add_mul, hab, one_mul]
  calc _ = a * (α₀ * x 0 + α₁ * x 1 + α₂ * x 2) + b * (α₀ * y 0 + α₁ * y 1 + α₂ * y 2) := by ring
    _ ≤ M := by linarith

/-- `setB` is closed. -/
theorem isClosed_setB : IsClosed setB := by
  have : setB = halfSpace 1 0 0 0 ∩ halfSpace (-1) 0 0 0 ∩ halfSpace 0 1 0 0 ∩
      halfSpace 0 (-1) 0 0 ∩ halfSpace 0 0 (-1) 0 ∩ halfSpace 0 0 1 1 := by
    ext v; simp only [setB, halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨h0, h1, h2, h3⟩; simp [h0, h1]; constructor <;> linarith
    · intro h; simp at h; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  rw [this]
  exact (((((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)).inter
    (isClosed_halfSpace _ _ _ _)).inter (isClosed_halfSpace _ _ _ _)).inter
    (isClosed_halfSpace _ _ _ _)).inter (isClosed_halfSpace _ _ _ _)

/-- `setB` is convex. -/
theorem convex_setB : Convex ℝ setB := by
  intro x ⟨hx0, hx1, hx2, hx3⟩ y ⟨hy0, hy1, hy2, hy3⟩ a b ha hb hab
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [hx0, hx1, hy0, hy1] <;> nlinarith

/-- Face lemma, upper side: a point of `setA` over `(1 - s², s)` with `s > 0` has height `0`. -/
theorem height_eq_zero {s : ℝ} (hs : 0 < s) {x : Fin 3 → ℝ} (hx : x ∈ setA)
    (h0 : x 0 = 1 - s ^ 2) (h1 : x 1 = s) : x 2 = 0 := by
  have hsub : D0 ∪ D1 ⊆ halfSpace 1 (2 * s) (s ^ 2) (1 + s ^ 2) ∩ halfSpace 0 0 (-1) 0 := by
    rintro v (⟨v0, v1, v2⟩ | ⟨v0, v1, v2⟩) <;>
      simp only [halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq, v2] <;> constructor
    · nlinarith [sq_nonneg (v 1 - s)]
    · norm_num
    · nlinarith [sq_nonneg (v 1), mul_nonpos_of_nonneg_of_nonpos hs.le v1]
    · norm_num
  obtain ⟨hA, hB⟩ := closedConvexHull_min hsub
    ((convex_halfSpace _ _ _ _).inter (convex_halfSpace _ _ _ _))
    ((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)) hx
  simp only [halfSpace, Set.mem_ofPred_eq, h0, h1] at hA hB
  have : s ^ 2 * x 2 ≤ 0 := by nlinarith
  have hs2 : 0 < s ^ 2 := by positivity
  have : x 2 ≤ 0 := by nlinarith
  linarith

/-- Face lemma, lower side: a point of `setA` over `(1 - s², s)` with `s < 0` has height `1`. -/
theorem height_eq_one {s : ℝ} (hs : s < 0) {x : Fin 3 → ℝ} (hx : x ∈ setA)
    (h0 : x 0 = 1 - s ^ 2) (h1 : x 1 = s) : x 2 = 1 := by
  have hsub : D0 ∪ D1 ⊆ halfSpace 1 (2 * s) (-s ^ 2) 1 ∩ halfSpace 0 0 1 1 := by
    rintro v (⟨v0, v1, v2⟩ | ⟨v0, v1, v2⟩) <;>
      simp only [halfSpace, Set.mem_inter_iff, Set.mem_ofPred_eq, v2] <;> constructor
    · nlinarith [sq_nonneg (v 1), mul_nonpos_of_nonpos_of_nonneg hs.le v1]
    · norm_num
    · nlinarith [sq_nonneg (v 1 - s)]
    · norm_num
  obtain ⟨hA, hB⟩ := closedConvexHull_min hsub
    ((convex_halfSpace _ _ _ _).inter (convex_halfSpace _ _ _ _))
    ((isClosed_halfSpace _ _ _ _).inter (isClosed_halfSpace _ _ _ _)) hx
  simp only [halfSpace, Set.mem_ofPred_eq, h0, h1] at hA hB
  have : s ^ 2 * (1 - x 2) ≤ 0 := by nlinarith
  have hs2 : 0 < s ^ 2 := by nlinarith
  have : 1 - x 2 ≤ 0 := by nlinarith
  linarith

/-- The point of height `h` over the parabola at parameter `s`. -/
def pt (s h : ℝ) : Fin 3 → ℝ := ![1 - s ^ 2, s, h]

/-- For `s ≥ 0`, `pt s 1 = pt s 0 + (0, 0, 1)` lies in the sum. -/
lemma pt_mem_C_of_nonneg {s : ℝ} (hs : 0 ≤ s) : pt s 1 ∈ setC := by
  refine ⟨pt s 0, subset_closedConvexHull (Or.inl ?_), ![0, 0, 1], by simp [setB], ?_⟩
  · refine ⟨?_, ?_, ?_⟩ <;> simp [pt, hs]
  · ext i; fin_cases i <;> simp [pt]

/-- For `s ≤ 0`, `pt s 1 = pt s 1 + 0` lies in the sum. -/
lemma pt_mem_C_of_nonpos {s : ℝ} (hs : s ≤ 0) : pt s 1 ∈ setC := by
  refine ⟨pt s 1, subset_closedConvexHull (Or.inr ?_), 0, by simp [setB], by simp⟩
  refine ⟨?_, ?_, ?_⟩ <;> simp [pt, hs]

/-- The curve `s ↦ pt s 1` is continuous. -/
lemma continuous_pt : Continuous fun s => pt s 1 := by
  unfold pt; fun_prop

/-- Core lemma: no continuous `a : setC → setA` has `c - a c ∈ setB` for every `c`. -/
theorem not_exists_continuous :
    ¬ ∃ a : setC → setA, Continuous a ∧ ∀ c : setC, c.val - (a c).val ∈ setB := by
  rintro ⟨a, ha, hab⟩
  -- horizontal coordinates of `a c` agree with those of `c`
  have hor : ∀ c : setC, (a c).val 0 = c.val 0 ∧ (a c).val 1 = c.val 1 := by
    intro c; obtain ⟨h0, h1, -⟩ := hab c
    simp only [Pi.sub_apply] at h0 h1; constructor <;> linarith
  set c0 : setC := ⟨pt 0 1, pt_mem_C_of_nonneg le_rfl⟩
  have F : Continuous fun c : setC => (a c).val 2 :=
    (continuous_apply 2).comp (continuous_subtypeVal.comp ha)
  have hu : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hpos : ∀ n : ℕ, 0 < 1 / ((n : ℝ) + 1) := fun n => by positivity
  let up : ℕ → setC := fun n => ⟨pt (1 / ((n : ℝ) + 1)) 1, pt_mem_C_of_nonneg (hpos n).le⟩
  let dn : ℕ → setC := fun n => ⟨pt (-(1 / ((n : ℝ) + 1))) 1,
    pt_mem_C_of_nonpos (by linarith [hpos n])⟩
  have tup : Tendsto up atTop (𝓝 c0) := by
    rw [tendsto_subtype_rng]
    exact (continuous_pt.tendsto 0).comp hu
  have tdn : Tendsto dn atTop (𝓝 c0) := by
    rw [tendsto_subtype_rng]
    have hu' : Tendsto (fun n : ℕ => -(1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
      simpa only [one_div, neg_zero] using hu.neg
    exact (continuous_pt.tendsto 0).comp hu'
  have vup : ∀ n, (a (up n)).val 2 = 0 := fun n =>
    height_eq_zero (hpos n) (a (up n)).property (by rw [(hor (up n)).1]; simp [up, pt])
      (by rw [(hor (up n)).2]; simp [up, pt])
  have vdn : ∀ n, (a (dn n)).val 2 = 1 := fun n =>
    height_eq_one (s := -(1 / ((n : ℝ) + 1))) (by linarith [hpos n]) (a (dn n)).property
      (by rw [(hor (dn n)).1]; simp [dn, pt]) (by rw [(hor (dn n)).2]; simp [dn, pt])
  have e1 : (a c0).val 2 = 0 :=
    tendsto_nhds_unique ((F.tendsto c0).comp tup) (by simp [Function.comp_def, vup])
  have e2 : (a c0).val 2 = 1 :=
    tendsto_nhds_unique ((F.tendsto c0).comp tdn) (by simp [Function.comp_def, vdn])
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1328

end

end _Consolidated_006

-- Source: TbeOp1756/Basic.lean
section _Consolidated_007

/-!
# Binary expansions and meagre sets in the Cantor space

Basic tools for TBE-OP-1756: binary numbers written by a sequence on a block of positions, the
value map `2^ℕ → [0, 1]`, greedy expansions, the meagre sets `B s q` of sequences that eventually
differ from `q` somewhere on each block `[s n, s (n + 1))`, the fact that every meagre subset of
the Cantor space lies in such a set, and the fact that preimages of meagre sets of reals under
the value map are meagre.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-! ### Binary numbers on blocks -/

/-- The numerical value `0` or `1` of a bit. -/
def bit (b : Bool) : ℕ := if b then 1 else 0

lemma bit_le_one (b : Bool) : bit b ≤ 1 := by cases b <;> simp [bit]

/-- The binary number written by `x` on the positions `a, …, a + len - 1`, most significant
digit first. -/
def blk (x : ℕ → Bool) (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | len + 1 => 2 * blk x a len + bit (x (a + len))

lemma blk_zero (x : ℕ → Bool) (a : ℕ) : blk x a 0 = 0 := rfl

lemma blk_succ (x : ℕ → Bool) (a len : ℕ) :
    blk x a (len + 1) = 2 * blk x a len + bit (x (a + len)) := rfl

lemma blk_lt (x : ℕ → Bool) (a len : ℕ) : blk x a len < 2 ^ len := by
  induction len with
  | zero => simp only [blk, pow_zero, Order.lt_one_iff]
  | succ n ih =>
    have := bit_le_one (x (a + n))
    rw [blk_succ, pow_succ]
    omega

lemma blk_eq_iff {x y : ℕ → Bool} {a len : ℕ} :
    blk x a len = blk y a len ↔ ∀ i < len, x (a + i) = y (a + i) := by
  induction len with
  | zero => simp only [blk, not_lt_zero, IsEmpty.forall_iff, implies_true]
  | succ n ih =>
    rw [blk_succ, blk_succ]
    constructor
    · intro h
      have hbit : bit (x (a + n)) = bit (y (a + n)) := by
        have := bit_le_one (x (a + n)); have := bit_le_one (y (a + n)); omega
      have hb : x (a + n) = y (a + n) := by
        revert hbit; cases x (a + n) <;> cases y (a + n) <;> simp [bit]
      have h' : blk x a n = blk y a n := by omega
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact ih.1 h' i hi
      · exact hb
    · intro h
      rw [ih.2 (fun i hi => h i (by omega)), h n (by omega)]

lemma blk_add (x : ℕ → Bool) (a l₁ l₂ : ℕ) :
    blk x a (l₁ + l₂) = 2 ^ l₂ * blk x a l₁ + blk x (a + l₁) l₂ := by
  induction l₂ with
  | zero => simp only [add_zero, pow_zero, one_mul, blk]
  | succ n ih =>
    rw [← add_assoc, blk_succ, ih, blk_succ, pow_succ, add_assoc a l₁ n]
    ring

/-- The number written on a block is the residue of the number written on the whole prefix. -/
lemma blk_eq_mod (x : ℕ → Bool) (a len : ℕ) :
    blk x a len = blk x 0 (a + len) % 2 ^ len := by
  rw [blk_add, zero_add, mul_comm, Nat.mul_add_mod_of_lt (blk_lt _ _ _)]

/-- Two sequences agree on a block iff the numbers written on the prefixes up to the end of the
block are congruent modulo `2 ^ len`. -/
lemma block_eq_iff_emod {x y : ℕ → Bool} {a len : ℕ} :
    (∀ i < len, x (a + i) = y (a + i)) ↔
      (blk x 0 (a + len) : ℤ) % 2 ^ len = (blk y 0 (a + len) : ℤ) % 2 ^ len := by
  rw [← blk_eq_iff, blk_eq_mod, blk_eq_mod (x := y), ← Int.natCast_inj]
  simp only [Int.natCast_emod, Nat.cast_pow, Nat.cast_ofNat]

/-- The partial sums appearing in the statement are binary numbers divided by powers of two. -/
lemma partialSum_eq (x : ℕ → Bool) (n : ℕ) :
    (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) =
      (blk x 0 n : ℝ) / 2 ^ n := by
  induction n with
  | zero => simp only [Finset.range_zero, one_div, inv_pow, Finset.sum_empty, blk,
      CharP.cast_eq_zero, pow_zero, div_one]
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, blk_succ, zero_add]
    cases x n <;> simp [bit] <;> field_simp <;> ring

/-! ### Expansions -/

/-- `x` is a binary expansion of `r`: for every `n`, `2 ^ n * r` lies between the number written by
the first `n` digits of `x` and that number plus one. -/
def IsExp (x : ℕ → Bool) (r : ℝ) : Prop :=
  ∀ n : ℕ, (blk x 0 n : ℝ) ≤ 2 ^ n * r ∧ 2 ^ n * r ≤ blk x 0 n + 1

lemma isExp_iff (x : ℕ → Bool) (r : ℝ) :
    IsExp x r ↔ ∀ n : ℕ,
      (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) ≤ r ∧
      r ≤ (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) +
        ((1 : ℝ) / 2) ^ n := by
  refine forall_congr' fun n => ?_
  rw [partialSum_eq]
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have e1 : (blk x 0 n : ℝ) / 2 ^ n ≤ r ↔ (blk x 0 n : ℝ) ≤ 2 ^ n * r := by
    rw [div_le_iff₀ h2, mul_comm]
  have e2 : r ≤ (blk x 0 n : ℝ) / 2 ^ n + (1 / 2) ^ n ↔ 2 ^ n * r ≤ blk x 0 n + 1 := by
    rw [div_pow, one_pow, ← add_div, le_div_iff₀ h2, mul_comm]
  rw [e1, e2]

/-- Two reals with a common expansion are equal. -/
lemma IsExp.unique {x : ℕ → Bool} {r s : ℝ} (hr : IsExp x r) (hs : IsExp x s) : r = s := by
  by_contra hne
  have hpos : 0 < |r - s| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / |r - s|) (by norm_num : (1 : ℝ) < 2)
  have h1 : 1 < 2 ^ n * |r - s| := by
    rwa [div_lt_iff₀ hpos] at hn
  have h2 : 2 ^ n * |r - s| ≤ 1 := by
    rw [← abs_of_pos (by positivity : (0 : ℝ) < 2 ^ n), ← abs_mul, abs_le, mul_sub]
    obtain ⟨a, b⟩ := hr n
    obtain ⟨c, d⟩ := hs n
    constructor <;> linarith
  linarith

/-- The `i`-th term of the value series. -/
noncomputable def term (i : ℕ) (b : Bool) : ℝ := if b then ((1 : ℝ) / 2) ^ (i + 1) else 0

lemma term_nonneg (i : ℕ) (b : Bool) : 0 ≤ term i b := by
  unfold term; split_ifs <;> positivity

lemma term_le (i : ℕ) (b : Bool) : term i b ≤ ((1 : ℝ) / 2) ^ (i + 1) := by
  unfold term; split_ifs
  · exact le_rfl
  · positivity

lemma summable_geom_succ : Summable (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + 1)) := by
  simpa only [one_div, pow_succ, inv_pow] using (summable_geometric_two).mul_right (1 / 2 : ℝ)

lemma summable_term (x : ℕ → Bool) : Summable (fun i => term i (x i)) :=
  Summable.of_nonneg_of_le (fun _ => term_nonneg _ _) (fun _ => term_le _ _) summable_geom_succ

/-- The value `∑ x(i) 2^{-(i+1)}` of a binary sequence. -/
noncomputable def val (x : ℕ → Bool) : ℝ := ∑' i, term i (x i)

lemma continuous_val : Continuous val := by
  refine continuous_tsum (u := fun i : ℕ => ((1 : ℝ) / 2) ^ (i + 1)) (fun i => ?_)
    summable_geom_succ (fun i x => ?_)
  · exact (continuous_of_discreteTopology (f := term i)).comp (continuous_apply i)
  · rw [Real.norm_eq_abs, abs_of_nonneg (term_nonneg _ _)]
    exact term_le _ _

lemma isExp_val (x : ℕ → Bool) : IsExp x (val x) := by
  rw [isExp_iff]
  intro n
  have hsplit := (summable_term x).sum_add_tsum_nat_add n
  have hs : (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) =
      ∑ i ∈ Finset.range n, term i (x i) := rfl
  have htail_nonneg : 0 ≤ ∑' i, term (i + n) (x (i + n)) :=
    tsum_nonneg fun i => term_nonneg _ _
  have hgeom : ∑' i : ℕ, ((1 : ℝ) / 2) ^ (i + n + 1) = ((1 : ℝ) / 2) ^ n := by
    have : (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + n + 1)) =
        fun i => ((1 : ℝ) / 2) ^ i * ((1 / 2) ^ n * (1 / 2)) := by
      funext i; ring
    rw [this, tsum_mul_right, tsum_geometric_two]
    ring
  have htail_le : ∑' i, term (i + n) (x (i + n)) ≤ ((1 : ℝ) / 2) ^ n := by
    rw [← hgeom]
    refine Summable.tsum_le_tsum (fun i => term_le _ _) ?_ ?_
    · exact (summable_nat_add_iff n).2 (summable_term x)
    · exact (summable_nat_add_iff n).2 summable_geom_succ
  rw [hs, val, ← hsplit]
  constructor <;> linarith

lemma IsExp.eq_val {x : ℕ → Bool} {r : ℝ} (h : IsExp x r) : r = val x :=
  h.unique (isExp_val x)

/-! ### Greedy expansions -/

/-- The greedy binary digits of a real number. -/
noncomputable def greedy (r : ℝ) (n : ℕ) : Bool :=
  decide (⌊(2 : ℝ) ^ (n + 1) * r⌋ ≠ 2 * ⌊(2 : ℝ) ^ n * r⌋)

lemma floor_two_mul_bounds (y : ℝ) : 2 * ⌊y⌋ ≤ ⌊2 * y⌋ ∧ ⌊2 * y⌋ ≤ 2 * ⌊y⌋ + 1 := by
  have h1 := Int.floor_le y
  have h2 := Int.lt_floor_add_one y
  constructor
  · apply Int.le_floor.2; push_cast; linarith
  · have : ⌊2 * y⌋ < 2 * ⌊y⌋ + 2 := by
      apply Int.floor_lt.2; push_cast; linarith
    omega

lemma bit_greedy (r : ℝ) (n : ℕ) :
    (bit (greedy r n) : ℤ) = ⌊(2 : ℝ) ^ (n + 1) * r⌋ - 2 * ⌊(2 : ℝ) ^ n * r⌋ := by
  have hb := floor_two_mul_bounds ((2 : ℝ) ^ n * r)
  have he : (2 : ℝ) ^ (n + 1) * r = 2 * ((2 : ℝ) ^ n * r) := by ring
  rw [he]
  simp only [greedy, bit, he]
  by_cases hc : ⌊2 * ((2 : ℝ) ^ n * r)⌋ = 2 * ⌊(2 : ℝ) ^ n * r⌋
  · simp only [hc, ne_eq, not_true_eq_false, decide_false, Bool.false_eq_true, ↓reduceIte,
      CharP.cast_eq_zero, sub_self]
  · simp only [ne_eq, hc, not_false_eq_true, decide_true, ↓reduceIte, Nat.cast_one]; omega

lemma blk_greedy {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (n : ℕ) :
    (blk (greedy r) 0 n : ℤ) = ⌊(2 : ℝ) ^ n * r⌋ := by
  induction n with
  | zero =>
    simp only [blk_zero, Nat.cast_zero, pow_zero, one_mul]
    exact (Int.floor_eq_zero_iff.2 ⟨h0, h1⟩).symm
  | succ n ih =>
    rw [blk_succ, zero_add]
    push_cast
    rw [ih, bit_greedy]
    ring

lemma isExp_greedy {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) : IsExp (greedy r) r := by
  intro n
  have h := blk_greedy h0 h1 n
  have hf1 := Int.floor_le ((2 : ℝ) ^ n * r)
  have hf2 := Int.lt_floor_add_one ((2 : ℝ) ^ n * r)
  have : ((blk (greedy r) 0 n : ℤ) : ℝ) = (blk (greedy r) 0 n : ℝ) := by push_cast; rfl
  rw [← h] at hf1 hf2
  push_cast at hf1 hf2
  constructor <;> linarith

/-- A real number in the dyadic interval of a prefix has a greedy expansion with that prefix. -/
lemma greedy_mem_cylinder (v : ℕ → Bool) (L : ℕ) {r : ℝ}
    (hr₀ : (blk v 0 L : ℝ) ≤ 2 ^ L * r) (hr₁ : 2 ^ L * r < blk v 0 L + 1) :
    0 ≤ r ∧ r < 1 ∧ greedy r ∈ cylinder v L := by
  have h2 : (0 : ℝ) < 2 ^ L := by positivity
  have hlt : (blk v 0 L : ℝ) + 1 ≤ 2 ^ L := by exact_mod_cast blk_lt v 0 L
  have r0 : 0 ≤ r := by
    by_contra h; push Not at h; nlinarith [(Nat.cast_nonneg (blk v 0 L) : (0 : ℝ) ≤ _)]
  have r1 : r < 1 := by
    by_contra h; push Not at h; nlinarith
  refine ⟨r0, r1, ?_⟩
  rw [mem_cylinder_iff]
  have hfl : ⌊(2 : ℝ) ^ L * r⌋ = (blk v 0 L : ℤ) := by
    rw [Int.floor_eq_iff]; push_cast; exact ⟨hr₀, hr₁⟩
  have heq : blk (greedy r) 0 L = blk v 0 L := by
    have := blk_greedy r0 r1 L
    rw [hfl] at this
    exact_mod_cast this
  intro i hi
  simpa only [zero_add] using (blk_eq_iff.1 heq) i hi

/-! ### Nowhere dense sets in the Cantor space -/

/-- A closed set such that every cylinder contains a point outside it is nowhere dense. -/
lemma isNowhereDense_of_cylinder {A : Set (ℕ → Bool)} (hA : IsClosed A)
    (h : ∀ (x : ℕ → Bool) (L : ℕ), ∃ y ∈ cylinder x L, y ∉ A) : IsNowhereDense A := by
  rw [hA.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨_, ⟨x, L, rfl⟩, -, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hz
      isOpen_interior
  obtain ⟨y, hy, hyA⟩ := h x L
  exact hyA (interior_subset (hsub hy))

/-- A point outside a closed set has a cylinder neighbourhood disjoint from the set. -/
lemma exists_cylinder_disjoint {A : Set (ℕ → Bool)} (hA : IsClosed A) {y : ℕ → Bool}
    (hy : y ∉ A) : ∃ L, ∀ z ∈ cylinder y L, z ∉ A := by
  obtain ⟨_, ⟨x, L, rfl⟩, hyc, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open
      (show y ∈ Aᶜ from hy) hA.isOpen_compl
  refine ⟨L, fun z hz => hsub ?_⟩
  rw [mem_cylinder_iff] at hz hyc ⊢
  intro i hi
  rw [hz i hi, hyc i hi]

/-! ### The meagre sets `B s q` -/

/-- Sequences that, for all large `n`, differ from `q` somewhere on `[s n, s (n + 1))`. -/
def B (s : ℕ → ℕ) (q : ℕ → Bool) : Set (ℕ → Bool) :=
  {v | ∀ᶠ n in atTop, ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i}

lemma isClosed_differOn (q : ℕ → Bool) (a b : ℕ) :
    IsClosed {v : ℕ → Bool | ∃ i, a ≤ i ∧ i < b ∧ v i ≠ q i} := by
  have : {v : ℕ → Bool | ∃ i, a ≤ i ∧ i < b ∧ v i ≠ q i} =
      ⋃ i ∈ Finset.Ico a b, {v | v i ≠ q i} := by
    ext v; simp only [ne_eq, mem_ofPred_eq, Finset.mem_Ico, mem_iUnion, exists_prop, and_assoc]
  rw [this]
  refine (Finset.Ico a b).finite_toSet.isClosed_biUnion fun i _ => ?_
  have hc : Continuous fun v : ℕ → Bool => v i := continuous_apply i
  exact (isClosed_discrete ({q i}ᶜ : Set Bool)).preimage hc

/-- `B s q` is meagre when `s` is strictly increasing. -/
lemma isMeagre_B {s : ℕ → ℕ} (hs : StrictMono s) (q : ℕ → Bool) : IsMeagre (B s q) := by
  have hcov : B s q ⊆ ⋃ N : ℕ, ⋂ n ∈ Ici N,
      {v : ℕ → Bool | ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i} := by
    intro v hv
    obtain ⟨N, hN⟩ := eventually_atTop.1 hv
    exact mem_iUnion.2 ⟨N, mem_iInter₂.2 fun n hn => hN n hn⟩
  refine IsMeagre.mono hcov (isMeagre_iUnion fun N => IsNowhereDense.isMeagre ?_)
  have hcl : IsClosed (⋂ n ∈ Ici N,
      {v : ℕ → Bool | ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i}) :=
    isClosed_biInter fun n _ => isClosed_differOn q _ _
  refine isNowhereDense_of_cylinder hcl fun x L => ?_
  refine ⟨fun i => if i < L then x i else q i, ?_, ?_⟩
  · rw [mem_cylinder_iff]; intro i hi; simp only [hi, ↓reduceIte]
  · intro hmem
    have hn := mem_iInter₂.1 hmem (max N L) (mem_Ici.2 (le_max_left _ _))
    obtain ⟨i, hi₁, hi₂, hne⟩ := hn
    have hL : L ≤ i := le_trans (le_trans (le_max_right N L) (hs.id_le _)) hi₁
    simp only [show ¬i < L by omega, ↓reduceIte, ne_eq, not_true_eq_false] at hne

/-! ### Every meagre set lies in some `B s q` -/

/-- Splice the prefix `p` (positions below `L`) with the sequence `u` (positions from `L` on). -/
def splice (p u : ℕ → Bool) (L : ℕ) : ℕ → Bool := fun i => if i < L then p i else u i

/-- One extension step: for a closed nowhere dense set `F`, a length `L` and a finite set of
prefixes, there is a longer word extending past `L` such that every listed prefix followed by
this word gives a cylinder missing `F`. -/
lemma exists_ext_finset {F : Set (ℕ → Bool)} (hF : IsClosed F) (hFn : IsNowhereDense F) (L : ℕ)
    (Ps : Finset (ℕ → Bool)) :
    ∃ L' ≥ L, ∃ u : ℕ → Bool, ∀ p ∈ Ps, ∀ z ∈ cylinder (splice p u L) L', z ∉ F := by
  classical
  induction Ps using Finset.induction_on with
  | empty => exact ⟨L, le_rfl, fun _ => false, by simp⟩
  | insert p Ps hp ih =>
    obtain ⟨L', hL', u, hu⟩ := ih
    -- the cylinder of `splice p u L` of length `L'` is not contained in `F`
    have hnot : ∃ y ∈ cylinder (splice p u L) L', y ∉ F := by
      by_contra hcon
      push Not at hcon
      have hsub : cylinder (splice p u L) L' ⊆ interior F :=
        interior_maximal hcon (isOpen_cylinder _ _ _)
      rw [← hF.closure_eq] at hsub
      rw [hFn] at hsub
      exact hsub (self_mem_cylinder _ _)
    obtain ⟨y, hy, hyF⟩ := hnot
    obtain ⟨L'', hL''⟩ := exists_cylinder_disjoint hF hyF
    refine ⟨max L' L'', le_trans hL' (le_max_left _ _), y, ?_⟩
    rw [mem_cylinder_iff] at hy
    intro p' hp' z hz
    rw [mem_cylinder_iff] at hz
    rcases Finset.mem_insert.1 hp' with rfl | hp'
    · apply hL'' z
      rw [mem_cylinder_iff]
      intro i hi
      rw [hz i (lt_of_lt_of_le hi (le_max_right _ _))]
      by_cases hiL : i < L
      · have := hy i (lt_of_lt_of_le hiL hL')
        simp only [splice, hiL, ↓reduceIte] at this ⊢
        exact this.symm
      · simp only [splice, hiL, ↓reduceIte]
    · apply hu p' hp' z
      rw [mem_cylinder_iff]
      intro i hi
      rw [hz i (lt_of_lt_of_le hi (le_max_left _ _))]
      by_cases hiL : i < L
      · simp only [splice, hiL, ↓reduceIte]
      · have := hy i hi
        simp only [splice, hiL, ↓reduceIte] at this ⊢
        exact this

/-- The extension step for all prefixes at once. -/
lemma exists_ext {F : Set (ℕ → Bool)} (hF : IsClosed F) (hFn : IsNowhereDense F) (L : ℕ) :
    ∃ L' > L, ∃ u : ℕ → Bool, ∀ p : ℕ → Bool, ∀ z ∈ cylinder (splice p u L) L', z ∉ F := by
  classical
  -- representatives of all prefixes of length `L`
  let rep : (Fin L → Bool) → (ℕ → Bool) := fun w i => if h : i < L then w ⟨i, h⟩ else false
  obtain ⟨L', hL', u, hu⟩ := exists_ext_finset hF hFn L (Finset.univ.image rep)
  refine ⟨L' + 1, by omega, u, fun p z hz => ?_⟩
  have hrep : splice p u L = splice (rep fun i => p i) u L := by
    funext i
    by_cases hi : i < L <;> simp [splice, rep, hi]
  apply hu (rep fun i => p i) (Finset.mem_image_of_mem _ (Finset.mem_univ _)) z
  rw [← hrep]
  rw [mem_cylinder_iff] at hz ⊢
  exact fun i hi => hz i (by omega)

/-- Every meagre subset of the Cantor space lies in some `B s q` with `s` strictly increasing
(Bartoszyński–Judah, *Set Theory*, Theorem 2.2.4). -/
theorem exists_B_of_isMeagre {M : Set (ℕ → Bool)} (hM : IsMeagre M) :
    ∃ s : ℕ → ℕ, StrictMono s ∧ s 0 = 0 ∧ ∃ q : ℕ → Bool, M ⊆ B s q := by
  classical
  obtain ⟨S, hSn, hSc, hMS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  -- an increasing sequence of closed nowhere dense sets covering `M`
  obtain ⟨F, hF⟩ : ∃ F : ℕ → Set (ℕ → Bool), S ⊆ range F ∨ S = ∅ := by
    rcases S.eq_empty_or_nonempty with h | h
    · exact ⟨fun _ => ∅, Or.inr h⟩
    · obtain ⟨F, hF⟩ := hSc.exists_eq_range h
      exact ⟨F, Or.inl hF.le⟩
  let G : ℕ → Set (ℕ → Bool) := fun n =>
    ⋃ k ∈ Finset.range (n + 1), if F k ∈ S then closure (F k) else ∅
  have hGc : ∀ n, IsClosed (G n) := fun n =>
    (Finset.range (n + 1)).finite_toSet.isClosed_biUnion fun k _ => by
      split_ifs
      · exact isClosed_closure
      · exact isClosed_empty
  have hGn : ∀ n, IsNowhereDense (G n) := fun n =>
    IsNowhereDense.biUnion fun k _ => by
      split_ifs with h
      · exact (hSn _ h).closure
      · exact isNowhereDense_empty
  have hGmono : ∀ {m n}, m ≤ n → G m ⊆ G n := by
    intro m n hmn v hv
    simp only [G, mem_iUnion, Finset.mem_range] at hv ⊢
    obtain ⟨k, hk, hv⟩ := hv
    exact ⟨k, by omega, hv⟩
  have hMG : ∀ v ∈ M, ∃ k, v ∈ G k := by
    intro v hv
    obtain ⟨t, htS, hvt⟩ := mem_sUnion.1 (hMS hv)
    rcases hF with hF | hF
    · obtain ⟨k, rfl⟩ := hF htS
      refine ⟨k, mem_iUnion₂.2 ⟨k, Finset.mem_range.2 (by omega), ?_⟩⟩
      simp only [htS, ↓reduceIte]
      exact subset_closure hvt
    · simp only [hF, mem_empty_iff_false] at htS
  -- the extension data
  choose ext hext u hu using fun n L => exists_ext (hGc n) (hGn n) L
  let s : ℕ → ℕ := fun n => Nat.rec (motive := fun _ => ℕ) 0 (fun n sn => ext n sn) n
  have hs0 : s 0 = 0 := rfl
  have hsucc : ∀ n, s (n + 1) = ext n (s n) := fun n => rfl
  have hsmono : StrictMono s := strictMono_nat_of_lt_succ fun n => by
    rw [hsucc]; exact hext n (s n)
  -- the block containing a position
  have hex : ∀ i, ∃ n, i < s (n + 1) := fun i => ⟨i, lt_of_lt_of_le (Nat.lt_succ_self i)
    (hsmono.id_le (i + 1))⟩
  let ι : ℕ → ℕ := fun i => Nat.find (hex i)
  have hι : ∀ i, s (ι i) ≤ i ∧ i < s (ι i + 1) := by
    intro i
    refine ⟨?_, Nat.find_spec (hex i)⟩
    rcases Nat.eq_zero_or_pos (ι i) with h | h
    · rw [h, hs0]; exact Nat.zero_le _
    · have := Nat.find_min (hex i) (show ι i - 1 < ι i by omega)
      rw [Nat.sub_add_cancel h] at this
      omega
  have hιeq : ∀ n i, s n ≤ i → i < s (n + 1) → ι i = n := by
    intro n i h₁ h₂
    obtain ⟨h₃, h₄⟩ := hι i
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hsmono.monotone (show ι i + 1 ≤ n by omega); omega
    · have := hsmono.monotone (show n + 1 ≤ ι i by omega); omega
  let q : ℕ → Bool := fun i => u (ι i) (s (ι i)) i
  refine ⟨s, hsmono, hs0, q, fun v hv => ?_⟩
  obtain ⟨k, hk⟩ := hMG v hv
  refine eventually_atTop.2 ⟨k, fun n hn => ?_⟩
  by_contra hcon
  push Not at hcon
  have hvG : v ∈ G n := hGmono hn hk
  refine hu n (s n) v v ?_ hvG
  rw [mem_cylinder_iff]
  intro i hi
  rw [← hsucc] at hi
  rcases lt_or_ge i (s n) with his | his
  · simp only [splice, his, ↓reduceIte]
  · simp only [splice, show ¬ i < s n by omega, ↓reduceIte]
    have := hcon i his hi
    simp only [q, hιeq n i (by omega) hi] at this
    exact this

/-! ### Preimages of meagre sets of reals -/

/-- The preimage under `val` of a meagre set of reals is meagre. -/
theorem isMeagre_preimage_val {Z : Set ℝ} (hZ : IsMeagre Z) : IsMeagre (val ⁻¹' Z) := by
  obtain ⟨S, hSn, hSc, hZS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hZ
  have hsub : val ⁻¹' Z ⊆ ⋃ t ∈ S, val ⁻¹' closure t := by
    intro v hv
    obtain ⟨t, htS, hvt⟩ := mem_sUnion.1 (hZS hv)
    exact mem_iUnion₂.2 ⟨t, htS, subset_closure hvt⟩
  refine IsMeagre.mono hsub (isMeagre_biUnion hSc fun t ht => IsNowhereDense.isMeagre ?_)
  refine isNowhereDense_of_cylinder (isClosed_closure.preimage continuous_val) fun x L => ?_
  have h2 : (0 : ℝ) < 2 ^ L := by positivity
  -- the open dyadic interval of the prefix is not inside the closure
  have hnot : ¬ Ioo ((blk x 0 L : ℝ) / 2 ^ L) (((blk x 0 L : ℝ) + 1) / 2 ^ L) ⊆ closure t := by
    intro hsub
    have hint := interior_maximal hsub isOpen_Ioo
    rw [hSn t ht] at hint
    have hne : (Ioo ((blk x 0 L : ℝ) / 2 ^ L) (((blk x 0 L : ℝ) + 1) / 2 ^ L)).Nonempty :=
      nonempty_Ioo.2 (div_lt_div_of_pos_right (by linarith) h2)
    obtain ⟨r, hr⟩ := hne
    exact hint hr
  rw [not_subset] at hnot
  obtain ⟨r, ⟨hr₁, hr₂⟩, hrt⟩ := hnot
  rw [div_lt_iff₀ h2] at hr₁
  rw [lt_div_iff₀ h2] at hr₂
  obtain ⟨r0, r1, hmem⟩ := greedy_mem_cylinder x L (r := r) (by linarith) (by linarith)
  refine ⟨greedy r, hmem, ?_⟩
  simp only [mem_preimage]
  rw [← (isExp_greedy r0 r1).eq_val]
  exact hrt

end TopologyByExample.OpenProblems.Solutions.TbeOp1756

end

end _Consolidated_007

-- Source: TbeOp2238/Algebra.lean
section _Consolidated_008

/-!
# A countable space generated by a maximal algebra of infinite sets

Call a family `𝒜` of subsets of `ℚ` *good* if it contains every clopen subset of `ℚ` (for the
usual topology), is closed under complements and binary intersections, and every nonempty member
of `𝒜` is infinite. The clopen subsets of `ℚ` form a good family, and the union of a nonempty
chain of good families is good, so by Zorn's lemma there is a maximal good family `maxAlg`.

`MaxSpace` is `ℚ` with the topology generated by `maxAlg`. The members of `maxAlg` are clopen and
form a basis (it is closed under intersections and contains `univ`), so the space is countable,
Hausdorff (clopen subsets of `ℚ` separate points) and regular. Every nonempty open set is
infinite. The maximality of `maxAlg` gives the key criterion `mem_maxAlg_of_forall`: a set `S`
belongs to `maxAlg` as soon as `U ∩ S` and `U \ S` are each empty or infinite for every
`U ∈ maxAlg`. From it:

* the closure of an open set belongs to `maxAlg`, so `MaxSpace` is extremally disconnected;
* no set `A` has both `A` and its complement dense (`MaxSpace` is irresolvable).

The space plays the role of van Douwen's countable maximal space, used by Dow, Tkachenko, Tkachuk
and Wilson (Glasnik Mat. 37(57) (2002), Example 3.4, read); it is not shown here to be maximal,
only extremally disconnected and irresolvable. Van Douwen's original paper was not read. The
construction through a maximal good algebra was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by
Lean; it is not claimed as new and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

/-- A *good* family of subsets of `ℚ`: it contains the clopen sets of `ℚ`, is closed under
complement and binary intersection, and its nonempty members are infinite. -/
def IsGoodAlgebra (𝒜 : Set (Set ℚ)) : Prop :=
  {U : Set ℚ | IsClopen U} ⊆ 𝒜 ∧ (∀ U ∈ 𝒜, Uᶜ ∈ 𝒜) ∧ (∀ U ∈ 𝒜, ∀ V ∈ 𝒜, U ∩ V ∈ 𝒜) ∧
    ∀ U ∈ 𝒜, U.Nonempty → U.Infinite

/-- A nonempty open subset of `ℚ` is infinite. -/
theorem rat_infinite_of_isOpen {U : Set ℚ} (hU : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset.1 (hU.mem_nhds hx))
  exact (Ioo_infinite (hl.trans hu)).mono hsub

/-- The clopen subsets of `ℚ` form a good family. -/
theorem isGoodAlgebra_isClopen : IsGoodAlgebra {U : Set ℚ | IsClopen U} :=
  ⟨subset_rfl, fun _ hU => hU.compl, fun _ hU _ hV => hU.inter hV,
    fun _ hU hne => rat_infinite_of_isOpen hU.isOpen hne⟩

/-- The union of a nonempty chain of good families is good. -/
theorem isGoodAlgebra_sUnion {c : Set (Set (Set ℚ))} (hc : c ⊆ {𝒜 | IsGoodAlgebra 𝒜})
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : IsGoodAlgebra (⋃₀ c) := by
  obtain ⟨𝒜₀, h𝒜₀⟩ := hne
  refine ⟨fun U hU => ⟨𝒜₀, h𝒜₀, (hc h𝒜₀).1 hU⟩, ?_, ?_, ?_⟩
  · rintro U ⟨𝒜, h𝒜, hU⟩
    exact ⟨𝒜, h𝒜, (hc h𝒜).2.1 U hU⟩
  · rintro U ⟨𝒜, h𝒜, hU⟩ V ⟨ℬ, hℬ, hV⟩
    rcases hch.total h𝒜 hℬ with h | h
    · exact ⟨ℬ, hℬ, (hc hℬ).2.2.1 U (h hU) V hV⟩
    · exact ⟨𝒜, h𝒜, (hc h𝒜).2.2.1 U hU V (h hV)⟩
  · rintro U ⟨𝒜, h𝒜, hU⟩ hUne
    exact (hc h𝒜).2.2.2 U hU hUne

/-- There is a maximal good family. -/
theorem exists_maximal_isGoodAlgebra : ∃ 𝒜, Maximal (· ∈ {𝒜 | IsGoodAlgebra 𝒜}) 𝒜 := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝒜 | IsGoodAlgebra 𝒜}
    (fun c hc hch hne =>
      ⟨⋃₀ c, isGoodAlgebra_sUnion hc hch hne, fun _ hs => subset_sUnion_of_mem hs⟩)
    _ isGoodAlgebra_isClopen
  exact ⟨m, hm⟩

/-- A fixed maximal good family of subsets of `ℚ`. -/
noncomputable def maxAlg : Set (Set ℚ) := exists_maximal_isGoodAlgebra.choose

/-- `maxAlg` is a maximal good family. -/
theorem maximal_maxAlg : Maximal (· ∈ {𝒜 | IsGoodAlgebra 𝒜}) maxAlg :=
  exists_maximal_isGoodAlgebra.choose_spec

/-- `maxAlg` is a good family. -/
theorem isGoodAlgebra_maxAlg : IsGoodAlgebra maxAlg := maximal_maxAlg.1

/-- `maxAlg` is closed under complements. -/
theorem compl_mem_maxAlg {U : Set ℚ} (hU : U ∈ maxAlg) : Uᶜ ∈ maxAlg :=
  isGoodAlgebra_maxAlg.2.1 U hU

/-- `maxAlg` is closed under binary intersections. -/
theorem inter_mem_maxAlg {U V : Set ℚ} (hU : U ∈ maxAlg) (hV : V ∈ maxAlg) : U ∩ V ∈ maxAlg :=
  isGoodAlgebra_maxAlg.2.2.1 U hU V hV

/-- Every nonempty member of `maxAlg` is infinite. -/
theorem infinite_of_mem_maxAlg {U : Set ℚ} (hU : U ∈ maxAlg) (hne : U.Nonempty) : U.Infinite :=
  isGoodAlgebra_maxAlg.2.2.2 U hU hne

/-- Every clopen subset of `ℚ` belongs to `maxAlg`. -/
theorem mem_maxAlg_of_isClopen {U : Set ℚ} (hU : IsClopen U) : U ∈ maxAlg :=
  isGoodAlgebra_maxAlg.1 hU

/-- **Maximality criterion.** If, for every `U ∈ maxAlg`, the sets `U ∩ S` and `U \ S` are each
empty or infinite, then `S ∈ maxAlg`. -/
theorem mem_maxAlg_of_forall {S : Set ℚ}
    (h : ∀ U ∈ maxAlg, (U ∩ S = ∅ ∨ (U ∩ S).Infinite) ∧ (U \ S = ∅ ∨ (U \ S).Infinite)) :
    S ∈ maxAlg := by
  set ℬ : Set (Set ℚ) := {W | ∃ U ∈ maxAlg, ∃ V ∈ maxAlg, W = (U ∩ S) ∪ (V \ S)} with hℬ
  have hsub : maxAlg ⊆ ℬ := fun W hW => ⟨W, hW, W, hW, by rw [inter_union_sdiff]⟩
  have hgood : IsGoodAlgebra ℬ := by
    refine ⟨fun W hW => hsub (mem_maxAlg_of_isClopen hW), ?_, ?_, ?_⟩
    · rintro W ⟨U, hU, V, hV, rfl⟩
      refine ⟨Uᶜ, compl_mem_maxAlg hU, Vᶜ, compl_mem_maxAlg hV, ?_⟩
      ext x; simp only [mem_compl_iff, mem_union, mem_inter_iff, mem_sdiff]; tauto
    · rintro W ⟨U, hU, V, hV, rfl⟩ W' ⟨U', hU', V', hV', rfl⟩
      refine ⟨U ∩ U', inter_mem_maxAlg hU hU', V ∩ V', inter_mem_maxAlg hV hV', ?_⟩
      ext x; simp only [mem_union, mem_inter_iff, mem_sdiff]; tauto
    · rintro W ⟨U, hU, V, hV, rfl⟩ hne
      rcases (union_nonempty.1 hne) with h1 | h1
      · rcases (h U hU).1 with h2 | h2
        · exact absurd h2 h1.ne_empty
        · exact h2.mono subset_union_left
      · rcases (h V hV).2 with h2 | h2
        · exact absurd h2 h1.ne_empty
        · exact h2.mono subset_union_right
  have hle : ℬ ⊆ maxAlg := maximal_maxAlg.2 hgood hsub
  refine hle ⟨univ, mem_maxAlg_of_isClopen isClopen_univ, ∅,
    mem_maxAlg_of_isClopen isClopen_empty, ?_⟩
  simp only [subset_univ, inf_of_le_right, empty_sdiff, empty_subset, sup_of_le_left]

/-- `ℚ` with the topology generated by the maximal good family `maxAlg`. -/
def MaxSpace : Type := ℚ

namespace MaxSpace

/-- `MaxSpace` is countable. -/
instance : Countable MaxSpace := inferInstanceAs (Countable ℚ)

/-- `MaxSpace` is nonempty. -/
instance : Nonempty MaxSpace := inferInstanceAs (Nonempty ℚ)

/-- The members of `maxAlg`, as subsets of `MaxSpace`. -/
noncomputable def basis : Set (Set MaxSpace) := maxAlg

/-- The topology of `MaxSpace`, generated by `maxAlg`. -/
noncomputable instance : TopologicalSpace MaxSpace := generateFrom basis

/-- The members of `maxAlg` form a basis of the topology of `MaxSpace`. -/
theorem isTopologicalBasis_basis : IsTopologicalBasis basis where
  exists_subset_inter t₁ h₁ t₂ h₂ _ hx := ⟨t₁ ∩ t₂, inter_mem_maxAlg h₁ h₂, hx, subset_rfl⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun _ => ⟨univ, mem_maxAlg_of_isClopen isClopen_univ, trivial⟩
  eq_generateFrom := rfl

/-- **Maximality criterion**, stated for subsets of `MaxSpace`. -/
theorem mem_basis_of_forall {S : Set MaxSpace}
    (h : ∀ U ∈ basis, (U ∩ S = ∅ ∨ (U ∩ S).Infinite) ∧ (U \ S = ∅ ∨ (U \ S).Infinite)) :
    S ∈ basis :=
  mem_maxAlg_of_forall h

/-- Every member of `maxAlg` is clopen in `MaxSpace`. -/
theorem isClopen_of_mem_basis {U : Set MaxSpace} (hU : U ∈ basis) : IsClopen U :=
  ⟨isOpen_compl_iff.1 (isOpen_generateFrom_of_mem (compl_mem_maxAlg hU)),
    isOpen_generateFrom_of_mem hU⟩

/-- The clopen subsets of `MaxSpace` form a basis of its topology. -/
theorem isTopologicalBasis_isClopen : IsTopologicalBasis {U : Set MaxSpace | IsClopen U} :=
  isTopologicalBasis_basis.of_isOpen_of_subset (fun _ hU => hU.isOpen)
    fun _ hU => isClopen_of_mem_basis hU

/-- `MaxSpace` is Hausdorff: clopen subsets of `ℚ` separate points. -/
instance : T2Space MaxSpace where
  t2 x y hxy := by
    obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (α := ℚ) hxy
    have hUb : U ∈ basis := mem_maxAlg_of_isClopen hU
    exact ⟨U, Uᶜ, (isClopen_of_mem_basis hUb).isOpen, (isClopen_of_mem_basis hUb).compl.isOpen,
      hx, hy, disjoint_compl_right⟩

/-- `MaxSpace` is regular: it has a basis of clopen sets. -/
instance : RegularSpace MaxSpace := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨U, hU, hxU, hUs⟩ := isTopologicalBasis_basis.mem_nhds_iff.1 hs
  exact ⟨U, (isClopen_of_mem_basis hU).isOpen.mem_nhds hxU, (isClopen_of_mem_basis hU).isClosed,
    hUs⟩

/-- Every nonempty open subset of `MaxSpace` is infinite. -/
theorem infinite_of_isOpen {W : Set MaxSpace} (hW : IsOpen W) (hne : W.Nonempty) :
    W.Infinite := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hU, hxU, hUW⟩ := isTopologicalBasis_basis.isOpen_iff.1 hW x hx
  exact (infinite_of_mem_maxAlg hU ⟨x, hxU⟩).mono hUW

/-- Every open subset of `MaxSpace` is empty or infinite. -/
theorem eq_empty_or_infinite_of_isOpen {W : Set MaxSpace} (hW : IsOpen W) :
    W = ∅ ∨ W.Infinite := by
  rcases W.eq_empty_or_nonempty with h | h
  · exact Or.inl h
  · exact Or.inr (infinite_of_isOpen hW h)

/-- The closure of an open subset of `MaxSpace` belongs to `maxAlg`. -/
theorem closure_mem_basis {W : Set MaxSpace} (hW : IsOpen W) : closure W ∈ basis := by
  refine mem_basis_of_forall fun U hU => ⟨?_, ?_⟩
  · rcases (U ∩ closure W).eq_empty_or_nonempty with h | ⟨z, hzU, hzW⟩
    · exact Or.inl h
    · right
      have hUo := (isClopen_of_mem_basis hU).isOpen
      have hne : (U ∩ W).Nonempty := mem_closure_iff.1 hzW U hUo hzU
      exact (infinite_of_isOpen (hUo.inter hW) hne).mono
        (inter_subset_inter_right _ subset_closure)
  · exact eq_empty_or_infinite_of_isOpen
      ((isClopen_of_mem_basis hU).isOpen.sdiff isClosed_closure)

/-- `MaxSpace` is extremally disconnected: the closure of an open set is in `maxAlg`. -/
instance : ExtremallyDisconnected MaxSpace where
  open_closure _ hW := (isClopen_of_mem_basis (closure_mem_basis hW)).isOpen

/-- If `A` and its complement are both dense, then `A` meets every member of `maxAlg` in an
empty or infinite set. -/
theorem inter_eq_empty_or_infinite_of_dense {A : Set MaxSpace} (hA : Dense A) (hAc : Dense Aᶜ)
    {U : Set MaxSpace} (hU : U ∈ basis) : U ∩ A = ∅ ∨ (U ∩ A).Infinite := by
  by_contra hcon
  rw [not_or, not_infinite] at hcon
  obtain ⟨hne, hfin⟩ := hcon
  have hUo := (isClopen_of_mem_basis hU).isOpen
  have hUne : U.Nonempty := (ne_empty_iff_nonempty.1 hne).mono inter_subset_left
  have hopen : IsOpen (U ∩ Aᶜ) := by
    have : U ∩ Aᶜ = U ∩ (U ∩ A)ᶜ := by ext x; simp only [mem_inter_iff, mem_compl_iff]; tauto
    rw [this]
    exact hUo.inter hfin.isClosed.isOpen_compl
  obtain ⟨y, hy⟩ := hA.inter_open_nonempty _ hopen (hAc.inter_open_nonempty U hUo hUne)
  exact hy.1.2 hy.2

/-- `MaxSpace` is irresolvable: no set and its complement are both dense. -/
theorem not_dense_compl_of_dense {A : Set MaxSpace} (hA : Dense A) : ¬ Dense Aᶜ := by
  intro hAc
  have hmem : A ∈ basis := by
    refine mem_basis_of_forall fun U hU => ⟨inter_eq_empty_or_infinite_of_dense hA hAc hU, ?_⟩
    rw [sdiff_eq]
    exact inter_eq_empty_or_infinite_of_dense hAc (by rwa [compl_compl]) hU
  have hAo := (isClopen_of_mem_basis hmem).isOpen
  obtain ⟨y, hy⟩ := hAc.inter_open_nonempty A hAo (hA.nonempty)
  exact hy.2 hy.1

end MaxSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2238

end

end _Consolidated_008

-- Source: TbeOp2578/CountableDependence.lean
section _Consolidated_009

/-!
# Continuous functions on compact products depend on countably many coordinates

Let `X = ∀ i, α i` be a product of uniform spaces which is compact, and let `g : X → β` be a
continuous map into a Hausdorff (T₀) uniform space whose uniformity is countably generated (for
instance a metric space). Then there is a countable set `A` of coordinates such that `g x` depends
only on the coordinates of `x` in `A` (`exists_countable_dependsOn_of_compactSpace`). The special
case of maps from the Tychonoff cube `[0, 1]^J` to `[0, 1]` is `exists_countable_dependsOn`.

This is Theorem 2 in P. Koszmider, Canad. Math. Bull. 35 (1992), stated there for products of
compact spaces with values in a metric space and attributed to Y. Mibu (1944). The argument is
the standard one: `g` is uniformly continuous, each basic entourage of the target pulls back to
an entourage of the product that is controlled by finitely many coordinates, and the countably
many finite sets so obtained form `A`. The result is classical and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CompleteInvariance

open Filter Set
open scoped Uniformity

/-- **Mibu's theorem**, general form: a continuous map from a compact product of uniform spaces
into a T₀ uniform space with countably generated uniformity depends on countably many
coordinates. -/
theorem exists_countable_dependsOn_of_compactSpace {ι : Type*} {α : ι → Type*}
    [∀ i, UniformSpace (α i)] [CompactSpace (∀ i, α i)] {β : Type*} [UniformSpace β]
    [T0Space β] [(𝓤 β).IsCountablyGenerated] (g : (∀ i, α i) → β) (hg : Continuous g) :
    ∃ A : Set ι, A.Countable ∧ DependsOn g A := by
  obtain ⟨t, ht⟩ := (𝓤 β).exists_antitone_basis
  have hu := CompactSpace.uniformContinuous_of_continuous hg
  have hmem : ∀ n, (fun p : (∀ i, α i) × (∀ i, α i) ↦ (g p.1, g p.2)) ⁻¹' t n ∈
      ⨅ i, comap (fun a : (∀ i, α i) × (∀ i, α i) ↦ (a.1 i, a.2 i)) (𝓤 (α i)) := by
    intro n
    rw [← Pi.uniformity]
    exact hu (ht.mem n)
  choose I hIfin V hV hVeq using fun n ↦ Filter.mem_iInf.1 (hmem n)
  refine ⟨⋃ n, I n, countable_iUnion fun n ↦ (hIfin n).countable, ?_⟩
  intro x y hxy
  refine eq_of_uniformity_basis ht.toHasBasis fun {n} _ ↦ ?_
  have hx : (x, y) ∈ ⋂ i, V n i := by
    refine mem_iInter.2 fun i ↦ ?_
    obtain ⟨s, hs, hsV⟩ := hV n i
    apply hsV
    have hi : x i = y i := hxy i (mem_iUnion.2 ⟨n, i.property⟩)
    simp only [mem_preimage, hi]
    exact refl_mem_uniformity hs
  rw [← hVeq n] at hx
  exact hx

/-- **Mibu's theorem** for the Tychonoff cube: a continuous map `[0, 1]^J → [0, 1]` depends on
countably many coordinates. -/
theorem exists_countable_dependsOn {J : Type*} (g : (J → unitInterval) → unitInterval)
    (hg : Continuous g) : ∃ A : Set J, A.Countable ∧ DependsOn g A :=
  exists_countable_dependsOn_of_compactSpace g hg

end TopologyByExample.CompleteInvariance

end

end _Consolidated_009

-- Source: TbeOp3709/Defs.lean
section _Consolidated_010

/-!
# Vocabulary for regular countably compact spaces with only constant maps

Two properties of a topological space used in the construction of S. Bardyla and A. Osipov,
*On regular κ-bounded spaces admitting only constant continuous mappings into T₁ spaces of
pseudo-character ≤ κ* (arXiv:1912.10423, preprint), in the case `κ = ω`:

* `OmegaBounded X`: the closure of every countable set is compact;
* `TotallyCountablyNormal X`: a closed set contained in the closure of a countable set has, inside
  every open set containing it, an open neighbourhood whose closure is still inside.

`OmegaBounded X` unfolds to the formula `∀ s : Set X, s.Countable → IsCompact (closure s)` used
unnamed in `TopologyByExample.Theorems.OmegaBounded`; it is named here only for brevity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BardylaOsipov

/-- A space is `ω`-bounded if the closure of every countable set is compact. -/
def OmegaBounded (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, s.Countable → IsCompact (closure s)

/-- A space is totally countably normal if every closed set `F` lying in the closure of a
countable set has, inside every open set `U ⊇ F`, an open neighbourhood whose closure lies in
`U`. -/
def TotallyCountablyNormal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → ∀ F : Set X, IsClosed F → F ⊆ closure C →
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U

end TopologyByExample.BardylaOsipov

end

end _Consolidated_010

-- Source: TbeOp4648/PoleGraph.lean
section _Consolidated_011

/-!
# A complete uniform space over a subset of the complex plane

Add a reciprocal coordinate at each missing point to obtain a closed graph.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- The identity coordinate and one reciprocal coordinate per missing point. -/
abbrev Index (S : Set ℂ) := Option ↥(Sᶜ)

/-- Coordinates of a point of the plane in the graph model. -/
def coord (S : Set ℂ) (z : ℂ) : Index S → ℂ
  | none => z
  | some a => (z - a.val)⁻¹

/-- The graph on the prescribed set, with the product subspace uniformity. -/
abbrev PoleSpace (S : Set ℂ) := range (fun x : S ↦ coord S x.val)

/-- Lift a point to the graph. -/
def polePoint {S : Set ℂ} (x : S) : PoleSpace S := ⟨coord S x.val, x, rfl⟩

/-- Every point of the graph comes from the prescribed set. -/
theorem polePoint_surjective (S : Set ℂ) : Function.Surjective (polePoint (S := S)) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

/-- The graph is the common closed solution set of one polynomial equation per pole. -/
theorem isClosed_poleGraph (S : Set ℂ) : IsClosed (range (fun x : S ↦ coord S x.val)) := by
  have heq : range (fun x : S ↦ coord S x.val) =
      ⋂ a : ↥(Sᶜ), {v : Index S → ℂ | (v none - a.val) * v (some a) = 1} := by
    ext v
    constructor
    · rintro ⟨x, rfl⟩
      apply mem_iInter.mpr
      intro a
      have hxa : x.val ≠ a.val := fun h ↦ a.property (h ▸ x.property)
      exact mul_inv_cancel₀ (sub_ne_zero.mpr hxa)
    · intro hv
      have h (a : ↥(Sᶜ)) : (v none - a.val) * v (some a) = 1 := mem_iInter.mp hv a
      have hmem : v none ∈ S := by
        by_contra hn
        simpa only [sub_self, zero_mul, zero_ne_one] using h ⟨v none, hn⟩
      refine ⟨⟨v none, hmem⟩, funext fun i ↦ ?_⟩
      cases i with
      | none => rfl
      | some a =>
        exact ((eq_inv_of_mul_eq_one_right (h a))).symm
  rw [heq]
  exact isClosed_iInter fun a ↦ isClosed_eq
    (((continuous_apply none).sub continuous_const).mul (continuous_apply (some a)))
      continuous_const

/-- The pole graph is complete as a closed subspace of the product. -/
instance (S : Set ℂ) : CompleteSpace (PoleSpace S) := (isClosed_poleGraph S).completeSpace_coe

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end

end

end _Consolidated_011
