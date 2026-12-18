/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Analysis.LocallyConvex.WeakSpace
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Continuity
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Module.WeakDual
public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.List.Basic
public import Mathlib.Data.List.TakeDrop
public import Mathlib.Data.Nat.Init
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Fin.Basic
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.KonigLemma
public import Mathlib.Order.Monotone.Basic
public import Mathlib.Order.Zorn
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Choose
public import Mathlib.Tactic.Common
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Module
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Push
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.ClusterPt
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.OrderClosed

/-!
# `OAI.Analysis.Part01`

Consolidated from 38 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: OAI.Analysis.Nonexpansive.AdaptiveConvexPrefix
section _Consolidated_001

/-!
# Finite convex witnesses for adaptive anchors

Closure of a convex hull is approximated by actual finite convex combinations.
For a sequence, the coefficients can be extended by zero to a whole initial
segment. Removing zero coefficients then preserves their original order.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



open scoped BigOperators
open Set

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- A point of a closed convex hull admits a convex approximation indexed by a
nonempty `Fin` type. The points belong to the original set. -/
theorem closure_convexHull_exists_fin {D : Set X} {x : X}
    (hx : x ∈ closure (convexHull ℝ D)) {τ : ℝ} (hτ : 0 < τ) :
    ∃ (q : ℕ), 0 < q ∧ ∃ (d : Fin q → X) (w : Fin q → ℝ),
      (∀ i, d i ∈ D) ∧ (∀ i, 0 ≤ w i) ∧ (∑ i, w i = 1) ∧
      ‖(∑ i, w i • d i) - x‖ < τ := by
  classical
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx τ hτ
  obtain ⟨ι, hι, w, z, hw, hw1, hz, hzy⟩ :=
    mem_convexHull_iff_exists_fintype.mp hy
  let : Fintype ι := hι
  let e : Fin (Fintype.card ι) ≃ ι := (Fintype.equivFin ι).symm
  have hm : (∑ i : Fin (Fintype.card ι), w (e i)) = 1 := by
    rw [e.sum_comp, hw1]
  have hq : 0 < Fintype.card ι := by
    by_contra h
    have hzero : Fintype.card ι = 0 := Nat.eq_zero_of_not_pos h
    let : IsEmpty ι := Fintype.card_eq_zero_iff.mp hzero
    have : (0 : ℝ) = 1 := by simpa only [Fintype.sum_empty] using hw1
    exact zero_ne_one this
  refine ⟨Fintype.card ι, hq, z ∘ e, w ∘ e, fun i => hz (e i),
    fun i => hw (e i), hm, ?_⟩
  have hv : (∑ i : Fin (Fintype.card ι), w (e i) • z (e i)) = y := by
    exact (e.sum_comp (fun i => w i • z i)).trans hzy
  change ‖(∑ i : Fin (Fintype.card ι), w (e i) • z (e i)) - x‖ < τ
  rw [hv]
  simpa only [dist_eq_norm, norm_sub_rev] using hxy

/-- Extending a finitely supported sum by zero to a natural-number prefix
does not change it. -/
theorem sum_prefix_zero_extension {A : Type*} [AddCommMonoid A]
    (s : Finset ℕ) (f : ℕ → A) :
    (∑ i : Fin (s.sup id + 1), if (i : ℕ) ∈ s then f i else 0) =
      ∑ i ∈ s, f i := by
  classical
  rw [Fin.sum_univ_eq_sum_range (fun i => if i ∈ s then f i else 0) (s.sup id + 1)]
  symm
  calc
    (∑ i ∈ s, f i) = ∑ i ∈ s, if i ∈ s then f i else 0 := by
      apply Finset.sum_congr rfl
      intro i hi
      simp only [ite_eq_left hi]
    _ = ∑ i ∈ Finset.range (s.sup id + 1), if i ∈ s then f i else 0 := by
      apply Finset.sum_subset (Finset.subset_range_sup_succ s)
      intro i _ hi
      simp only [ite_eq_right hi]

/-- A convex approximation from a sequence uses coefficients on an entire
finite prefix; missing indices receive zero weight. -/
theorem closure_convexHull_range_exists_prefix (u : ℕ → X) {x : X}
    (hx : x ∈ closure (convexHull ℝ (range u))) {τ : ℝ} (hτ : 0 < τ) :
    ∃ (N : ℕ), 0 < N ∧ ∃ (β : Fin N → ℝ),
      (∀ i, 0 ≤ β i) ∧ (∑ i, β i = 1) ∧
      ‖(∑ i, β i • u i) - x‖ < τ := by
  classical
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx τ hτ
  rw [convexHull_range_eq_exists_affineCombination] at hy
  obtain ⟨s, w, hw, hw1, hwy⟩ := hy
  let N := s.sup id + 1
  let β : Fin N → ℝ := fun i => if (i : ℕ) ∈ s then w i else 0
  have hm : (∑ i : Fin N, β i) = 1 := by
    exact (sum_prefix_zero_extension s w).trans hw1
  have hv : (∑ i : Fin N, β i • u i) = y := by
    calc
      (∑ i : Fin N, β i • u i) =
          ∑ i : Fin N, if (i : ℕ) ∈ s then w i • u i else 0 := by
        apply Finset.sum_congr rfl
        intro i _
        simp only [β, ite_smul, zero_smul]
      _ = ∑ i ∈ s, w i • u i := sum_prefix_zero_extension s (fun i => w i • u i)
      _ = y := by
        rw [← s.affineCombination_eq_linear_combination u w hw1]
        exact hwy
  refine ⟨N, Nat.succ_pos _, β, ?_, hm, ?_⟩
  · intro i
    by_cases hi : (i : ℕ) ∈ s
    · simpa only [β, ite_eq_left hi] using hw i hi
    · simp only [β, ite_eq_right hi, le_refl]
  · rw [hv]
    simpa only [dist_eq_norm, norm_sub_rev] using hxy

/-- Enumerating a finite subset in increasing order preserves every sum. -/
theorem sum_ordered_finset {N : ℕ} {A : Type*} [AddCommMonoid A]
    (s : Finset (Fin N)) (f : Fin N → A) :
    (∑ j : Fin s.card, f (s.orderEmbOfFin rfl j)) = ∑ i ∈ s, f i := by
  classical
  exact ((s.orderIsoOfFin rfl).toEquiv.sum_comp (fun i : s => f i)).trans
    (Finset.sum_coe_sort s f)

/-- Remove exactly the zero coefficients of a finite convex combination.
The order embedding retains the original prefix order and index bounds. -/
theorem positive_support_reindex {N : ℕ} (u : Fin N → X) (β : Fin N → ℝ)
    (hβ : ∀ i, 0 ≤ β i) (hβ1 : ∑ i, β i = 1) :
    ∃ (q : ℕ), 0 < q ∧ ∃ (e : Fin q ↪o Fin N),
      (∀ j, 0 < β (e j)) ∧ (∑ j, β (e j) = 1) ∧
      (∑ j, β (e j) • u (e j)) = ∑ i, β i • u i := by
  classical
  let s := Finset.univ.filter (fun i => 0 < β i)
  have hz (i : Fin N) (hi : i ∉ s) : β i = 0 := by
    have hn : ¬ 0 < β i := by simpa only [s, Finset.mem_filter,
      Finset.mem_univ, true_and] using hi
    exact le_antisymm (le_of_not_gt hn) (hβ i)
  have hm : (∑ i ∈ s, β i) = 1 := by
    calc
      (∑ i ∈ s, β i) = ∑ i, β i :=
        Finset.sum_subset (Finset.subset_univ s) (fun i _ hi => hz i hi)
      _ = 1 := hβ1
  have hq : 0 < s.card := by
    apply Finset.card_pos.mpr
    by_contra h
    have hs : s = ∅ := Finset.not_nonempty_iff_eq_empty.mp h
    have : (0 : ℝ) = 1 := by simpa only [hs, Finset.sum_empty] using hm
    exact zero_ne_one this
  refine ⟨s.card, hq, s.orderEmbOfFin rfl, ?_, ?_, ?_⟩
  · intro j
    exact (Finset.mem_filter.mp (s.orderEmbOfFin_mem rfl j)).2
  · exact (sum_ordered_finset s β).trans hm
  · exact (sum_ordered_finset s (fun i => β i • u i)).trans
      (Finset.sum_subset (Finset.subset_univ s) (fun i _ hi => by rw [hz i hi, zero_smul]))

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_001

-- Source: OAI.Analysis.Nonexpansive.AdaptiveRun
section _Consolidated_002

/-!
# Successive choices with arbitrary auxiliary state

The state may contain the entire preceding candidate history.  A threshold
is read before the next map is selected; the transition relation supplies
auxiliary choices only after that map is known.  No convex coefficients
are involved in this infinite sequence.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set Filter
open scoped Topology

namespace ReflexiveFixedPoints

universe u v w

/-- A legal infinite sequence exists even when every threshold and every legal
auxiliary transition depends on the whole preceding state.  The caller may
take the state to be a list of all previous candidate records. -/
theorem exists_adaptive_metric_run
    {S : Type u} {M : Type v} {W : Type w} [PseudoMetricSpace W]
    {q : ℕ} (hq : 0 < q) (target : Fin q → W)
    (eval : M → W) (family : ℕ → Set M)
    (threshold : ℕ → S → ℕ)
    (transition : ℕ → S → M → S → Prop) (initial : S)
    (hclosure : ∀ (i : ℕ) (s : S) (r : Fin q),
      target r ∈ closure (eval '' family (threshold i s)))
    (htransition : ∀ (i : ℕ) (s : S) (a : M),
      a ∈ family (threshold i s) → ∃ s', transition i s a s') :
    ∃ (state : ℕ → S) (selected : ℕ → M),
      state 0 = initial ∧ ∀ i,
        selected i ∈ family (threshold i (state i)) ∧
        dist (eval (selected i)) (target ⟨i % q, Nat.mod_lt i hq⟩) <
          1 / ((i : ℝ) + 1) ∧
        transition i (state i) (selected i) (state (i + 1)) := by
  classical
  have hstep (i : ℕ) (s : S) : ∃ (a : M) (s' : S),
      a ∈ family (threshold i s) ∧
      dist (eval a) (target ⟨i % q, Nat.mod_lt i hq⟩) <
        1 / ((i : ℝ) + 1) ∧ transition i s a s' := by
    have hpos : 0 < 1 / ((i : ℝ) + 1) := by positivity
    obtain ⟨y, hy, hdist⟩ := Metric.mem_closure_iff.mp
      (hclosure i s ⟨i % q, Nat.mod_lt i hq⟩) _ hpos
    obtain ⟨a, ha, rfl⟩ := hy
    obtain ⟨s', hs'⟩ := htransition i s a ha
    exact ⟨a, s', ha, by simpa only [dist_comm] using hdist, hs'⟩
  choose pick next hmem hdist hlegal using hstep
  let state : ℕ → S := Nat.rec initial (fun i s => next i s)
  refine ⟨state, fun i => pick i (state i), rfl, ?_⟩
  intro i
  exact ⟨hmem i (state i), hdist i (state i), hlegal i (state i)⟩

/-- Cycling through finitely many targets with a vanishing error gives a
convergent subsequence for each target.  The selected maps and their state
history are otherwise unrestricted. -/
theorem tendsto_cyclic_target
    {W : Type w} [PseudoMetricSpace W] {q : ℕ} (hq : 0 < q)
    (target : Fin q → W) (u : ℕ → W)
    (hclose : ∀ i, dist (u i) (target ⟨i % q, Nat.mod_lt i hq⟩) <
      1 / ((i : ℝ) + 1)) (r : Fin q) :
    Tendsto (fun n : ℕ => u (q * n + r.val)) atTop (𝓝 (target r)) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) ε hε
  refine ⟨N, ?_⟩
  intro n hn
  have hn' : N ≤ q * n + r.val :=
    hn.trans ((Nat.le_mul_of_pos_left n hq).trans (Nat.le_add_right _ _))
  have hsmall : 1 / (((q * n + r.val : ℕ) : ℝ) + 1) < ε := by
    have h := hN (q * n + r.val) hn'
    simpa only [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity :
      0 ≤ 1 / (((q * n + r.val : ℕ) : ℝ) + 1))] using h
  have hindex : (⟨(q * n + r.val) % q, Nat.mod_lt _ hq⟩ : Fin q) = r := by
    apply Fin.ext
    simp only [Nat.add_mod, Nat.mul_mod_right, Nat.mod_eq_of_lt r.isLt, zero_add]
  have h := hclose (q * n + r.val)
  rw [hindex] at h
  exact h.trans hsmall

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_002

-- Source: OAI.Analysis.Nonexpansive.CandidateThreshold
section _Consolidated_003

/-!
# Candidate thresholds chosen before maps

A single integer simultaneously supplies the detector defect scale and
all already fixed ancestor displacement bounds.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



open scoped BigOperators

namespace ReflexiveFixedPoints

/-- The threshold depends only on the current positive budget, detector scale,
and the sum of the displacement constants of the fixed ancestors. -/
theorem exists_candidate_threshold {C δ e : ℝ}
    (hδ : 0 < δ) (he : 0 < e) :
    ∃ m : ℕ, 1 ≤ m ∧ 1 / (m : ℝ) < δ ∧ C / (m : ℝ) ≤ e := by
  obtain ⟨m, hm⟩ := exists_nat_gt (max (1 / δ) (C / e))
  have hδm : 1 / δ < (m : ℝ) := (le_max_left _ _).trans_lt hm
  have hCm : C / e < (m : ℝ) := (le_max_right _ _).trans_lt hm
  have hmpos : (0 : ℝ) < m := (one_div_pos.mpr hδ).trans hδm
  have hmnat : 0 < m := Nat.cast_pos.mp hmpos
  refine ⟨m, hmnat, ?_, ?_⟩
  · apply (div_lt_iff₀ hmpos).2
    have h := (div_lt_iff₀ hδ).1 hδm
    simpa only [mul_comm] using h
  · apply le_of_lt
    apply (div_lt_iff₀ hmpos).2
    have h := (div_lt_iff₀ he).1 hCm
    simpa only [mul_comm] using h

/-- Summing the actual fixed-ancestor displacement estimates preserves their
common approximate-fixed-point defect factor. -/
theorem candidate_ancestor_displacement {A X : Type*} [Fintype A]
    [NormedAddCommGroup X] (G : A → X) (c : A → ℝ) (y : X)
    {defect e : ℝ} {m : ℕ}
    (hc : ∀ a, 0 ≤ c a)
    (hG : ∀ a, ‖G a - y‖ ≤ c a * defect)
    (hdefect : defect ≤ 1 / (m : ℝ))
    (hscale : (∑ a, c a) / (m : ℝ) ≤ e) :
    (∑ a, ‖G a - y‖) ≤ e := by
  calc
    (∑ a, ‖G a - y‖) ≤ ∑ a, c a * defect :=
      Finset.sum_le_sum fun a _ => hG a
    _ = (∑ a, c a) * defect := (Finset.sum_mul _ _ _).symm
    _ ≤ (∑ a, c a) * (1 / (m : ℝ)) :=
      mul_le_mul_of_nonneg_left hdefect (Finset.sum_nonneg fun a _ => hc a)
    _ = (∑ a, c a) / (m : ℝ) := by simp only [div_eq_mul_inv, one_mul]
    _ ≤ e := hscale

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_003

-- Source: OAI.Analysis.Nonexpansive.CommonTerminal
section _Consolidated_004

/-!
# A common terminal index for finitely many detectors

This finite-filter argument chooses one actual index at which all scalar
prediction detectors and the total displacement bound hold.  Its applications
supply the scalar limits by evaluating continuous linear functionals on the
actual weak prediction limits, and supply displacement convergence for the
actual finite collection of node maps.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Filter
open scoped Topology

namespace ReflexiveFixedPoints

/-- Finitely many detector limits and one displacement limit can be met at the
same index.  No uniform lower bound on the positive detector errors is needed. -/
theorem common_terminal_of_tendsto
    {I J : Type*} [Finite I] {l : Filter J} [NeBot l]
    (e a : I → ℝ) (g : I → J → ℝ) (D : J → ℝ) (M : ℝ)
    (he : ∀ i, 0 < e i)
    (ha : ∀ i, 1 - e i ≤ a i)
    (hg : ∀ i, Tendsto (g i) l (𝓝 (a i)))
    (hD : Tendsto D l (𝓝 0)) (hM : 0 < M) :
    ∃ j, (∀ i, 1 - 2 * e i ≤ g i j) ∧ D j ≤ M := by
  have hdet : ∀ᶠ j in l, ∀ i, 1 - 2 * e i ≤ g i j := by
    apply Filter.eventually_all.mpr
    intro i
    have hgap : 1 - 2 * e i < a i := by
      have := he i
      have := ha i
      linarith
    exact ((hg i).eventually_const_lt hgap).mono fun _ hj => le_of_lt hj
  have hdisp : ∀ᶠ j in l, D j ≤ M :=
    (hD.eventually_lt_const hM).mono fun _ hj => le_of_lt hj
  exact (hdet.and hdisp).exists

/-- The displacement may converge in a larger filter, in particular the
cofinite filter contained in a fixed free ultrafilter. -/
theorem common_terminal_of_tendsto_mono
    {I J : Type*} [Finite I] {l l' : Filter J} [NeBot l]
    (hll' : l ≤ l')
    (e a : I → ℝ) (g : I → J → ℝ) (D : J → ℝ) (M : ℝ)
    (he : ∀ i, 0 < e i)
    (ha : ∀ i, 1 - e i ≤ a i)
    (hg : ∀ i, Tendsto (g i) l (𝓝 (a i)))
    (hD : Tendsto D l' (𝓝 0)) (hM : 0 < M) :
    ∃ j, (∀ i, 1 - 2 * e i ≤ g i j) ∧ D j ≤ M :=
  common_terminal_of_tendsto e a g D M he ha hg (hD.mono_left hll') hM

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_004

-- Source: OAI.Analysis.Nonexpansive.FinitePrefixEmbedding
section _Consolidated_005

/-!
# Finite sums over embedded prefixes

A function supported on the image of an embedding can be summed over its
domain. For an ordered retained-candidate embedding, its natural prefix
before a candidate agrees with the prefix of retained nodes before that node.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



namespace ReflexiveFixedPoints.FinitePrefix

open scoped BigOperators

variable {M : Type*} [AddCommMonoid M]

/-- Reindex a finite sum whose summands vanish outside an embedding's image. -/
theorem sum_univ_supported_embedding {A B : Type*} [Fintype A] [Fintype B]
    (e : A ↪ B) (f : B → M)
    (hf : ∀ b, (¬ ∃ a, e a = b) → f b = 0) :
    (∑ b, f b) = ∑ a, f (e a) := by
  classical
  calc
    (∑ b, f b) = ∑ b ∈ Finset.univ.map e, f b := by
      symm
      apply Finset.sum_subset (Finset.subset_univ _)
      intro b _hb hnot
      apply hf b
      rintro ⟨a, rfl⟩
      exact hnot (Finset.mem_map.mpr ⟨a, Finset.mem_univ a, rfl⟩)
    _ = ∑ a, f (e a) := Finset.sum_map _ _ _

/-- The inclusion of an initial finite segment into a larger finite segment. -/
def inclusion {c q : ℕ} (h : q ≤ c) : Fin q ↪ Fin c :=
  Fin.castLEEmb h

@[simp]
theorem inclusion_apply {c q : ℕ} (h : q ≤ c) (i : Fin q) :
    inclusion h i = Fin.castLE h i := rfl

@[simp]
theorem inclusion_val {c q : ℕ} (h : q ≤ c) (i : Fin q) :
    (inclusion h i).val = i.val := rfl

/-- An initial-segment sum is a full sum with the complementary summands zeroed. -/
theorem sum_prefix_eq_sum_cutoff {c q : ℕ} (h : q ≤ c) (f : Fin c → M) :
    (∑ i : Fin q, f (inclusion h i)) =
      ∑ j : Fin c, if j.val < q then f j else 0 := by
  classical
  symm
  calc
    (∑ j : Fin c, if j.val < q then f j else 0) =
        ∑ i : Fin q, if (inclusion h i).val < q then f (inclusion h i) else 0 := by
      apply sum_univ_supported_embedding (inclusion h)
      intro b hb
      apply ite_eq_right
      intro hbq
      apply hb
      refine ⟨⟨b.val, hbq⟩, ?_⟩
      apply Fin.ext
      rfl
    _ = ∑ i : Fin q, f (inclusion h i) := by
      apply Finset.sum_congr rfl
      intro i _hi
      exact ite_eq_left (show (inclusion h i).val < q from i.isLt)

/-- Summing supported candidate data before a retained candidate is exactly
summing the retained data before its retained node. -/
theorem sum_prefix_eq_sum_retained {n c : ℕ} (e : Fin n ↪o Fin c)
    (v : Fin n) (f : Fin c → M)
    (hf : ∀ b, (¬ ∃ a, e a = b) → f b = 0) :
    (∑ i : Fin (e v).val, f (inclusion (e v).isLt.le i)) =
      ∑ w : Fin n, if w < v then f (e w) else 0 := by
  classical
  calc
    (∑ i : Fin (e v).val, f (inclusion (e v).isLt.le i)) =
        ∑ j : Fin c, if j.val < (e v).val then f j else 0 :=
      sum_prefix_eq_sum_cutoff (e v).isLt.le f
    _ = ∑ w : Fin n, if (e w).val < (e v).val then f (e w) else 0 := by
      apply sum_univ_supported_embedding e.toEmbedding
      intro b hb
      simp only [hf b hb, ite_self]
    _ = ∑ w : Fin n, if w < v then f (e w) else 0 := by
      apply Finset.sum_congr rfl
      intro w _hw
      have hcut : (e w).val < (e v).val ↔ w < v := by
        change e w < e v ↔ w < v
        exact e.lt_iff_lt
      simp only [hcut]

end ReflexiveFixedPoints.FinitePrefix

end OAI

end

end _Consolidated_005

-- Source: OAI.Analysis.Nonexpansive.FunctionalVanishing
section _Consolidated_006

/-!
# Vanishing of uniformly bounded functionals on a closed span

Convergence on the generators extends first by linearity to their span,
then by an explicit epsilon estimate to its norm closure. Summable budgets
also vanish along any injective sequence of their actual indices.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



open Filter Topology

namespace ReflexiveFixedPoints

/-- A sequence of functionals of norm at most one that tends to zero on a
set of generators tends to zero at each point of their closed linear span. -/
theorem tendsto_zero_of_mem_closedSpan
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (φ : ℕ → X →L[ℝ] ℝ) (hφ : ∀ n, ‖φ n‖ ≤ 1)
    {s : Set X}
    (hs : ∀ x ∈ s, Tendsto (fun n => φ n x) atTop (𝓝 0))
    {x : X} (hx : x ∈ (Submodule.span ℝ s).topologicalClosure) :
    Tendsto (fun n => φ n x) atTop (𝓝 0) := by
  have hspan : ∀ y ∈ Submodule.span ℝ s,
      Tendsto (fun n => φ n y) atTop (𝓝 0) := by
    intro y hy
    induction hy using Submodule.span_induction with
    | mem y hy => exact hs y hy
    | zero =>
        simpa only [map_zero] using
          (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 0))
    | add y z _ _ hy hz =>
        simpa only [map_add, add_zero] using hy.add hz
    | smul a y _ hy =>
        simpa only [map_smul, smul_zero] using hy.const_smul a
  change x ∈ closure (Submodule.span ℝ s : Set X) at hx
  refine Metric.tendsto_atTop.mpr ?_
  intro ε hε
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx (ε / 2) (half_pos hε)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp (hspan y hy) (ε / 2) (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  have hdist : dist (φ n x) (φ n y) ≤ dist x y := by
    calc
      dist (φ n x) (φ n y) ≤ ‖φ n‖ * dist x y := (φ n).dist_le_opNorm x y
      _ ≤ 1 * dist x y := mul_le_mul_of_nonneg_right (hφ n) dist_nonneg
      _ = dist x y := one_mul _
  calc
    dist (φ n x) 0 ≤ dist (φ n x) (φ n y) + dist (φ n y) 0 := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (hdist.trans_lt hxy) (hN n hn)
    _ = ε := add_halves ε

/-- Summable budgets tend to zero along any injective sequence of indices. -/
theorem summable_budget_tendsto {I : Type*}
    (e : I → ℝ) (he : Summable e)
    (b : ℕ → I) (hb : Function.Injective b) :
    Tendsto (fun n => e (b n)) atTop (𝓝 0) :=
  (he.comp_injective hb).tendsto_atTop_zero

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_006

-- Source: OAI.Analysis.Nonexpansive.GlobalCandidateOrdinals
section _Consolidated_007

/-!
# Global candidate ordinals

Every level reserves its full candidate interval. Retained candidates are
indexed by an order embedding into that interval. Hence rejected candidates
still consume their original ordinal, and labels at distinct levels cannot
collide. None of the arithmetic requires candidate counts to be positive.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



namespace ReflexiveFixedPoints.GlobalCandidateOrdinals

/-- Number of candidate ordinals consumed before a given level. -/
def base (count : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => base count k + count k

@[simp] theorem base_zero (count : ℕ → ℕ) : base count 0 = 0 := rfl

@[simp] theorem base_succ (count : ℕ → ℕ) (k : ℕ) :
    base count (k + 1) = base count k + count k := rfl

/-- Any counter with the candidate-count recurrence is monotone. -/
theorem base_monotone (B count : ℕ → ℕ)
    (hstep : ∀ k, B (k + 1) = B k + count k) : Monotone B := by
  apply monotone_nat_of_le_succ
  intro k
  rw [hstep k]
  omega

theorem base_mono (count : ℕ → ℕ) : Monotone (base count) :=
  base_monotone (base count) count (base_succ count)

variable {size count : ℕ → ℕ}

/-- The original ordinal of a retained entry. -/
def label (B : ℕ → ℕ) (embed : ∀ k, Fin (size k) ↪o Fin (count k))
    (s : Σ k, Fin (size k)) : ℕ := B s.1 + (embed s.1 s.2).val

@[simp] theorem label_mk (B : ℕ → ℕ)
    (embed : ∀ k, Fin (size k) ↪o Fin (count k)) (k : ℕ) (v : Fin (size k)) :
    label B embed ⟨k, v⟩ = B k + (embed k v).val := rfl

theorem base_le_label (B : ℕ → ℕ)
    (embed : ∀ k, Fin (size k) ↪o Fin (count k)) (k : ℕ) (v : Fin (size k)) :
    B k ≤ label B embed ⟨k, v⟩ := by
  simp only [label_mk]
  omega

theorem label_lt_next (B : ℕ → ℕ)
    (hstep : ∀ k, B (k + 1) = B k + count k)
    (embed : ∀ k, Fin (size k) ↪o Fin (count k)) (k : ℕ) (v : Fin (size k)) :
    label B embed ⟨k, v⟩ < B (k + 1) := by
  rw [label_mk, hstep k]
  exact Nat.add_lt_add_left (embed k v).isLt _

/-- Every earlier retained candidate lies before a later level's base. -/
theorem label_lt_of_level_lt (B : ℕ → ℕ)
    (hstep : ∀ k, B (k + 1) = B k + count k)
    (embed : ∀ k, Fin (size k) ↪o Fin (count k)) {k j : ℕ}
    (hkj : k < j) (v : Fin (size k)) : label B embed ⟨k, v⟩ < B j :=
  lt_of_lt_of_le (label_lt_next B hstep embed k v)
    (base_monotone B count hstep (Nat.succ_le_of_lt hkj))

theorem label_lt_of_level_lt_label (B : ℕ → ℕ)
    (hstep : ∀ k, B (k + 1) = B k + count k)
    (embed : ∀ k, Fin (size k) ↪o Fin (count k)) {k j : ℕ}
    (hkj : k < j) (v : Fin (size k)) (w : Fin (size j)) :
    label B embed ⟨k, v⟩ < label B embed ⟨j, w⟩ :=
  lt_of_lt_of_le (label_lt_of_level_lt B hstep embed hkj v)
    (base_le_label B embed j w)

/-- Labels distinguish both levels and retained entries within a level. -/
theorem label_injective (B : ℕ → ℕ)
    (hstep : ∀ k, B (k + 1) = B k + count k)
    (embed : ∀ k, Fin (size k) ↪o Fin (count k)) :
    Function.Injective
      (fun s : Σ k, Fin (size k) => B s.1 + (embed s.1 s.2).val) := by
  rintro ⟨k, v⟩ ⟨j, w⟩ h
  have hk : k = j := by
    rcases lt_trichotomy k j with hkj | hkj | hkj
    · have hlt := label_lt_of_level_lt_label B hstep embed hkj v w
      exact False.elim ((ne_of_lt hlt) h)
    · exact hkj
    · have hlt := label_lt_of_level_lt_label B hstep embed hkj w v
      exact False.elim ((ne_of_lt hlt) h.symm)
  subst j
  change B k + (embed k v).val = B k + (embed k w).val at h
  have hv : (embed k v).val = (embed k w).val := Nat.add_left_cancel h
  have hvw : v = w := (embed k).injective (Fin.ext hv)
  subst w
  rfl

end ReflexiveFixedPoints.GlobalCandidateOrdinals

end OAI

end

end _Consolidated_007

-- Source: OAI.Analysis.Nonexpansive.ListRunPrefix
section _Consolidated_008

/-!
# Prefix preservation in an append-only list sequence

Each step appends a finite list to the preceding state. The accumulated
length is a finite sum, and all earlier entries retain their original indices.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



namespace ReflexiveFixedPoints.ListRunPrefix

open scoped BigOperators

variable {R : Type*}

/-- Starting from the empty list, the length is the sum of all appended lengths. -/
theorem length_eq_sum (state extra : ℕ → List R)
    (hzero : state 0 = [])
    (hstep : ∀ n, state (n + 1) = state n ++ extra n) (n : ℕ) :
    (state n).length = ∑ i ∈ Finset.range n, (extra i).length := by
  induction n with
  | zero => simp only [hzero, List.length_nil, Finset.range_zero, Finset.sum_empty]
  | succ n ih =>
      rw [hstep n, List.length_append, Finset.sum_range_succ, ih]

/-- Every earlier state is an actual initial segment of every later state. -/
theorem prefix_of_le (state extra : ℕ → List R)
    (hstep : ∀ n, state (n + 1) = state n ++ extra n)
    {i j : ℕ} (h : i ≤ j) :
    state i <+: state j := by
  induction h using Nat.leRec with
  | refl => exact List.prefix_rfl
  | @le_succ_of_le j h ih =>
      rw [hstep j]
      exact ih.trans (List.prefix_append (state j) (extra j))

/-- Lengths cannot decrease along the append sequence. -/
theorem length_le_of_le (state extra : ℕ → List R)
    (hstep : ∀ n, state (n + 1) = state n ++ extra n)
    {i j : ℕ} (h : i ≤ j) :
    (state i).length ≤ (state j).length :=
  (prefix_of_le state extra hstep h).length_le

/-- Taking the earlier length from a later state recovers the earlier state. -/
theorem take_eq_of_le (state extra : ℕ → List R)
    (hstep : ∀ n, state (n + 1) = state n ++ extra n)
    {i j : ℕ} (h : i ≤ j) :
    (state j).take ((state i).length) = state i :=
  (List.prefix_iff_eq_take.mp (prefix_of_le state extra hstep h)).symm

/-- An existing entry has the same value at the same natural index at every
later time. The later index bound follows from the proved length inequality. -/
theorem getElem_eq_of_le (state extra : ℕ → List R)
    (hstep : ∀ n, state (n + 1) = state n ++ extra n)
    {i j t : ℕ} (h : i ≤ j) (ht : t < (state i).length) :
    (state j)[t]'(Nat.lt_of_lt_of_le ht (length_le_of_le state extra hstep h)) =
      (state i)[t]'ht :=
  ((prefix_of_le state extra hstep h).getElem ht).symm

end ReflexiveFixedPoints.ListRunPrefix

end OAI

end

end _Consolidated_008

-- Source: OAI.Analysis.Nonexpansive.Model
section _Consolidated_009

/-!
# The original-norm fixed-point property

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

universe u

variable (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Surjectivity of the canonical map into the continuous bidual. -/
def CanonicallyReflexive : Prop :=
  Function.Surjective (NormedSpace.inclusionInDoubleDual ℝ X)

variable {X}

/-- Nonexpansiveness is measured in the original ambient norm. -/
def NonexpansiveOn (C : Set X) (F : C → C) : Prop :=
  ∀ a b : C, ‖(F a : X) - (F b : X)‖ ≤ ‖(a : X) - (b : X)‖

/-- Every nonexpansive selfmap of every nonempty closed bounded convex set
has a fixed point, in the norm already carried by `X`. -/
def HasNonexpansiveFixedPointProperty (X : Type u)
    [NormedAddCommGroup X] [NormedSpace ℝ X] : Prop :=
  ∀ (C : Set X), C.Nonempty → IsClosed C → Bornology.IsBounded C →
    Convex ℝ C → ∀ F : C → C, NonexpansiveOn C F → ∃ a : C, F a = a

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_009

-- Source: OAI.Analysis.Nonexpansive.Basic
section _Consolidated_010

/-!
# Actual norm and weak carriers for the fixed point argument

The public reflexivity predicate uses the continuous bidual.  All maps on
convex sets use their norm subtypes.  Weak convergence takes place on a
separate subtype of `WeakSpace`, so it cannot alter the given norm.
The data structures record conclusions of the reduction from actual
fixed-point-free counterexamples.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set TopologicalSpace
open scoped Pointwise

namespace ReflexiveFixedPoints

universe u

variable (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X]

variable {X}

/-- The weak carrier is distinct from the norm subtype `K`. -/
abbrev WeakCarrier (K : Set X) :=
  {x : WeakSpace ℝ X // (toWeakSpace ℝ X).symm x ∈ K}

/-- Change only the carrier; both representatives denote the same point. -/
def normToWeak (K : Set X) : K ≃ WeakCarrier K where
  toFun x := ⟨toWeakSpace ℝ X x, by simp only [LinearEquiv.symm_apply_apply, Subtype.coe_prop]⟩
  invFun x := ⟨(toWeakSpace ℝ X).symm x, x.property⟩
  left_inv x := by ext; simp only [LinearEquiv.symm_apply_apply]
  right_inv x := by ext; simp only [LinearEquiv.apply_symm_apply]

@[simp] theorem normToWeak_val (K : Set X) (x : K) :
    ((normToWeak K x : WeakCarrier K) : WeakSpace ℝ X) = toWeakSpace ℝ X x := rfl

@[simp] theorem normToWeak_symm_val (K : Set X) (x : WeakCarrier K) :
    ((normToWeak K).symm x : X) = (toWeakSpace ℝ X).symm x := rfl

/-- Actual weak compactness in the ambient weak topology. -/
def WeaklyCompact (K : Set X) : Prop :=
  IsCompact ((toWeakSpace ℝ X) '' K)

/-- Actual weak closedness in the ambient weak topology. -/
def WeaklyClosed (K : Set X) : Prop :=
  IsClosed ((toWeakSpace ℝ X) '' K)

/-- The norm-closed linear span of the actual differences. -/
def differenceSpan (K : Set X) : Submodule ℝ X :=
  (Submodule.span ℝ (K - K)).topologicalClosure

/-- The entire closed unit ball of the difference span, viewed in `X`. -/
def differenceBall (K : Set X) : Set X :=
  {x | x ∈ differenceSpan K ∧ ‖x‖ ≤ 1}

/-- Invariance for an ambient subset under a map of the norm subtype. -/
def InvariantSubset (K : Set X) (T : K → K) (s : Set X) : Prop :=
  ∀ x : K, (x : X) ∈ s → (T x : X) ∈ s

/-- Minimality concerns genuine norm-closed convex invariant subsets. -/
def MinimalInvariant (K : Set X) (T : K → K) : Prop :=
  ∀ s : Set X, s ⊆ K → s.Nonempty → IsClosed s → Convex ℝ s →
    InvariantSubset K T s → s = K

/-- Structural conclusions obtained from a genuine fixed-point-free map. -/
structure MinimalInvariantData where
  K : Set X
  nonempty : K.Nonempty
  closed : IsClosed K
  bounded : Bornology.IsBounded K
  convex : Convex ℝ K
  separable : IsSeparable K
  weak_compact : WeaklyCompact K
  T : K → K
  nonexpansive : LipschitzWith 1 T
  no_fixed : ∀ x : K, T x ≠ x
  minimal : MinimalInvariant K T

/-- The normalized reduction data, still in the original ambient norm.
The normalization producer uses an actual scalar homothety of the set. -/
structure NormalizedMinimalData extends MinimalInvariantData (X := X) where
  diam_one : Metric.diam K = 1
  z : ℕ → K
  dense_z : DenseRange z
  weak_metrizable : MetrizableSpace (WeakCarrier K)
  weak_ball_compact : WeaklyCompact (differenceBall K)

namespace MinimalInvariantData

instance (D : MinimalInvariantData (X := X)) : Nonempty D.K := D.nonempty.to_subtype

instance (D : MinimalInvariantData (X := X)) [CompleteSpace X] : CompleteSpace D.K :=
  D.closed.completeSpace_coe

end MinimalInvariantData

namespace NormalizedMinimalData

instance (D : NormalizedMinimalData (X := X)) : Nonempty D.K := D.nonempty.to_subtype

instance (D : NormalizedMinimalData (X := X)) [CompleteSpace X] : CompleteSpace D.K :=
  D.closed.completeSpace_coe

/-- Every pair of points is at distance at most the normalized diameter. -/
theorem norm_sub_le_one (D : NormalizedMinimalData (X := X)) (x y : D.K) :
    ‖(x : X) - (y : X)‖ ≤ 1 := by
  rw [← dist_eq_norm, ← D.diam_one]
  exact Metric.dist_le_diam_of_mem D.bounded x.property y.property

end NormalizedMinimalData

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_010

-- Source: OAI.Analysis.Nonexpansive.AdaptiveSelection
section _Consolidated_011

/-!
# Finite adaptive return to an anchor

The tail closures and the anchor's closed-convex-hull membership are the
actual analytic input to this helper.  The anchor construction proves
those inputs for the actual resolvent tails.  The arbitrary state below
can retain every earlier candidate and its auxiliary detector, including
the candidates which eventually receive coefficient zero.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints

universe u v w

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Every weak limit of points from a sequence lies in the norm-closed
convex hull of that sequence.  This uses weak closedness of a convex norm
closure, not weak continuity of any nonlinear map. -/
theorem mem_closedConvexHull_of_weak_subsequence
    (u : ℕ → X) (j : ℕ → ℕ) {d : X}
    (h : Tendsto (fun n => toWeakSpace ℝ X (u (j n))) atTop
      (𝓝 (toWeakSpace ℝ X d))) :
    d ∈ closure (convexHull ℝ (range u)) := by
  let C := closure (convexHull ℝ (range u))
  have hconv : Convex ℝ (convexHull ℝ (range u)) := convex_convexHull _ _
  have hclosed : IsClosed ((toWeakSpace ℝ X) '' C) := by
    dsimp only [C]
    rw [hconv.toWeakSpace_closure ℝ]
    exact isClosed_closure
  have hd : toWeakSpace ℝ X d ∈ (toWeakSpace ℝ X) '' C :=
    hclosed.mem_of_tendsto h (Filter.Eventually.of_forall fun n =>
      ⟨u (j n), subset_closure (subset_convexHull ℝ (range u)
        (mem_range_self (j n))), rfl⟩)
  obtain ⟨a, ha, heq⟩ := hd
  have : a = d := (toWeakSpace ℝ X).injective heq
  simpa only [this] using ha

/-- Fully state-dependent finite selection.  Every threshold is read from
the preceding state, and the legal next state is chosen after the map.
Only after a finite prefix has been obtained are its coefficients chosen.

The returned selected list includes every candidate, including those of
zero weight.  `positive_support_reindex` separately extracts the retained
children in their original order without changing this full history. -/
theorem adaptive_finite_selection
    {K : Set X} [TopologicalSpace.MetrizableSpace (WeakCarrier K)]
    {M : Type v} {S : Type w}
    (eval : M → K) (family : ℕ → Set M) (x : K) (D : Set X)
    (hDK : D ⊆ K)
    (hx : (x : X) ∈ closure (convexHull ℝ D))
    (hD : ∀ m, 1 ≤ m → ∀ d : D,
      normToWeak K ⟨d, hDK d.property⟩ ∈
        closure ((fun a => normToWeak K (eval a)) '' family m))
    (threshold : ℕ → S → ℕ)
    (hthreshold : ∀ i s, 1 ≤ threshold i s)
    (transition : ℕ → S → M → S → Prop) (initial : S)
    (htransition : ∀ i s a,
      a ∈ family (threshold i s) → ∃ s', transition i s a s')
    {τ : ℝ} (hτ : 0 < τ) :
    ∃ (N : ℕ), 0 < N ∧
      ∃ (state : Fin (N + 1) → S) (selected : Fin N → M)
        (β : Fin N → ℝ),
        state ⟨0, Nat.succ_pos N⟩ = initial ∧
        (∀ i : Fin N,
          selected i ∈ family (threshold i (state i.castSucc)) ∧
          transition i (state i.castSucc) (selected i) (state i.succ)) ∧
        (∀ i, 0 ≤ β i) ∧ (∑ i, β i = 1) ∧
        ‖(∑ i, β i • (eval (selected i) : X)) - (x : X)‖ < τ := by
  classical
  let : MetricSpace (WeakCarrier K) :=
    TopologicalSpace.metrizableSpaceMetric (WeakCarrier K)
  have hhalf : 0 < τ / 2 := half_pos hτ
  obtain ⟨q, hq, d, lam, hdD, hlam, hlam1, havg⟩ :=
    closure_convexHull_exists_fin hx hhalf
  let target : Fin q → WeakCarrier K :=
    fun r => normToWeak K ⟨d r, hDK (hdD r)⟩
  let weval : M → WeakCarrier K := fun a => normToWeak K (eval a)
  have hclosure (i : ℕ) (s : S) (r : Fin q) :
      target r ∈ closure (weval '' family (threshold i s)) :=
    hD (threshold i s) (hthreshold i s) ⟨d r, hdD r⟩
  obtain ⟨states, selected, hstart, hrun⟩ :=
    exists_adaptive_metric_run hq target weval family threshold transition initial
      hclosure htransition
  let u : ℕ → X := fun i => eval (selected i)
  have htarget (r : Fin q) : d r ∈ closure (convexHull ℝ (range u)) := by
    have ht : Tendsto (fun n : ℕ => weval (selected (q * n + r.val)))
        atTop (𝓝 (target r)) :=
      tendsto_cyclic_target hq target (fun i => weval (selected i))
        (fun i => (hrun i).2.1) r
    have hw := (continuous_subtypeVal.tendsto (target r)).comp ht
    apply mem_closedConvexHull_of_weak_subsequence u (fun n => q * n + r.val)
    simpa only [u, target, weval, Function.comp_def, normToWeak_val] using hw
  have havgmem : (∑ r, lam r • d r) ∈ closure (convexHull ℝ (range u)) := by
    have hmem : (∑ r, lam r • d r) ∈ convexHull ℝ (range d) :=
      mem_convexHull_of_exists_fintype lam d hlam hlam1 (fun i => mem_range_self i) rfl
    apply convexHull_min (t := closure (convexHull ℝ (range u))) ?_
      (convex_convexHull ℝ (range u)).closure hmem
    rintro a ⟨r, rfl⟩
    exact htarget r
  obtain ⟨N, hN, β, hβ, hβ1, hnear⟩ :=
    closure_convexHull_range_exists_prefix u havgmem hhalf
  refine ⟨N, hN, (fun i => states i), (fun i => selected i), β,
    hstart, ?_, hβ, hβ1, ?_⟩
  · intro i
    exact ⟨(hrun i).1, (hrun i).2.2⟩
  · change ‖(∑ i : Fin N, β i • u i) - (x : X)‖ < τ
    calc
      ‖(∑ i : Fin N, β i • u i) - (x : X)‖ ≤
          ‖(∑ i : Fin N, β i • u i) - (∑ r, lam r • d r)‖ +
          ‖(∑ r, lam r • d r) - (x : X)‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ < τ / 2 + τ / 2 := add_lt_add hnear havg
      _ = τ := add_halves τ

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_011

-- Source: OAI.Analysis.Nonexpansive.AdaptiveParentReturn
section _Consolidated_012

/-!
# Finite parent returns with their full adaptive history

The finite return is obtained from `adaptive_finite_selection`.  Its full
candidate list and all successive states remain available, including the
candidates of coefficient zero.  A separate order embedding identifies
exactly the positive coefficients used as retained children.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set
open scoped Topology BigOperators

namespace ReflexiveFixedPoints

universe u v w

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Ordered positive-support extraction, including its exact range. -/
theorem positive_support_reindex_exact {N : ℕ}
    (u : Fin N → X) (β : Fin N → ℝ)
    (hβ : ∀ i, 0 ≤ β i) (hβ1 : ∑ i, β i = 1) :
    ∃ (q : ℕ), 0 < q ∧ ∃ (e : Fin q ↪o Fin N),
      (∀ j, 0 < β (e j)) ∧ (∑ j, β (e j) = 1) ∧
      ((∑ j, β (e j) • u (e j)) = ∑ i, β i • u i) ∧
      ∀ i, (∃ j, e j = i) ↔ 0 < β i := by
  classical
  let s := Finset.univ.filter (fun i => 0 < β i)
  have hz (i : Fin N) (hi : i ∉ s) : β i = 0 := by
    have hn : ¬ 0 < β i := by
      simpa only [s, Finset.mem_filter, Finset.mem_univ, true_and] using hi
    exact le_antisymm (le_of_not_gt hn) (hβ i)
  have hm : (∑ i ∈ s, β i) = 1 := by
    calc
      (∑ i ∈ s, β i) = ∑ i, β i :=
        Finset.sum_subset (Finset.subset_univ s) (fun i _ hi => hz i hi)
      _ = 1 := hβ1
  have hq : 0 < s.card := by
    apply Finset.card_pos.mpr
    by_contra h
    have hs : s = ∅ := Finset.not_nonempty_iff_eq_empty.mp h
    have : (0 : ℝ) = 1 := by
      simpa only [hs, Finset.sum_empty] using hm
    exact zero_ne_one this
  refine ⟨s.card, hq, s.orderEmbOfFin rfl, ?_, ?_, ?_, ?_⟩
  · intro j
    exact (Finset.mem_filter.mp (s.orderEmbOfFin_mem rfl j)).2
  · exact (sum_ordered_finset s β).trans hm
  · exact (sum_ordered_finset s (fun i => β i • u i)).trans
      (Finset.sum_subset (Finset.subset_univ s)
        (fun i _ hi => by rw [hz i hi, zero_smul]))
  · intro i
    change i ∈ Set.range (s.orderEmbOfFin rfl) ↔ 0 < β i
    rw [Finset.range_orderEmbOfFin]
    change i ∈ s ↔ 0 < β i
    simp only [s, Finset.mem_filter, Finset.mem_univ, true_and]

/-- A finite return to one parent.  `state` and `selected` describe the
entire legal sequence.  `retain` extracts exactly its positive coefficients in
the original order, without discarding any of the stored transitions. -/
structure AdaptiveParentReturn {K : Set X} {M : Type v} {S : Type w}
    (eval : M → K) (family : ℕ → Set M) (x : K)
    (threshold : ℕ → S → ℕ)
    (transition : ℕ → S → M → S → Prop) (initial : S) (τ : ℝ) where
  N : ℕ
  N_pos : 0 < N
  state : Fin (N + 1) → S
  selected : Fin N → M
  β : Fin N → ℝ
  start : state ⟨0, Nat.succ_pos N⟩ = initial
  legal : ∀ i : Fin N,
    selected i ∈ family (threshold i (state i.castSucc)) ∧
      transition i (state i.castSucc) (selected i) (state i.succ)
  β_nonneg : ∀ i, 0 ≤ β i
  β_sum : ∑ i, β i = 1
  near : ‖(∑ i, β i • (eval (selected i) : X)) - (x : X)‖ < τ
  q : ℕ
  q_pos : 0 < q
  retain : Fin q ↪o Fin N
  retained_pos : ∀ j, 0 < β (retain j)
  retained_sum : ∑ j, β (retain j) = 1
  retained_average :
    (∑ j, β (retain j) • (eval (selected (retain j)) : X)) =
      ∑ i, β i • (eval (selected i) : X)
  retain_range : ∀ i, (∃ j, retain j = i) ↔ 0 < β i

/-- The retained children have the same return estimate as the full sequence. -/
theorem AdaptiveParentReturn.retained_near
    {K : Set X} {M : Type v} {S : Type w}
    {eval : M → K} {family : ℕ → Set M} {x : K}
    {threshold : ℕ → S → ℕ}
    {transition : ℕ → S → M → S → Prop} {initial : S} {τ : ℝ}
    (r : AdaptiveParentReturn eval family x threshold transition initial τ) :
    ‖(∑ j, r.β (r.retain j) • (eval (r.selected (r.retain j)) : X)) -
      (x : X)‖ < τ := by
  rw [r.retained_average]
  exact r.near

/-- Actual finite parent returns exist by adaptive finite selection and
ordered support extraction; no finite-return law is assumed. -/
theorem adaptive_parent_return_nonempty
    {K : Set X} [TopologicalSpace.MetrizableSpace (WeakCarrier K)]
    {M : Type v} {S : Type w}
    (eval : M → K) (family : ℕ → Set M) (x : K) (D : Set X)
    (hDK : D ⊆ K)
    (hx : (x : X) ∈ closure (convexHull ℝ D))
    (hD : ∀ m, 1 ≤ m → ∀ d : D,
      normToWeak K ⟨d, hDK d.property⟩ ∈
        closure ((fun a => normToWeak K (eval a)) '' family m))
    (threshold : ℕ → S → ℕ)
    (hthreshold : ∀ i s, 1 ≤ threshold i s)
    (transition : ℕ → S → M → S → Prop) (initial : S)
    (htransition : ∀ i s a,
      a ∈ family (threshold i s) → ∃ s', transition i s a s')
    {τ : ℝ} (hτ : 0 < τ) :
    Nonempty (AdaptiveParentReturn eval family x threshold transition initial τ) := by
  obtain ⟨N, hN, state, selected, β, hstart, hlegal, hβ, hβ1, hnear⟩ :=
    adaptive_finite_selection eval family x D hDK hx hD threshold hthreshold
      transition initial htransition hτ
  obtain ⟨q, hq, retain, hpos, hsum, havg, hrange⟩ :=
    positive_support_reindex_exact (fun i => (eval (selected i) : X)) β hβ hβ1
  exact ⟨{
    N := N
    N_pos := hN
    state := state
    selected := selected
    β := β
    start := hstart
    legal := hlegal
    β_nonneg := hβ
    β_sum := hβ1
    near := hnear
    q := q
    q_pos := hq
    retain := retain
    retained_pos := hpos
    retained_sum := hsum
    retained_average := havg
    retain_range := hrange
  }⟩

/-- Choose the proved finite parent return, retaining all its witnesses. -/
def adaptive_parent_return
    {K : Set X} [TopologicalSpace.MetrizableSpace (WeakCarrier K)]
    {M : Type v} {S : Type w}
    (eval : M → K) (family : ℕ → Set M) (x : K) (D : Set X)
    (hDK : D ⊆ K)
    (hx : (x : X) ∈ closure (convexHull ℝ D))
    (hD : ∀ m, 1 ≤ m → ∀ d : D,
      normToWeak K ⟨d, hDK d.property⟩ ∈
        closure ((fun a => normToWeak K (eval a)) '' family m))
    (threshold : ℕ → S → ℕ)
    (hthreshold : ∀ i s, 1 ≤ threshold i s)
    (transition : ℕ → S → M → S → Prop) (initial : S)
    (htransition : ∀ i s a,
      a ∈ family (threshold i s) → ∃ s', transition i s a s')
    {τ : ℝ} (hτ : 0 < τ) :
    AdaptiveParentReturn eval family x threshold transition initial τ :=
  Classical.choice (adaptive_parent_return_nonempty eval family x D hDK hx hD
    threshold hthreshold transition initial htransition hτ)

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_012

-- Source: OAI.Analysis.Nonexpansive.DenseDifferences
section _Consolidated_013

/-!
# Dense pairwise differences in the norm-closed difference span

All closures use the given norm topology. Density in the norm subtype of `K`
is transported through the continuous subtraction map on `K × K`.
No completeness, convexity, closedness or compactness assumption is needed.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



open scoped Pointwise

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}

theorem pairwiseDifferences_subset_sub {X : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] {K : Set X} (z : ℕ → K) :
    Set.range (fun ij : ℕ × ℕ => (z ij.1 : X) - (z ij.2 : X)) ⊆ K - K := by
  rintro _ ⟨ij, rfl⟩
  exact Set.sub_mem_sub (z ij.1).property (z ij.2).property

/-- Every actual difference is approximated by differences of the dense sequence. -/
theorem pairwiseDifferences_subset_closure {X : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] {K : Set X} (z : ℕ → K) (hz : DenseRange z) :
    K - K ⊆ closure (Set.range (fun ij : ℕ × ℕ => (z ij.1 : X) - (z ij.2 : X))) := by
  let q : K × K → X := fun p => (p.1 : X) - (p.2 : X)
  have hq : Continuous q :=
    (continuous_subtypeVal.comp continuous_fst).sub
      (continuous_subtypeVal.comp continuous_snd)
  have hmaps : Set.MapsTo q (Set.range (Prod.map z z))
      (Set.range (fun ij : ℕ × ℕ => (z ij.1 : X) - (z ij.2 : X))) := by
    rintro _ ⟨ij, rfl⟩
    exact ⟨ij, rfl⟩
  intro d hd
  obtain ⟨x, hx, y, hy, rfl⟩ := Set.mem_sub.mp hd
  exact hmaps.closure hq ((hz.prodMap hz) (⟨x, hx⟩, ⟨y, hy⟩))

/-- The sampled pairwise differences generate the entire norm-closed difference span. -/
theorem closure_span_pairwiseDifferences (z : ℕ → K) (hz : DenseRange z) :
    (Submodule.span ℝ
      (Set.range (fun ij : ℕ × ℕ => (z ij.1 : X) - (z ij.2 : X)))).topologicalClosure =
      (Submodule.span ℝ (K - K)).topologicalClosure := by
  apply le_antisymm
  · exact Submodule.topologicalClosure_mono
      (Submodule.span_mono (pairwiseDifferences_subset_sub z))
  · apply (Submodule.span ℝ (K - K)).topologicalClosure_minimal
    · apply Submodule.span_le.mpr
      exact (pairwiseDifferences_subset_closure z hz).trans
        (Submodule.closure_subset_topologicalClosure_span _)
    · exact Submodule.isClosed_topologicalClosure _

/-- The same equality with the shared reduction carrier. -/
theorem closure_span_pairwiseDifferences_eq_differenceSpan
    (z : ℕ → K) (hz : DenseRange z) :
    (Submodule.span ℝ
      (Set.range (fun ij : ℕ × ℕ => (z ij.1 : X) - (z ij.2 : X)))).topologicalClosure =
      differenceSpan K :=
  closure_span_pairwiseDifferences z hz

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_013

-- Source: OAI.Analysis.Nonexpansive.Diametral
section _Consolidated_014

/-!
# The Goebel–Karlovitz diameter lemma

The proof uses actual eventual-radius sublevel sets in place of numerical
limsups. Their closedness, convexity, and invariance are proved below.
Weak compactness supplies a cluster point in actual weakly closed norm balls.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set Filter Topology

namespace ReflexiveFixedPoints.NormalizedMinimalData

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The image of a minimal invariant set has the whole set as its closed convex hull. -/
theorem image_hull_eq (D : NormalizedMinimalData (X := X)) :
    closure (convexHull ℝ (Set.range (fun x : D.K => (D.T x : X)))) = D.K := by
  let A := closure (convexHull ℝ (Set.range (fun x : D.K => (D.T x : X))))
  have hAK : A ⊆ D.K := by
    apply closure_minimal _ D.closed
    apply convexHull_min _ D.convex
    rintro _ ⟨x, rfl⟩
    exact (D.T x).property
  have himage (x : D.K) : (D.T x : X) ∈ A :=
    subset_closure (subset_convexHull ℝ _ (Set.mem_range_self x))
  apply D.minimal A hAK
  · obtain ⟨x, hx⟩ := D.nonempty
    exact ⟨D.T ⟨x, hx⟩, himage ⟨x, hx⟩⟩
  · exact isClosed_closure
  · exact (convex_convexHull ℝ _).closure
  · intro x _
    exact himage x

private def eventualRadius (D : NormalizedMinimalData (X := X))
    (u : ℕ → D.K) (r : ℝ) : Set X :=
  {z | z ∈ D.K ∧ ∀ ε > 0, ∀ᶠ n in atTop, dist z (u n : X) ≤ r + ε}

private theorem eventualRadius_closed (D : NormalizedMinimalData (X := X))
    (u : ℕ → D.K) (r : ℝ) : IsClosed (eventualRadius D u r) := by
  apply isClosed_of_closure_subset
  intro z hz
  have hzK : z ∈ D.K :=
    D.closed.closure_subset (closure_mono (s := eventualRadius D u r) (fun _ hx => hx.1) hz)
  refine ⟨hzK, ?_⟩
  intro ε hε
  obtain ⟨w, hw, hzw⟩ := Metric.mem_closure_iff.mp hz (ε / 2) (half_pos hε)
  filter_upwards [hw.2 (ε / 2) (half_pos hε)] with n hn
  have htri := dist_triangle z w (u n : X)
  linarith

private theorem eventualRadius_convex (D : NormalizedMinimalData (X := X))
    (u : ℕ → D.K) (r : ℝ) : Convex ℝ (eventualRadius D u r) := by
  intro x hx y hy a b ha hb hab
  refine ⟨D.convex hx.1 hy.1 ha hb hab, ?_⟩
  intro ε hε
  filter_upwards [hx.2 ε hε, hy.2 ε hε] with n hxn hyn
  calc
    dist (a • x + b • y) (u n : X) ≤
        a * dist x (u n : X) + b * dist y (u n : X) :=
      (convexOn_dist (u n : X) D.convex).2 hx.1 hy.1 ha hb hab
    _ ≤ a * (r + ε) + b * (r + ε) :=
      add_le_add (mul_le_mul_of_nonneg_left hxn ha) (mul_le_mul_of_nonneg_left hyn hb)
    _ = r + ε := by rw [← add_mul, hab, one_mul]

private theorem eventualRadius_invariant (D : NormalizedMinimalData (X := X))
    (u : ℕ → D.K) (r : ℝ)
    (hu : Tendsto (fun n => ‖(D.T (u n) : X) - (u n : X)‖) atTop (𝓝 0)) :
    InvariantSubset D.K D.T (eventualRadius D u r) := by
  intro z hz
  refine ⟨(D.T z).property, ?_⟩
  intro ε hε
  have hsmall : ∀ᶠ n in atTop, ‖(D.T (u n) : X) - (u n : X)‖ < ε / 2 :=
    hu.eventually (Iio_mem_nhds (half_pos hε))
  filter_upwards [hz.2 (ε / 2) (half_pos hε), hsmall] with n hzn hdef
  have hnon : dist (D.T z : X) (D.T (u n) : X) ≤ dist (z : X) (u n : X) := by
    simpa only [Subtype.dist_eq, NNReal.coe_one, one_mul] using D.nonexpansive.dist_le_mul z (u n)
  have htri := dist_triangle (D.T z : X) (D.T (u n) : X) (u n : X)
  rw [dist_eq_norm (D.T (u n) : X) (u n : X)] at htri
  linarith

private theorem weak_closedBall (z : X) (r : ℝ) :
    IsClosed ((toWeakSpace ℝ X) '' Metric.closedBall z r) := by
  apply closure_eq_iff_isClosed.mp
  rw [← (convex_closedBall z r).toWeakSpace_closure ℝ,
    Metric.isClosed_closedBall.closure_eq]

private def centerSet (D : NormalizedMinimalData (X := X)) (r : ℝ) : Set X :=
  D.K ∩ ⋂ w : D.K, Metric.closedBall (w : X) r

private theorem centerSet_invariant (D : NormalizedMinimalData (X := X)) (r : ℝ) :
    InvariantSubset D.K D.T (centerSet D r) := by
  intro z hz
  refine ⟨(D.T z).property, Set.mem_iInter.mpr ?_⟩
  intro w
  have hball : D.K ⊆ Metric.closedBall (D.T z : X) r := by
    refine D.image_hull_eq.ge.trans ?_
    apply closure_minimal _ Metric.isClosed_closedBall
    apply convexHull_min _ (convex_closedBall _ _)
    rintro _ ⟨v, rfl⟩
    have hzv : dist (z : X) (v : X) ≤ r :=
      Metric.mem_closedBall.mp (Set.mem_iInter.mp hz.2 v)
    have hnon : dist (D.T z : X) (D.T v : X) ≤ dist (z : X) (v : X) := by
      simpa only [Subtype.dist_eq, NNReal.coe_one, one_mul] using D.nonexpansive.dist_le_mul z v
    exact Metric.mem_closedBall.mpr (by rw [dist_comm]; exact hnon.trans hzv)
  have hw := Metric.mem_closedBall.mp (hball w.property)
  exact Metric.mem_closedBall.mpr (by simpa only [dist_comm] using hw)

private theorem one_le_radius_of_bounded_afps (D : NormalizedMinimalData (X := X))
    (u : ℕ → D.K)
    (hu : Tendsto (fun n => ‖(D.T (u n) : X) - (u n : X)‖) atTop (𝓝 0))
    (r : ℝ) (z : D.K) (hz : ∀ n, dist (z : X) (u n : X) ≤ r) : 1 ≤ r := by
  have hA : eventualRadius D u r = D.K := by
    apply D.minimal (eventualRadius D u r) (fun _ hx => hx.1)
    · refine ⟨z, z.property, ?_⟩
      intro ε hε
      exact Eventually.of_forall (fun n => (hz n).trans (by linarith))
    · exact eventualRadius_closed D u r
    · exact eventualRadius_convex D u r
    · exact eventualRadius_invariant D u r hu
  have hcompact : IsCompact ((toWeakSpace ℝ X) '' D.K) := D.weak_compact
  have hcarried :
      Filter.map (fun n => toWeakSpace ℝ X (u n : X)) atTop ≤
        𝓟 ((toWeakSpace ℝ X) '' D.K) := by
    apply le_principal_iff.mpr
    change ∀ᶠ n in atTop, toWeakSpace ℝ X (u n : X) ∈ (toWeakSpace ℝ X) '' D.K
    exact Eventually.of_forall (fun n => ⟨u n, (u n).property, rfl⟩)
  obtain ⟨a, ha, hcluster⟩ := hcompact.exists_clusterPt hcarried
  obtain ⟨a, ha, rfl⟩ := ha
  have har (w : D.K) : dist a (w : X) ≤ r := by
    apply le_of_forall_pos_le_add
    intro ε hε
    have hwA : (w : X) ∈ eventualRadius D u r := by rw [hA]; exact w.property
    have hevent : ((toWeakSpace ℝ X) '' Metric.closedBall (w : X) (r + ε)) ∈
        Filter.map (fun n => toWeakSpace ℝ X (u n : X)) atTop := by
      change ∀ᶠ n in atTop,
        toWeakSpace ℝ X (u n : X) ∈ (toWeakSpace ℝ X) '' Metric.closedBall (w : X) (r + ε)
      filter_upwards [hwA.2 ε hε] with n hn
      exact ⟨u n, Metric.mem_closedBall.mpr (by simpa only [dist_comm] using hn), rfl⟩
    have hclosed := weak_closedBall (w : X) (r + ε)
    have hmem := hcluster.mem_closure_of_mem _ hevent
    rw [hclosed.closure_eq] at hmem
    obtain ⟨b, hb, hba⟩ := hmem
    have hba' : b = a := (toWeakSpace ℝ X).injective hba
    subst b
    exact Metric.mem_closedBall.mp hb
  have hC : centerSet D r = D.K := by
    apply D.minimal (centerSet D r) (fun _ hx => hx.1)
    · exact ⟨a, ha, Set.mem_iInter.mpr (fun w => Metric.mem_closedBall.mpr (har w))⟩
    · exact D.closed.inter (isClosed_iInter (fun w : D.K => Metric.isClosed_closedBall))
    · exact D.convex.inter (convex_iInter (fun w : D.K => convex_closedBall (w : X) r))
    · exact centerSet_invariant D r
  have hdiam : Metric.diam D.K ≤ r := by
    apply Metric.diam_le_of_forall_dist_le_of_nonempty D.nonempty
    intro x hx y hy
    have hxC : x ∈ centerSet D r := by rw [hC]; exact hx
    exact Metric.mem_closedBall.mp (Set.mem_iInter.mp hxC.2 ⟨y, hy⟩)
  simpa only [ge_iff_le, D.diam_one] using hdiam

/-- Every approximate fixed point sequence is diametral at every point of the minimal set. -/
theorem diametral (D : NormalizedMinimalData (X := X)) (u : ℕ → D.K)
    (hu : Tendsto (fun n => ‖(D.T (u n) : X) - (u n : X)‖) atTop (𝓝 0))
    (z : D.K) :
    Tendsto (fun n => ‖(u n : X) - (z : X)‖) atTop (𝓝 1) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  by_contra h
  push Not at h
  choose ns hge hbad using h
  have hns : Tendsto ns atTop atTop := tendsto_atTop_mono hge tendsto_id
  have hbound (n : ℕ) : dist (z : X) (u (ns n) : X) ≤ 1 - ε := by
    have hle := D.norm_sub_le_one (u (ns n)) z
    have hn := hbad n
    rw [Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr hle)] at hn
    rw [dist_comm, dist_eq_norm]
    linarith
  have hrad := one_le_radius_of_bounded_afps D (fun n => u (ns n))
    (hu.comp hns) (1 - ε) z hbound
  linarith

end ReflexiveFixedPoints.NormalizedMinimalData

end

end OAI

end

end _Consolidated_014

-- Source: OAI.Analysis.Nonexpansive.CompactDetector
section _Consolidated_015

/-!
# One functional detecting an entire norm-compact set

The diameter theorem first gives a uniform defect threshold at each fixed
point. A finite net and its equal-weight barycenter then give a single
norming functional which detects every point of a norm-compact set.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints.NormalizedMinimalData

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- At a fixed point of the minimal set, sufficiently small fixed-point
defect forces the distance to be arbitrarily close to the diameter. -/
theorem uniform_diametral (D : NormalizedMinimalData (X := X)) (a : D.K)
    {η : ℝ} (hη : 0 < η) :
    ∃ δ > 0, ∀ y : D.K,
      ‖(D.T y : X) - (y : X)‖ ≤ δ →
      1 - η ≤ ‖(y : X) - (a : X)‖ := by
  classical
  by_contra h
  push Not at h
  have hbad : ∀ n : ℕ, ∃ y : D.K,
      ‖(D.T y : X) - (y : X)‖ ≤ 1 / ((n : ℝ) + 1) ∧
      ‖(y : X) - (a : X)‖ < 1 - η := by
    intro n
    exact h (1 / ((n : ℝ) + 1)) (by positivity)
  choose v hv hshort using hbad
  have hv0 : Tendsto (fun n => ‖(D.T (v n) : X) - (v n : X)‖)
      atTop (𝓝 (0 : ℝ)) :=
    squeeze_zero (fun n => norm_nonneg _) hv
      tendsto_one_div_add_atTop_nhds_zero_nat
  have hle : (1 : ℝ) ≤ 1 - η :=
    le_of_tendsto' (D.diametral v hv0 a) (fun n => (hshort n).le)
  linarith

/-- Every sufficiently accurate approximate fixed point has one continuous
linear functional detecting its distance from every point of a prescribed
nonempty norm-compact subset of the minimal set. -/
theorem compact_detector (D : NormalizedMinimalData (X := X))
    {E : Set X} (hE : E.Nonempty) (hEK : E ⊆ D.K) (hEc : IsCompact E)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : D.K,
      ‖(D.T y : X) - (y : X)‖ ≤ δ →
      ∃ f : X →L[ℝ] ℝ, ‖f‖ ≤ 1 ∧
        ∀ z ∈ E, 1 - ε ≤ f ((y : X) - z) := by
  classical
  obtain ⟨t, htE, hcover⟩ := hEc.elim_nhds_subcover
    (fun x => Metric.ball x (ε / 2))
    (fun x _ => Metric.ball_mem_nhds x (by positivity))
  have ht : t.Nonempty := by
    obtain ⟨z, hz⟩ := hE
    obtain ⟨x, hx, _⟩ := Set.mem_iUnion₂.mp (hcover hz)
    exact ⟨x, hx⟩
  have hm : 0 < (t.card : ℝ) := by
    exact_mod_cast Finset.card_pos.mpr ht
  let a : X := t.centerMass (fun _ : X => (1 : ℝ)) id
  have ha : a ∈ D.K := by
    apply D.convex.centerMass_mem
    · intro x hx
      exact zero_le_one
    · simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using hm
    · intro x hx
      exact hEK (htE x hx)
  have ha_formula : a = (t.card : ℝ)⁻¹ • (∑ x ∈ t, x) := by
    simp only [Finset.centerMass, Finset.sum_const, nsmul_eq_mul, mul_one, id_eq, one_smul, a]
  obtain ⟨δ, hδ, hδbound⟩ :=
    D.uniform_diametral ⟨a, ha⟩ (η := ε / (2 * (t.card : ℝ))) (by positivity)
  refine ⟨δ, hδ, ?_⟩
  intro y hy
  have hfar := hδbound y hy
  obtain ⟨f, hf, hfa⟩ := exists_dual_vector'' ℝ ((y : X) - a)
  refine ⟨f, hf, ?_⟩
  have hupper (x : X) (hx : x ∈ t) : f ((y : X) - x) ≤ 1 := by
    have hxnorm := D.norm_sub_le_one y ⟨x, hEK (htE x hx)⟩
    have hbound := f.le_of_opNorm_le_of_le hf hxnorm
    exact (le_abs_self _).trans
      (by simpa only [Real.norm_eq_abs, one_mul] using hbound)
  have hsum : (∑ x ∈ t, f ((y : X) - x)) =
      (t.card : ℝ) * f ((y : X) - a) := by
    simp only [map_sub, ha_formula, map_smul, map_sum, smul_eq_mul,
      Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul]
    rw [mul_sub, ← mul_assoc, mul_inv_cancel₀ hm.ne', one_mul]
  have hsum_lower : (t.card : ℝ) - ε / 2 ≤
      ∑ x ∈ t, f ((y : X) - x) := by
    rw [hsum, hfa]
    calc
      (t.card : ℝ) - ε / 2 =
          (t.card : ℝ) * (1 - ε / (2 * (t.card : ℝ))) := by
        field_simp [hm.ne']
      _ ≤ (t.card : ℝ) * ‖(y : X) - a‖ :=
        mul_le_mul_of_nonneg_left hfar hm.le
  have hdeficit : (∑ x ∈ t, (1 - f ((y : X) - x))) ≤ ε / 2 := by
    rw [Finset.sum_sub_distrib]
    have hcard : (∑ _x ∈ t, (1 : ℝ)) = (t.card : ℝ) := by simp only [Finset.sum_const,
        nsmul_eq_mul, mul_one]
    rw [hcard]
    linarith only [hsum_lower]
  have hnet (x : X) (hx : x ∈ t) : 1 - ε / 2 ≤ f ((y : X) - x) := by
    have hsingle := Finset.single_le_sum
      (f := fun w : X => 1 - f ((y : X) - w))
      (fun w hw => sub_nonneg.mpr (hupper w hw)) hx
    change 1 - f ((y : X) - x) ≤ ∑ w ∈ t, (1 - f ((y : X) - w)) at hsingle
    linarith only [hsingle, hdeficit]
  intro z hz
  obtain ⟨x, hx, hzx⟩ := Set.mem_iUnion₂.mp (hcover hz)
  have hclose : ‖z - x‖ < ε / 2 := by
    simpa only [Metric.mem_ball, dist_eq_norm] using hzx
  have hfun_close : f (z - x) < ε / 2 := by
    have hbound := f.le_of_opNorm_le hf (z - x)
    have habs : |f (z - x)| ≤ ‖z - x‖ := by
      simpa only [Real.norm_eq_abs, one_mul] using hbound
    exact lt_of_le_of_lt ((le_abs_self _).trans habs) hclose
  have hidentity : f ((y : X) - z) = f ((y : X) - x) - f (z - x) := by
    simp only [map_sub]
    ring
  have hxlower := hnet x hx
  linarith only [hidentity, hxlower, hfun_close]

end ReflexiveFixedPoints.NormalizedMinimalData

end

end OAI

end

end _Consolidated_015

-- Source: OAI.Analysis.Nonexpansive.OrderedGroupConcat
section _Consolidated_016

/-!
# Concatenation of ordered finite groups

Each parent contributes a finite group. The global index is the sum of the
sizes of earlier groups plus the local index. This arithmetic construction
gives both the monotone parent map and the order embedding induced by retaining
an increasing subsequence within each group.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

namespace ReflexiveFixedPoints.OrderedGroupConcat

open scoped BigOperators

variable {n : ℕ}

/-- The number of entries after concatenating all groups. -/
def total (c : Fin n → ℕ) : ℕ := ∑ p, c p

/-- The number of entries in groups preceding `p`. -/
def offset (c : Fin n → ℕ) (p : Fin n) : ℕ :=
  ∑ q ∈ Finset.univ.filter (fun q => q < p), c q

@[simp] theorem offset_zero (c : Fin (n + 1) → ℕ) : offset c 0 = 0 := by
  simp only [offset, not_lt_zero, Finset.filter_false, Finset.sum_empty]

/-- Appending one parent group advances the prefix counter by its size. -/
theorem offset_succ (c : Fin (n + 1) → ℕ) (p : Fin n) :
    offset c p.succ = offset c p.castSucc + c p.castSucc := by
  have hs : Finset.univ.filter (fun q : Fin (n + 1) => q < p.succ) =
      insert p.castSucc (Finset.univ.filter (fun q : Fin (n + 1) => q < p.castSucc)) := by
    ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    change q.val < p.val + 1 ↔ q = p.castSucc ∨ q.val < p.val
    constructor
    · intro h
      by_cases hq : q = p.castSucc
      · exact Or.inl hq
      · right
        have hne : q.val ≠ p.val := fun he => hq (Fin.ext he)
        omega
    · rintro (rfl | h)
      · exact Nat.lt_succ_self _
      · omega
  unfold offset
  rw [hs, Finset.sum_insert (by simp)]
  exact Nat.add_comm _ _

/-- A group and an index in that group. -/
abbrev Index (c : Fin n → ℕ) := Σ p : Fin n, Fin (c p)

theorem offset_add_le_total (c : Fin n → ℕ) (p : Fin n) :
    offset c p + c p ≤ total c := by
  have hs : insert p (Finset.univ.filter (fun q : Fin n => q < p)) ⊆
      (Finset.univ : Finset (Fin n)) := Finset.subset_univ _
  have h := Finset.sum_le_sum_of_subset (f := c) hs
  simpa only [offset, Nat.add_comm, total, ge_iff_le, Finset.mem_filter, Finset.mem_univ,
      lt_self_iff_false, and_false, not_false_eq_true, Finset.sum_insert] using h

theorem offset_add_le_offset (c : Fin n → ℕ) {p q : Fin n} (hpq : p < q) :
    offset c p + c p ≤ offset c q := by
  have hs : insert p (Finset.univ.filter (fun r : Fin n => r < p)) ⊆
      Finset.univ.filter (fun r : Fin n => r < q) := by
    intro r hr
    rcases Finset.mem_insert.mp hr with h | h
    · subst r
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hpq⟩
    · exact Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, lt_trans (Finset.mem_filter.mp h).2 hpq⟩
  have h := Finset.sum_le_sum_of_subset (f := c) hs
  simpa only [offset, Nat.add_comm, ge_iff_le, Finset.mem_filter, Finset.mem_univ,
      lt_self_iff_false, and_false, not_false_eq_true, Finset.sum_insert] using h

theorem offset_mono (c : Fin n → ℕ) : Monotone (offset c) := by
  intro p q hpq
  rcases lt_or_eq_of_le hpq with h | h
  · have := offset_add_le_offset c h
    omega
  · subst q
    exact le_rfl

/-- The actual concatenation ordinal, with its bound proved from the sum. -/
def encode (c : Fin n → ℕ) (s : Index c) : Fin (total c) :=
  ⟨offset c s.1 + s.2.val, by
    have := offset_add_le_total c s.1
    have := s.2.isLt
    omega⟩

@[simp] theorem encode_val (c : Fin n → ℕ) (p : Fin n) (i : Fin (c p)) :
    (encode c ⟨p, i⟩).val = offset c p + i.val := rfl

theorem encode_lt_of_parent_lt (c : Fin n → ℕ) {p q : Fin n}
    (hpq : p < q) (i : Fin (c p)) (j : Fin (c q)) :
    encode c ⟨p, i⟩ < encode c ⟨q, j⟩ := by
  change offset c p + i.val < offset c q + j.val
  have := offset_add_le_offset c hpq
  have := i.isLt
  omega

theorem encode_injective (c : Fin n → ℕ) : Function.Injective (encode c) := by
  rintro ⟨p, i⟩ ⟨q, j⟩ h
  rcases lt_trichotomy p q with hpq | hpq | hpq
  · exact False.elim ((ne_of_lt (encode_lt_of_parent_lt c hpq i j)) h)
  · subst q
    have hv := congrArg Fin.val h
    simp only [encode_val] at hv
    have hij : i = j := Fin.ext (by omega)
    subst j
    rfl
  · exact False.elim ((ne_of_lt (encode_lt_of_parent_lt c hpq j i)) h.symm)

/-- The concatenation is exhaustive: injectivity and the exact finite
cardinality prove that every global ordinal has a group and a local index. -/
noncomputable def equiv (c : Fin n → ℕ) : Index c ≃ Fin (total c) :=
  Equiv.ofBijective (encode c)
    ((Fintype.bijective_iff_injective_and_card (encode c)).2
      ⟨encode_injective c, by
        change Fintype.card ((p : Fin n) × Fin (c p)) = Fintype.card (Fin (∑ p, c p))
        rw [Fintype.card_sigma, Fintype.card_fin]
        exact Finset.sum_congr rfl fun i _ => Fintype.card_fin (c i)⟩)

@[simp] theorem equiv_apply (c : Fin n → ℕ) (s : Index c) :
    equiv c s = encode c s := rfl

@[simp] theorem equiv_val (c : Fin n → ℕ) (p : Fin n) (i : Fin (c p)) :
    (equiv c ⟨p, i⟩).val = offset c p + i.val := rfl

/-- Each individual group is an increasing interval in the concatenation. -/
def group (c : Fin n → ℕ) (p : Fin n) : Fin (c p) ↪o Fin (total c) :=
  OrderEmbedding.ofStrictMono (fun i => encode c ⟨p, i⟩) (by
    intro i j hij
    change offset c p + i.val < offset c p + j.val
    exact Nat.add_lt_add_left hij _)

@[simp] theorem group_apply (c : Fin n → ℕ) (p : Fin n) (i : Fin (c p)) :
    group c p i = encode c ⟨p, i⟩ := rfl

@[simp] theorem group_val (c : Fin n → ℕ) (p : Fin n) (i : Fin (c p)) :
    (group c p i).val = offset c p + i.val := rfl

/-- The parent of a global index. -/
noncomputable def parent (c : Fin n → ℕ) (i : Fin (total c)) : Fin n :=
  ((equiv c).symm i).1

@[simp] theorem parent_group (c : Fin n → ℕ) (p : Fin n) (i : Fin (c p)) :
    parent c (group c p i) = p := by
  change ((equiv c).symm (equiv c ⟨p, i⟩)).1 = p
  rw [Equiv.symm_apply_apply]

theorem parent_monotone (c : Fin n → ℕ) : Monotone (parent c) := by
  intro a b hab
  obtain ⟨⟨p, i⟩, rfl⟩ := (equiv c).surjective a
  obtain ⟨⟨q, j⟩, rfl⟩ := (equiv c).surjective b
  change parent c (group c p i) ≤ parent c (group c q j)
  rw [parent_group, parent_group]
  by_contra h
  have hqp : q < p := lt_of_not_ge h
  have hlt := encode_lt_of_parent_lt c hqp j i
  exact (not_lt_of_ge hab) hlt

theorem parent_surjective (c : Fin n → ℕ) (hc : ∀ p, 0 < c p) :
    Function.Surjective (parent c) := by
  intro p
  exact ⟨group c p ⟨0, hc p⟩, parent_group c p _⟩

/-- Reindex a sum over the actual parent fiber by the local group indices. -/
theorem sum_parent_fiber (c : Fin n → ℕ) (p : Fin n)
    {A : Type*} [AddCommMonoid A] (f : Fin (total c) → A) :
    (∑ i ∈ Finset.univ.filter (fun i => parent c i = p), f i) =
      ∑ j : Fin (c p), f (group c p j) := by
  classical
  symm
  apply Finset.sum_bij (fun j _ => group c p j)
  · intro j hj
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, parent_group c p j⟩
  · intro j hj k hk h
    exact (group c p).injective h
  · intro i hi
    obtain ⟨⟨q, j⟩, rfl⟩ := (equiv c).surjective i
    have hq : q = p := by
      have h := (Finset.mem_filter.mp hi).2
      change parent c (group c q j) = p at h
      simpa only [parent_group] using h
    subst q
    exact ⟨j, Finset.mem_univ _, rfl⟩
  · intro j hj
    rfl

theorem total_pos (c : Fin n → ℕ) (hn : 0 < n) (hc : ∀ p, 0 < c p) :
    0 < total c := by
  let p : Fin n := ⟨0, hn⟩
  have := offset_add_le_total c p
  have := hc p
  omega

variable {c d : Fin n → ℕ}

/-- Retaining the prescribed ordered subsequence inside each parent group. -/
noncomputable def retainFun (r : ∀ p, Fin (c p) ↪o Fin (d p))
    (i : Fin (total c)) : Fin (total d) :=
  let s := (equiv c).symm i
  encode d ⟨s.1, r s.1 s.2⟩

@[simp] theorem retainFun_group (r : ∀ p, Fin (c p) ↪o Fin (d p))
    (p : Fin n) (i : Fin (c p)) :
    retainFun r (group c p i) = group d p (r p i) := by
  change (fun s : Index c => encode d ⟨s.1, r s.1 s.2⟩)
    ((equiv c).symm (equiv c ⟨p, i⟩)) = encode d ⟨p, r p i⟩
  rw [Equiv.symm_apply_apply]

theorem retainFun_strictMono (r : ∀ p, Fin (c p) ↪o Fin (d p)) :
    StrictMono (retainFun r) := by
  intro a b hab
  obtain ⟨⟨p, i⟩, rfl⟩ := (equiv c).surjective a
  obtain ⟨⟨q, j⟩, rfl⟩ := (equiv c).surjective b
  change retainFun r (group c p i) < retainFun r (group c q j)
  rw [retainFun_group, retainFun_group]
  rcases lt_trichotomy p q with hpq | hpq | hpq
  · exact encode_lt_of_parent_lt d hpq (r p i) (r q j)
  · subst q
    have hij : i < j := by
      change offset c p + i.val < offset c p + j.val at hab
      change i.val < j.val
      omega
    exact (group d p).strictMono ((r p).strictMono hij)
  · exact False.elim ((not_lt_of_ge hab.le)
      (encode_lt_of_parent_lt c hpq j i))

/-- The global increasing retained subsequence. -/
noncomputable def retain (r : ∀ p, Fin (c p) ↪o Fin (d p)) :
    Fin (total c) ↪o Fin (total d) :=
  OrderEmbedding.ofStrictMono (retainFun r) (retainFun_strictMono r)

@[simp] theorem retain_group (r : ∀ p, Fin (c p) ↪o Fin (d p))
    (p : Fin n) (i : Fin (c p)) :
    retain r (group c p i) = group d p (r p i) := retainFun_group r p i

@[simp] theorem parent_retain (r : ∀ p, Fin (c p) ↪o Fin (d p))
    (i : Fin (total c)) : parent d (retain r i) = parent c i := by
  obtain ⟨⟨p, j⟩, rfl⟩ := (equiv c).surjective i
  change parent d (retain r (group c p j)) = parent c (group c p j)
  rw [retain_group, parent_group, parent_group]

@[simp] theorem retain_group_val (r : ∀ p, Fin (c p) ↪o Fin (d p))
    (p : Fin n) (i : Fin (c p)) :
    (retain r (group c p i)).val = offset d p + (r p i).val := by
  rw [retain_group, group_val]

end ReflexiveFixedPoints.OrderedGroupConcat

end OAI

end

end _Consolidated_016

-- Source: OAI.Analysis.Nonexpansive.OrderedTree
section _Consolidated_017

/-!
# Ordered trees with finite nonempty levels

The parent maps are monotone surjections. Thus every node has children,
and the children of consecutive parents occur in consecutive groups.
Ancestor maps are actual finite composites of parent maps.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

namespace ReflexiveFixedPoints

structure OrderedTree where
  size : ℕ → ℕ
  size_pos : ∀ k, 0 < size k
  size_zero : size 0 = 1
  parent : ∀ k, Fin (size (k + 1)) → Fin (size k)
  parent_monotone : ∀ k, Monotone (parent k)
  parent_surjective : ∀ k, Function.Surjective (parent k)

namespace OrderedTree

abbrev Node (T : OrderedTree) (k : ℕ) := Fin (T.size k)

variable (T : OrderedTree)

def root : T.Node 0 := ⟨0, T.size_pos 0⟩

theorem eq_root (v : T.Node 0) : v = T.root := by
  apply Fin.ext
  have hv : v.val < 1 := T.size_zero ▸ v.isLt
  exact Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hv)

/-- The ancestor at an earlier level, obtained by composing parent maps. -/
def ancestorLE {i j : ℕ} (h : i ≤ j) : T.Node j → T.Node i :=
  Nat.leRec (motive := fun k _ => T.Node k → T.Node i)
    id (fun {k} _ f => f ∘ T.parent k) h

@[simp] theorem ancestorLE_refl (i : ℕ) :
    T.ancestorLE (Nat.le_refl i) = id := by
  simp only [ancestorLE, Nat.leRec_self]

theorem ancestorLE_step {i j : ℕ} (h : i ≤ j) :
    T.ancestorLE (Nat.le_succ_of_le h) = T.ancestorLE h ∘ T.parent j := by
  exact Nat.leRec_succ _ _ h

@[simp] theorem ancestorLE_succ (i : ℕ) :
    T.ancestorLE (Nat.le_succ i) = T.parent i := by
  rw [T.ancestorLE_step (Nat.le_refl i), T.ancestorLE_refl]
  rfl

theorem ancestorLE_trans {i j k : ℕ} (hij : i ≤ j) (hjk : j ≤ k) :
    T.ancestorLE (Nat.le_trans hij hjk) =
      T.ancestorLE hij ∘ T.ancestorLE hjk := by
  induction hjk using Nat.leRec with
  | refl => simp only [ancestorLE_refl, CompTriple.comp_eq]
  | @le_succ_of_le k h ih =>
      rw [T.ancestorLE_step (Nat.le_trans hij h), T.ancestorLE_step h, ih]
      rfl

@[simp] theorem ancestorLE_refl_apply (i : ℕ) (v : T.Node i) :
    T.ancestorLE (Nat.le_refl i) v = v := by
  rw [T.ancestorLE_refl]
  rfl

theorem ancestorLE_step_apply {i j : ℕ} (h : i ≤ j) (v : T.Node (j + 1)) :
    T.ancestorLE (Nat.le_succ_of_le h) v = T.ancestorLE h (T.parent j v) := by
  rw [T.ancestorLE_step h]
  rfl

@[simp] theorem ancestorLE_succ_apply (i : ℕ) (v : T.Node (i + 1)) :
    T.ancestorLE (Nat.le_succ i) v = T.parent i v := by
  rw [T.ancestorLE_succ]

theorem ancestorLE_trans_apply {i j k : ℕ} (hij : i ≤ j) (hjk : j ≤ k)
    (v : T.Node k) :
    T.ancestorLE (Nat.le_trans hij hjk) v =
      T.ancestorLE hij (T.ancestorLE hjk v) := by
  rw [T.ancestorLE_trans hij hjk]
  rfl

theorem ancestorLE_monotone {i j : ℕ} (h : i ≤ j) :
    Monotone (T.ancestorLE h) := by
  induction h using Nat.leRec with
  | refl => simpa only [ancestorLE_refl] using (monotone_id : Monotone (id : T.Node i → T.Node i))
  | @le_succ_of_le j h ih =>
      rw [T.ancestorLE_step h]
      exact ih.comp (T.parent_monotone j)

theorem ancestorLE_surjective {i j : ℕ} (h : i ≤ j) :
    Function.Surjective (T.ancestorLE h) := by
  induction h using Nat.leRec with
  | refl =>
      intro v
      exact ⟨v, by simp⟩
  | @le_succ_of_le j h ih =>
      rw [T.ancestorLE_step h]
      exact ih.comp (T.parent_surjective j)

/-- The later-level descendants of a node. -/
def descendants {i j : ℕ} (h : i ≤ j) (v : T.Node i) : Finset (T.Node j) :=
  Finset.univ.filter (fun s => T.ancestorLE h s = v)

@[simp] theorem mem_descendants {i j : ℕ} (h : i ≤ j) (v : T.Node i)
    (s : T.Node j) :
    s ∈ T.descendants h v ↔ T.ancestorLE h s = v := by
  simp only [descendants, Finset.mem_filter, Finset.mem_univ, true_and]

theorem descendants_nonempty {i j : ℕ} (h : i ≤ j) (v : T.Node i) :
    (T.descendants h v).Nonempty := by
  obtain ⟨s, hs⟩ := T.ancestorLE_surjective h v
  exact ⟨s, (T.mem_descendants h v s).2 hs⟩

/-- Every node between two descendants of the same node is a descendant. -/
theorem ancestorLE_eq_of_between {i j : ℕ} (h : i ≤ j) (v : T.Node i)
    {a b c : T.Node j} (hab : a ≤ b) (hbc : b ≤ c)
    (ha : T.ancestorLE h a = v) (hc : T.ancestorLE h c = v) :
    T.ancestorLE h b = v := by
  apply le_antisymm
  · simpa only [hc] using T.ancestorLE_monotone h hbc
  · simpa only [ha] using T.ancestorLE_monotone h hab

theorem mem_descendants_of_between {i j : ℕ} (h : i ≤ j) (v : T.Node i)
    {a b c : T.Node j} (hab : a ≤ b) (hbc : b ≤ c)
    (ha : a ∈ T.descendants h v) (hc : c ∈ T.descendants h v) :
    b ∈ T.descendants h v := by
  apply (T.mem_descendants h v b).2
  exact T.ancestorLE_eq_of_between h v hab hbc
    ((T.mem_descendants h v a).1 ha) ((T.mem_descendants h v c).1 hc)

end OrderedTree
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_017

-- Source: OAI.Analysis.Nonexpansive.FeasibleBranch
section _Consolidated_018

/-!
# A feasible branch with finite prefix witnesses

Feasibility is an existential proposition on a finite node, so the feasible
nodes at each level still form a finite type. Restriction to an ancestor
preserves the same witness. The elementary graded form of König's lemma
then yields one coherent branch, with a witness for every finite prefix.

The witness set is arbitrary. In the fixed-point argument it is instantiated
with the whole unit ball of the closed difference span. No compactness or
surjectivity of projections between feasible levels is used here.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



namespace ReflexiveFixedPoints
namespace OrderedTree

variable (T : OrderedTree) {D : Type*}

/-- One witness satisfies every nonroot detector on the path to a node. -/
def DetectsPrefix (f : (k : ℕ) → T.Node k → D → ℝ)
    {n : ℕ} (v : T.Node n) (d : D) : Prop :=
  ∀ (i : ℕ) (hi : i ≤ n), 0 < i →
    (1 / 2 : ℝ) ≤ f i (T.ancestorLE hi v) d

/-- Feasibility retains membership in the given witness set. -/
def Feasible (B : Set D) (f : (k : ℕ) → T.Node k → D → ℝ)
    {n : ℕ} (v : T.Node n) : Prop :=
  ∃ d ∈ B, T.DetectsPrefix f v d

/-- A feasible node contains only a node and a proposition, not extra witness data. -/
abbrev FeasibleNode (B : Set D) (f : (k : ℕ) → T.Node k → D → ℝ)
    (n : ℕ) :=
  {v : T.Node n // T.Feasible B f v}

/-- All earlier coordinates of a branch are the actual ancestors. -/
def IsBranch (b : (n : ℕ) → T.Node n) : Prop :=
  ∀ ⦃i j : ℕ⦄ (hij : i ≤ j), T.ancestorLE hij (b j) = b i

variable (B : Set D) (f : (k : ℕ) → T.Node k → D → ℝ)

theorem detectsPrefix_zero (v : T.Node 0) (d : D) :
    T.DetectsPrefix f v d := by
  intro i hi hpos
  exact False.elim ((Nat.not_lt_of_ge hi) hpos)

theorem feasible_zero (hB : B.Nonempty) (v : T.Node 0) :
    T.Feasible B f v := by
  obtain ⟨d, hd⟩ := hB
  exact ⟨d, hd, T.detectsPrefix_zero f v d⟩

/-- Ancestor restriction keeps the original witness and every earlier constraint. -/
theorem detectsPrefix_ancestorLE {i j : ℕ} (hij : i ≤ j)
    {v : T.Node j} {d : D} (hd : T.DetectsPrefix f v d) :
    T.DetectsPrefix f (T.ancestorLE hij v) d := by
  intro k hk hpos
  rw [← T.ancestorLE_trans_apply hk hij]
  exact hd k (hk.trans hij) hpos

theorem feasible_ancestorLE {i j : ℕ} (hij : i ≤ j)
    {v : T.Node j} (hv : T.Feasible B f v) :
    T.Feasible B f (T.ancestorLE hij v) := by
  obtain ⟨d, hdB, hd⟩ := hv
  exact ⟨d, hdB, T.detectsPrefix_ancestorLE f hij hd⟩

/-- A feasible node at every depth yields a coherent feasible branch. -/
theorem exists_feasible_branch
    (hne : ∀ n, ∃ v : T.Node n, T.Feasible B f v) :
    ∃ b : (n : ℕ) → T.Node n,
      T.IsBranch b ∧ ∀ n, T.Feasible B f (b n) := by
  classical
  let : ∀ n, Nonempty (T.FeasibleNode B f n) := fun n => by
    obtain ⟨v, hv⟩ := hne n
    exact ⟨⟨v, hv⟩⟩
  let π : {i j : ℕ} → i ≤ j → T.FeasibleNode B f j → T.FeasibleNode B f i :=
    fun {_ _} hij v => ⟨T.ancestorLE hij v.val,
      T.feasible_ancestorLE B f hij v.property⟩
  have hπrefl : ∀ ⦃i⦄ (v : T.FeasibleNode B f i), π (le_refl i) v = v := by
    intro i v
    apply Subtype.ext
    exact T.ancestorLE_refl_apply i v.val
  have hπtrans : ∀ ⦃i j k⦄ (hij : i ≤ j) (hjk : j ≤ k)
      (v : T.FeasibleNode B f k),
      π hij (π hjk v) = π (hij.trans hjk) v := by
    intro i j k hij hjk v
    apply Subtype.ext
    exact (T.ancestorLE_trans_apply hij hjk v.val).symm
  obtain ⟨b, hb⟩ := exists_seq_forall_proj_of_forall_finite
    (α := fun n => T.FeasibleNode B f n) π hπrefl hπtrans
    (fun _ _ => Set.toFinite _)
  refine ⟨fun n => (b n).val, ?_, fun n => (b n).property⟩
  intro i j hij
  exact congrArg (fun v : T.FeasibleNode B f i => v.val) (hb hij)

/-- Prefix feasibility written directly in the coherent branch coordinates. -/
theorem exists_feasible_branch_with_witnesses
    (hne : ∀ n, ∃ v : T.Node n, T.Feasible B f v) :
    ∃ b : (n : ℕ) → T.Node n,
      T.IsBranch b ∧
      ∀ n, ∃ d ∈ B, ∀ i, 0 < i → i ≤ n →
        (1 / 2 : ℝ) ≤ f i (b i) d := by
  obtain ⟨b, hb, hfeasible⟩ := T.exists_feasible_branch B f hne
  refine ⟨b, hb, ?_⟩
  intro n
  obtain ⟨d, hdB, hd⟩ := hfeasible n
  refine ⟨d, hdB, ?_⟩
  intro i hpos hin
  have hi := hd i hin hpos
  rw [hb hin] at hi
  exact hi

/-- The positive-depth finite witness theorem suffices; depth zero uses any element of B. -/
theorem exists_branch_of_finite_witnesses (hB : B.Nonempty)
    (hfinite : ∀ n, 0 < n → ∃ v : T.Node n,
      ∃ d ∈ B, T.DetectsPrefix f v d) :
    ∃ b : (n : ℕ) → T.Node n,
      T.IsBranch b ∧
      ∀ n, ∃ d ∈ B, ∀ i, 0 < i → i ≤ n →
        (1 / 2 : ℝ) ≤ f i (b i) d := by
  apply T.exists_feasible_branch_with_witnesses B f
  intro n
  cases n with
  | zero => exact ⟨T.root, T.feasible_zero B f hB T.root⟩
  | succ n => exact hfinite (n + 1) (Nat.succ_pos n)

theorem IsBranch.root_eq {b : (n : ℕ) → T.Node n} (_hb : T.IsBranch b) :
    b 0 = T.root :=
  T.eq_root (b 0)

theorem IsBranch.parent_eq {b : (n : ℕ) → T.Node n}
    (hb : T.IsBranch b) (n : ℕ) :
    T.parent n (b (n + 1)) = b n := by
  simpa only [T.ancestorLE_succ_apply] using hb (Nat.le_succ n)

end OrderedTree
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_018

-- Source: OAI.Analysis.Nonexpansive.OrderedTreeIntervals
section _Consolidated_019

/-!
# Consecutive descendant blocks in an ordered tree

The ancestor maps are monotone and surjective. Their nonempty fibers are
intervals. Endpoints are natural numbers, so the upper endpoint may equal
the cardinality of the terminal level.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

namespace ReflexiveFixedPoints.OrderedTree

variable (T : OrderedTree) {i j : ℕ}

/-- The first terminal-level descendant. -/
noncomputable def descendantFirst (h : i ≤ j) (v : T.Node i) : T.Node j :=
  (T.descendants h v).min' (T.descendants_nonempty h v)

/-- The last terminal-level descendant. -/
noncomputable def descendantLast (h : i ≤ j) (v : T.Node i) : T.Node j :=
  (T.descendants h v).max' (T.descendants_nonempty h v)

/-- Inclusive lower endpoint of the descendant block. -/
noncomputable def descendantLo (h : i ≤ j) (v : T.Node i) : ℕ :=
  (T.descendantFirst h v).val

/-- Exclusive upper endpoint of the descendant block. -/
noncomputable def descendantHi (h : i ≤ j) (v : T.Node i) : ℕ :=
  (T.descendantLast h v).val + 1

@[simp]
theorem ancestorLE_descendantFirst (h : i ≤ j) (v : T.Node i) :
    T.ancestorLE h (T.descendantFirst h v) = v := by
  apply (T.mem_descendants h v _).1
  exact Finset.min'_mem (T.descendants h v) (T.descendants_nonempty h v)

@[simp]
theorem ancestorLE_descendantLast (h : i ≤ j) (v : T.Node i) :
    T.ancestorLE h (T.descendantLast h v) = v := by
  apply (T.mem_descendants h v _).1
  exact Finset.max'_mem (T.descendants h v) (T.descendants_nonempty h v)

theorem descendantFirst_le_of_ancestor_eq (h : i ≤ j) (v : T.Node i)
    (s : T.Node j) (hs : T.ancestorLE h s = v) :
    T.descendantFirst h v ≤ s := by
  exact Finset.min'_le (T.descendants h v) s
    ((T.mem_descendants h v s).2 hs)

theorem le_descendantLast_of_ancestor_eq (h : i ≤ j) (v : T.Node i)
    (s : T.Node j) (hs : T.ancestorLE h s = v) :
    s ≤ T.descendantLast h v := by
  exact Finset.le_max' (T.descendants h v) s
    ((T.mem_descendants h v s).2 hs)

/-- An ancestor fiber is exactly the natural half-open interval between its
first descendant and one past its last descendant. -/
theorem ancestorLE_eq_iff_interval (h : i ≤ j) (v : T.Node i) (s : T.Node j) :
    T.ancestorLE h s = v ↔
      T.descendantLo h v ≤ s.val ∧ s.val < T.descendantHi h v := by
  constructor
  · intro hs
    constructor
    · exact Fin.le_iff_val_le_val.mp
        (T.descendantFirst_le_of_ancestor_eq h v s hs)
    · exact Nat.lt_succ_of_le (Fin.le_iff_val_le_val.mp
        (T.le_descendantLast_of_ancestor_eq h v s hs))
  · rintro ⟨hlo, hhi⟩
    have hfirst : T.descendantFirst h v ≤ s :=
      Fin.le_iff_val_le_val.mpr hlo
    have hlast : s ≤ T.descendantLast h v :=
      Fin.le_iff_val_le_val.mpr (Nat.lt_succ_iff.mp hhi)
    apply le_antisymm
    · calc
        T.ancestorLE h s ≤ T.ancestorLE h (T.descendantLast h v) :=
          T.ancestorLE_monotone h hlast
        _ = v := T.ancestorLE_descendantLast h v
    · calc
        v = T.ancestorLE h (T.descendantFirst h v) :=
          (T.ancestorLE_descendantFirst h v).symm
        _ ≤ T.ancestorLE h s := T.ancestorLE_monotone h hfirst

theorem descendantLo_lt_hi (h : i ≤ j) (v : T.Node i) :
    T.descendantLo h v < T.descendantHi h v := by
  have hle := T.descendantFirst_le_of_ancestor_eq h v
    (T.descendantLast h v) (T.ancestorLE_descendantLast h v)
  exact Nat.lt_succ_of_le (Fin.le_iff_val_le_val.mp hle)

theorem descendantHi_le_size (h : i ≤ j) (v : T.Node i) :
    T.descendantHi h v ≤ T.size j := by
  exact Nat.succ_le_of_lt (T.descendantLast h v).isLt

theorem descendantLo_lt_size (h : i ≤ j) (v : T.Node i) :
    T.descendantLo h v < T.size j :=
  (T.descendantFirst h v).isLt

/-- Earlier nodes have descendant blocks entirely before later nodes' blocks. -/
theorem descendantHi_le_descendantLo_of_lt (h : i ≤ j)
    (v w : T.Node i) (hvw : v < w) :
    T.descendantHi h v ≤ T.descendantLo h w := by
  have hlastfirst : T.descendantLast h v < T.descendantFirst h w := by
    apply lt_of_not_ge
    intro hle
    have hwv : w ≤ v := by
      calc
        w = T.ancestorLE h (T.descendantFirst h w) :=
          (T.ancestorLE_descendantFirst h w).symm
        _ ≤ T.ancestorLE h (T.descendantLast h v) :=
          T.ancestorLE_monotone h hle
        _ = v := T.ancestorLE_descendantLast h v
    exact (not_le_of_gt hvw) hwv
  exact Nat.succ_le_of_lt (Fin.lt_def.mp hlastfirst)

/-- Every leaf belongs to its own ancestor's block. -/
theorem self_mem_ancestor_interval (h : i ≤ j) (s : T.Node j) :
    T.descendantLo h (T.ancestorLE h s) ≤ s.val ∧
      s.val < T.descendantHi h (T.ancestorLE h s) :=
  (T.ancestorLE_eq_iff_interval h (T.ancestorLE h s) s).1 rfl

/-- The threshold at the start of `v`'s block separates precisely the nodes
whose ancestor lies strictly before `v`. -/
theorem lt_descendantLo_iff_ancestorLE_lt (h : i ≤ j)
    (v : T.Node i) (s : T.Node j) :
    s.val < T.descendantLo h v ↔ T.ancestorLE h s < v := by
  constructor
  · intro hs
    apply lt_of_not_ge
    intro hvs
    rcases eq_or_lt_of_le hvs with heq | hlt
    · have hlo := (T.ancestorLE_eq_iff_interval h v s).1 heq.symm
      exact (not_le_of_gt hs) hlo.1
    · have hsep := T.descendantHi_le_descendantLo_of_lt h v
        (T.ancestorLE h s) hlt
      have hown := T.self_mem_ancestor_interval h s
      have hvles : T.descendantLo h v ≤ s.val :=
        le_trans (Nat.le_of_lt (T.descendantLo_lt_hi h v))
          (le_trans hsep hown.1)
      exact (not_le_of_gt hs) hvles
  · intro hsv
    have hsep := T.descendantHi_le_descendantLo_of_lt h
      (T.ancestorLE h s) v hsv
    exact lt_of_lt_of_le (T.self_mem_ancestor_interval h s).2 hsep

/-- The threshold just after the end of `v`'s block separates exactly the
nodes whose ancestor is at most `v`. -/
theorem lt_descendantHi_iff_ancestorLE_le (h : i ≤ j)
    (v : T.Node i) (s : T.Node j) :
    s.val < T.descendantHi h v ↔ T.ancestorLE h s ≤ v := by
  constructor
  · intro hs
    apply le_of_not_gt
    intro hvs
    have hsep := T.descendantHi_le_descendantLo_of_lt h v
      (T.ancestorLE h s) hvs
    have hown := T.self_mem_ancestor_interval h s
    exact (not_le_of_gt hs) (le_trans hsep hown.1)
  · intro hsv
    rcases eq_or_lt_of_le hsv with heq | hlt
    · exact ((T.ancestorLE_eq_iff_interval h v s).1 heq).2
    · have hlo := (T.lt_descendantLo_iff_ancestorLE_lt h v s).2 hlt
      exact lt_trans hlo (T.descendantLo_lt_hi h v)

end ReflexiveFixedPoints.OrderedTree

end OAI

end

end _Consolidated_019

-- Source: OAI.Analysis.Nonexpansive.OriginalNorm
section _Consolidated_020

/-!
# The fixed point property in the given norm

The public property quantifies over actual convex subsets and their selfmaps.
Its nonexpansiveness condition uses the existing ambient norm.  These elementary
interface lemmas neither change that norm nor supply the main reflexive-space
theorem; the latter is proved by the reduction and contradiction chain.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

theorem nonexpansiveOn_iff_lipschitzWith_one {X : Type u}
    [NormedAddCommGroup X] [NormedSpace ℝ X] (C : Set X) (F : C → C) :
    NonexpansiveOn C F ↔ LipschitzWith 1 F := by
  constructor
  · intro h
    apply LipschitzWith.mk_one
    intro a b
    simpa only [Subtype.dist_eq, dist_eq_norm] using h a b
  · intro h a b
    simpa only [NNReal.coe_one, one_mul, Subtype.dist_eq, dist_eq_norm]
      using h.dist_le_mul a b

/-- In particular, the property includes the zero space. -/
theorem hasNonexpansiveFixedPointProperty_of_subsingleton [Subsingleton X] :
    HasNonexpansiveFixedPointProperty X := by
  intro C hC _ _ _ F _
  obtain ⟨x, hx⟩ := hC
  exact ⟨⟨x, hx⟩, Subsingleton.elim _ _⟩

/-- An ambient map preserving the set has the same fixed-point conclusion. -/
theorem ambient_fixedPoint_of_property
    (hX : HasNonexpansiveFixedPointProperty X)
    (C : Set X) (hC : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : X → X) (hmap : Set.MapsTo F C C)
    (hF : ∀ a ∈ C, ∀ b ∈ C, ‖F a - F b‖ ≤ ‖a - b‖) :
    ∃ a ∈ C, F a = a := by
  let f : C → C := fun a => ⟨F a, hmap a.property⟩
  have hf : NonexpansiveOn C f := fun a b => hF a a.property b b.property
  obtain ⟨a, ha⟩ := hX C hC hclosed hbounded hconvex f hf
  exact ⟨a, a.property, congrArg Subtype.val ha⟩

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_020

-- Source: OAI.Analysis.Nonexpansive.PointwiseWeakApproximation
section _Consolidated_021

/-!
# Simultaneous approximation in the pointwise weak topology

A convex family of weak-valued maps can approximate each point in its closure
in norm at any prescribed finite family of arguments.  The finite family is
handled as one vector in the finite product normed space.  Consequently the
chosen approximating map is the same at every argument.

No completeness, reflexivity, or nontriviality assumption is required here.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set
open scoped BigOperators Topology

namespace ReflexiveFixedPoints

universe u v w

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {α : Type v} {ι : Type w}

/-- The underlying normed tuple at a prescribed family of arguments.
This is a linear map, without a claim of weak-to-norm continuity. -/
def finiteNormEvaluation (a : ι → α) :
    (α → WeakSpace ℝ X) →ₗ[ℝ] (ι → X) :=
  LinearMap.pi fun i =>
    (toWeakSpace ℝ X).symm.toLinearMap.comp (LinearMap.proj (a i))

@[simp] theorem finiteNormEvaluation_apply (a : ι → α)
    (f : α → WeakSpace ℝ X) (i : ι) :
    finiteNormEvaluation a f i = (toWeakSpace ℝ X).symm (f (a i)) := rfl

variable [Finite ι]

/-- Finite evaluation is continuous when its target has the weak topology
of the finite product normed space. -/
theorem continuous_finite_weak_evaluation (a : ι → α) :
    Continuous (fun f : α → WeakSpace ℝ X =>
      toWeakSpace ℝ (ι → X) (finiteNormEvaluation a f)) := by
  classical
  let _ := Fintype.ofFinite ι
  apply WeakBilin.continuous_of_continuous_eval (topDualPairing ℝ (ι → X)).flip
  intro φ
  change Continuous (fun f : α → WeakSpace ℝ X => φ (finiteNormEvaluation a f))
  have hdecomp (x : ι → X) :
      φ x = ∑ i,
        (φ.comp (ContinuousLinearMap.single ℝ (fun _ : ι => X) i)) (x i) := by
    change φ x = ∑ i, φ (Pi.single i (x i))
    rw [← map_sum, Finset.univ_sum_single]
  have hc : Continuous (fun f : α → WeakSpace ℝ X =>
      ∑ i, (φ.comp (ContinuousLinearMap.single ℝ (fun _ : ι => X) i))
        (finiteNormEvaluation a f i)) := by
    apply continuous_finsetSum
    intro i _
    exact (LinearMap.IsWeak.continuous_eval (WeakBilin.pairing (topDualPairing ℝ X).flip)
      (φ.comp (ContinuousLinearMap.single ℝ (fun _ : ι => X) i))).comp
        (continuous_apply (a i))
  simpa only [← hdecomp] using hc

/-- One member of a convex family approximates a point of its pointwise weak
closure simultaneously in norm at every argument in a finite indexed family.
The index type is allowed to be empty, and arguments may repeat. -/
theorem exists_mem_norm_approx_of_mem_pointwiseWeak_closure
    {s : Set (α → WeakSpace ℝ X)} (hs : Convex ℝ s)
    {f : α → WeakSpace ℝ X} (hf : f ∈ closure s)
    (a : ι → α) {ε : ℝ} (hε : 0 < ε) :
    ∃ g ∈ s, ∀ i,
      ‖(toWeakSpace ℝ X).symm (g (a i)) -
        (toWeakSpace ℝ X).symm (f (a i))‖ < ε := by
  let _ := Fintype.ofFinite ι
  let e : (α → WeakSpace ℝ X) →ₗ[ℝ] (ι → X) := finiteNormEvaluation a
  have hconv : Convex ℝ (e '' s) := hs.linear_image e
  have hw : toWeakSpace ℝ (ι → X) (e f) ∈
      closure (toWeakSpace ℝ (ι → X) '' (e '' s)) := by
    rw [Set.image_image]
    exact mem_closure_image (continuous_finite_weak_evaluation a).continuousAt hf
  rw [← hconv.toWeakSpace_closure ℝ] at hw
  obtain ⟨x, hx, hxf⟩ := hw
  have hxf' : x = e f := (toWeakSpace ℝ (ι → X)).injective hxf
  rw [hxf'] at hx
  obtain ⟨y, ⟨g, hg, hgy⟩, hnear⟩ := Metric.mem_closure_iff.1 hx ε hε
  rw [← hgy] at hnear
  refine ⟨g, hg, fun i => ?_⟩
  change ‖e g i - e f i‖ < ε
  rw [← dist_eq_norm]
  exact (dist_le_pi_dist (e g) (e f) i).trans_lt (by
    simpa only [dist_comm] using hnear)

/-- Finset form of simultaneous norm approximation from pointwise weak
closure.  In particular, separate choices at different arguments are not used. -/
theorem exists_mem_norm_approx_finset_of_mem_pointwiseWeak_closure
    {s : Set (α → WeakSpace ℝ X)} (hs : Convex ℝ s)
    {f : α → WeakSpace ℝ X} (hf : f ∈ closure s)
    (t : Finset α) {ε : ℝ} (hε : 0 < ε) :
    ∃ g ∈ s, ∀ x ∈ t,
      ‖(toWeakSpace ℝ X).symm (g x) -
        (toWeakSpace ℝ X).symm (f x)‖ < ε := by
  classical
  obtain ⟨g, hg, happrox⟩ :=
    exists_mem_norm_approx_of_mem_pointwiseWeak_closure hs hf
      (fun x : t => (x : α)) hε
  exact ⟨g, hg, fun x hx => happrox ⟨x, hx⟩⟩

/-- Simultaneous approximation on every finite set of arguments implies
membership in the product-topology closure.  This uses only the codomain's
pseudometric, so it applies directly to maps taking values in a norm subtype. -/
theorem mem_closure_of_finite_dist_approx
    {Y : Type u} [PseudoMetricSpace Y]
    {B : Set (α → Y)} {f : α → Y}
    (h : ∀ (s : Finset α) (ε : ℝ), 0 < ε →
      ∃ g ∈ B, ∀ a ∈ s, dist (g a) (f a) < ε) :
    f ∈ closure B := by
  classical
  apply mem_closure_iff_nhds.2
  intro U hU
  rw [nhds_pi] at hU
  obtain ⟨s, V, hV, hsub⟩ := Filter.mem_pi'.1 hU
  have hVs : Set.pi Set.univ (fun a : s => V a) ∈
      𝓝 (fun a : s => f a) :=
    set_pi_mem_nhds Set.finite_univ (fun a _ => hV a)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hVs
  obtain ⟨g, hg, hdist⟩ := h s ε hε
  refine ⟨g, hsub ?_, hg⟩
  have hgin : (fun a : s => g a) ∈ Set.pi Set.univ (fun a : s => V a) := by
    apply hball
    rw [Metric.mem_ball]
    exact (dist_pi_lt_iff hε).2 fun a => hdist a a.property
  intro a ha
  exact hgin ⟨a, ha⟩ (Set.mem_univ _)

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_021

-- Source: OAI.Analysis.Nonexpansive.PredictionCompact
section _Consolidated_022

/-!
# Compact coefficient prediction families

The coefficient domain retains every earlier candidate label, including discarded
ones. A parent group has total mass at most one; the remaining mass is assigned
to the common terminal point. Weak limits are taken after evaluation. The
coefficient estimate passes through weakly closed norm balls and yields norm
continuity of the limit family.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Filter
open scoped BigOperators Topology NNReal

namespace ReflexiveFixedPoints.Prediction

variable {I P X J : Type*} [Fintype I] [DecidableEq P]
variable [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The coefficient of a candidate within one parent group. -/
def groupedCoefficient (parent : I → P) (theta : I → ℝ) (p : P) (i : I) : ℝ :=
  if parent i = p then theta i else 0

/-- Total coefficient mass belonging to one parent. -/
def coefficientSum (parent : I → P) (theta : I → ℝ) (p : P) : ℝ :=
  ∑ i, groupedCoefficient parent theta p i

/-- All nonnegative earlier-candidate coefficients with parent-group mass at most one. -/
def coefficientSet (parent : I → P) : Set (I → ℝ) :=
  {theta | (∀ i, 0 ≤ theta i) ∧ ∀ p, coefficientSum parent theta p ≤ 1}

@[simp] theorem groupedCoefficient_self {I P : Type*}
    [DecidableEq P]
    (parent : I → P) (theta : I → ℝ) (i : I) :
    groupedCoefficient parent theta (parent i) i = theta i := by
  simp only [groupedCoefficient, ↓reduceIte]

theorem groupedCoefficient_nonneg {I P : Type*}
    [DecidableEq P] (parent : I → P) {theta : I → ℝ}
    (htheta : ∀ i, 0 ≤ theta i) (p : P) (i : I) :
    0 ≤ groupedCoefficient parent theta p i := by
  unfold groupedCoefficient
  split_ifs <;> simp_all

theorem coefficientSum_nonneg (parent : I → P) {theta : I → ℝ}
    (htheta : ∀ i, 0 ≤ theta i) (p : P) :
    0 ≤ coefficientSum parent theta p :=
  Finset.sum_nonneg fun i _ => groupedCoefficient_nonneg parent htheta p i

theorem coefficient_le_one (parent : I → P) {theta : I → ℝ}
    (htheta : theta ∈ coefficientSet parent) (i : I) : theta i ≤ 1 := by
  have hi : groupedCoefficient parent theta (parent i) i ≤
      coefficientSum parent theta (parent i) :=
    Finset.single_le_sum
      (fun j _ => groupedCoefficient_nonneg parent htheta.1 (parent i) j)
      (Finset.mem_univ i)
  simpa only [groupedCoefficient_self] using hi.trans (htheta.2 (parent i))

@[simp] theorem zero_mem_coefficientSet {I P : Type*}
    [Fintype I] [DecidableEq P] (parent : I → P) :
    (0 : I → ℝ) ∈ coefficientSet parent := by
  simp only [coefficientSet, coefficientSum, groupedCoefficient, mem_ofPred_eq, Pi.zero_apply,
      Std.le_refl, implies_true, ite_self, Finset.sum_const_zero, zero_le_one, and_self]

theorem coefficientSet_nonempty (parent : I → P) :
    (coefficientSet parent).Nonempty :=
  ⟨0, zero_mem_coefficientSet parent⟩

theorem continuous_coefficientSum {I P : Type*}
    [Fintype I] [DecidableEq P] (parent : I → P) (p : P) :
    Continuous (fun theta : I → ℝ => coefficientSum parent theta p) := by
  unfold coefficientSum
  apply continuous_finsetSum
  intro i _
  by_cases hi : parent i = p
  · simpa only [groupedCoefficient, hi, ite_true] using continuous_apply (i : I)
  · simpa only [groupedCoefficient, hi, ite_false] using
      (continuous_const : Continuous (fun _ : I → ℝ => (0 : ℝ)))

theorem isClosed_coefficientSet (parent : I → P) :
    IsClosed (coefficientSet parent) := by
  unfold coefficientSet
  simp only [Set.ofPred_and, Set.ofPred_forall]
  exact (isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)).inter
    (isClosed_iInter fun p => isClosed_le (continuous_coefficientSum parent p) continuous_const)

/-- Compactness uses a closed subset of the finite coefficient box, including the empty box. -/
theorem isCompact_coefficientSet (parent : I → P) :
    IsCompact (coefficientSet parent) := by
  have hbox : IsCompact {theta : I → ℝ | ∀ i, theta i ∈ Set.Icc (0 : ℝ) 1} :=
    isCompact_pi_infinite fun _ => isCompact_Icc
  apply hbox.of_isClosed_subset (isClosed_coefficientSet parent)
  intro theta htheta i
  exact ⟨htheta.1 i, coefficient_le_one parent htheta i⟩

/-- The parent input predicted from earlier candidates and one common terminal point. -/
def residualPoint (parent : I → P) (y : I → X) (b : X) (theta : I → ℝ) (p : P) : X :=
  b + ∑ i, groupedCoefficient parent theta p i • (y i - b)

/-- The residual point is an actual finite convex combination. -/
theorem residualPoint_eq {I P X : Type*} [Fintype I] [DecidableEq P]
    [NormedAddCommGroup X] [NormedSpace ℝ X] (parent : I → P) (y : I → X) (b : X)
    (theta : I → ℝ) (p : P) :
    residualPoint parent y b theta p =
      (1 - coefficientSum parent theta p) • b +
        ∑ i, groupedCoefficient parent theta p i • y i := by
  simp only [residualPoint, coefficientSum, smul_sub, Finset.sum_sub_distrib,
    ← Finset.sum_smul, sub_smul, one_smul]
  abel

/-- Nonnegative coefficients of mass at most one can be completed using the base point. -/
theorem residualPoint_mem (parent : I → P) {K : Set X} (hK : Convex ℝ K)
    (y : I → X) (hy : ∀ i, y i ∈ K) (b : X) (hb : b ∈ K)
    {theta : I → ℝ} (htheta : theta ∈ coefficientSet parent) (p : P) :
    residualPoint parent y b theta p ∈ K := by
  classical
  let w : Option I → ℝ := fun o =>
    match o with
    | none => 1 - coefficientSum parent theta p
    | some i => groupedCoefficient parent theta p i
  let z : Option I → X := fun o =>
    match o with
    | none => b
    | some i => y i
  have hw : ∀ o ∈ (Finset.univ : Finset (Option I)), 0 ≤ w o := by
    intro o _
    cases o with
    | none => exact sub_nonneg.mpr (htheta.2 p)
    | some i => exact groupedCoefficient_nonneg parent htheta.1 p i
  have hsum : ∑ o : Option I, w o = 1 := by
    simp only [coefficientSum, Fintype.sum_option, sub_add_cancel, w]
  have hz : ∀ o ∈ (Finset.univ : Finset (Option I)), z o ∈ K := by
    intro o _
    cases o with
    | none => exact hb
    | some i => exact hy i
  have hmem := hK.sum_mem hw hsum hz
  rw [residualPoint_eq]
  simpa only [Fintype.sum_option] using hmem

/-- Subtracting predictions at two coefficient values cancels the base point exactly. -/
theorem residualPoint_sub {I P X : Type*} [Fintype I] [DecidableEq P]
    [NormedAddCommGroup X] [NormedSpace ℝ X] (parent : I → P) (y : I → X) (b : X)
    (theta eta : I → ℝ) (p : P) :
    residualPoint parent y b theta p - residualPoint parent y b eta p =
      ∑ i, (groupedCoefficient parent theta p i -
        groupedCoefficient parent eta p i) • (y i - b) := by
  simp only [residualPoint, sub_smul, Finset.sum_sub_distrib]
  abel

/-- Uniform sum-norm coefficient bound for one parent input. -/
theorem residualPoint_norm_sub_le (parent : I → P) {K : Set X}
    (hdiam : ∀ a ∈ K, ∀ b ∈ K, ‖a - b‖ ≤ 1)
    (y : I → X) (hy : ∀ i, y i ∈ K) (b : X) (hb : b ∈ K)
    (theta eta : I → ℝ) (p : P) :
    ‖residualPoint parent y b theta p - residualPoint parent y b eta p‖ ≤
      ∑ i, |theta i - eta i| := by
  rw [residualPoint_sub]
  calc
    ‖∑ i, (groupedCoefficient parent theta p i -
        groupedCoefficient parent eta p i) • (y i - b)‖
        ≤ ∑ i, ‖(groupedCoefficient parent theta p i -
          groupedCoefficient parent eta p i) • (y i - b)‖ := norm_sum_le _ _
    _ ≤ ∑ i, |theta i - eta i| := by
      apply Finset.sum_le_sum
      intro i _
      by_cases hi : parent i = p
      · simp only [groupedCoefficient, hi, ite_true, norm_smul, Real.norm_eq_abs]
        exact mul_le_of_le_one_right (abs_nonneg _) (hdiam (y i) (hy i) b hb)
      · simp only [groupedCoefficient, hi, ↓reduceIte, sub_self, zero_smul, norm_zero, abs_nonneg]

/-- The closed norm ball, viewed in the weak topology, is closed. -/
theorem weaklyClosed_closedBallImage (r : ℝ) :
    IsClosed ((toWeakSpace ℝ X) '' Metric.closedBall (0 : X) r) := by
  have heq := (convex_closedBall (0 : X) r).toWeakSpace_closure ℝ
  rw [Metric.isClosed_closedBall.closure_eq] at heq
  rw [heq]
  exact isClosed_closure

/-- A uniform difference bound survives two weak limits along the same proper filter. -/
theorem norm_sub_le_of_weak_tendsto {F : Filter J} [F.NeBot]
    {a b : J → X} {za zb : X} {r : ℝ}
    (ha : Tendsto (fun j => toWeakSpace ℝ X (a j)) F (𝓝 (toWeakSpace ℝ X za)))
    (hb : Tendsto (fun j => toWeakSpace ℝ X (b j)) F (𝓝 (toWeakSpace ℝ X zb)))
    (hbound : ∀ j, ‖a j - b j‖ ≤ r) :
    ‖za - zb‖ ≤ r := by
  have hsub : Tendsto (fun j => toWeakSpace ℝ X (a j - b j)) F
      (𝓝 (toWeakSpace ℝ X (za - zb))) := by
    simpa only [map_sub] using ha.sub hb
  have hmem : toWeakSpace ℝ X (za - zb) ∈
      (toWeakSpace ℝ X) '' Metric.closedBall (0 : X) r :=
    (weaklyClosed_closedBallImage (X := X) r).mem_of_tendsto hsub
      (Filter.Eventually.of_forall fun j =>
        ⟨a j - b j, by simpa only [Metric.mem_closedBall, dist_zero_right] using hbound j,
          rfl⟩)
  obtain ⟨z, hz, heq⟩ := hmem
  have hz' : z = za - zb := (toWeakSpace ℝ X).injective heq
  rw [hz'] at hz
  simpa only [Metric.mem_closedBall, dist_zero_right] using hz

/-- In the default finite Pi metric, a sum-norm coefficient bound has constant `card I`. -/
theorem lipschitz_of_coefficient_bound {I X : Type*}
    [Fintype I] [NormedAddCommGroup X] [NormedSpace ℝ X]
    {S : Set (I → ℝ)} (f : S → X)
    (hf : ∀ theta eta, ‖f theta - f eta‖ ≤ ∑ i, |theta.val i - eta.val i|) :
    LipschitzWith (Fintype.card I : ℝ≥0) f := by
  apply LipschitzWith.of_dist_le_mul
  intro theta eta
  calc
    dist (f theta) (f eta) = ‖f theta - f eta‖ := dist_eq_norm _ _
    _ ≤ ∑ i, |theta.val i - eta.val i| := hf theta eta
    _ ≤ ∑ _i : I, dist theta eta := by
      apply Finset.sum_le_sum
      intro i _
      rw [Subtype.dist_eq theta eta]
      simpa only [Real.dist_eq] using dist_le_pi_dist theta.val eta.val i
    _ = (Fintype.card I : ℝ≥0) * dist theta eta := by simp only [Finset.sum_const,
        Finset.card_univ, nsmul_eq_mul, NNReal.coe_natCast]

/-- Continuity here has the norm topology on the target. -/
theorem continuous_of_coefficient_bound {S : Set (I → ℝ)} (f : S → X)
    (hf : ∀ theta eta, ‖f theta - f eta‖ ≤ ∑ i, |theta.val i - eta.val i|) :
    Continuous f :=
  (lipschitz_of_coefficient_bound f hf).continuous

/-- Weak convergence after evaluation preserves the coefficient bound. -/
theorem weakLimit_coefficient_bound {S : Set (I → ℝ)} {F : Filter J} [F.NeBot]
    (q : J → S → X) (z : S → X)
    (hz : ∀ theta, Tendsto (fun j => toWeakSpace ℝ X (q j theta)) F
      (𝓝 (toWeakSpace ℝ X (z theta))))
    (hq : ∀ j theta eta, ‖q j theta - q j eta‖ ≤ ∑ i, |theta.val i - eta.val i|)
    (theta eta : S) :
    ‖z theta - z eta‖ ≤ ∑ i, |theta.val i - eta.val i| :=
  norm_sub_le_of_weak_tendsto (hz theta) (hz eta) (fun j => hq j theta eta)

/-- Uniform coefficient bounds give norm continuity of the already evaluated weak limits. -/
theorem continuous_weakLimit_of_coefficient_bound {S : Set (I → ℝ)}
    {F : Filter J} [F.NeBot] (q : J → S → X) (z : S → X)
    (hz : ∀ theta, Tendsto (fun j => toWeakSpace ℝ X (q j theta)) F
      (𝓝 (toWeakSpace ℝ X (z theta))))
    (hq : ∀ j theta eta, ‖q j theta - q j eta‖ ≤ ∑ i, |theta.val i - eta.val i|) :
    Continuous z :=
  continuous_of_coefficient_bound z (weakLimit_coefficient_bound q z hz hq)

/-- Compactness of the coefficient space yields norm compactness of the weak-limit image. -/
theorem isCompact_weakLimit_image (parent : I → P) {F : Filter J} [F.NeBot]
    (q : J → coefficientSet parent → X) (z : coefficientSet parent → X)
    (hz : ∀ theta, Tendsto (fun j => toWeakSpace ℝ X (q j theta)) F
      (𝓝 (toWeakSpace ℝ X (z theta))))
    (hq : ∀ j theta eta, ‖q j theta - q j eta‖ ≤ ∑ i, |theta.val i - eta.val i|) :
    IsCompact (Set.range z) := by
  let : CompactSpace (coefficientSet parent) :=
    isCompact_iff_compactSpace.mp (isCompact_coefficientSet parent)
  exact isCompact_range (continuous_weakLimit_of_coefficient_bound q z hz hq)

end ReflexiveFixedPoints.Prediction

end

end OAI

end

end _Consolidated_022

-- Source: OAI.Analysis.Nonexpansive.Resolvents
section _Consolidated_023

/-!
# Resolvents of an actual nonexpansive selfmap

The affine contraction is constructed on the norm-metric subtype of the
closed convex set. Its fixed point is supplied by the Banach contraction
theorem. The resulting resolvents are nonexpansive in their anchor, have
the exact displacement coefficient `n - 1`, and have defect at most `1/n`
when all distances in the set are at most one.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}

namespace ResolventConstruction

def step (hKconvex : Convex ℝ K) (T : K → K)
    (t : ℝ) (ht : 0 ≤ t) (ht1 : t ≤ 1) (a v : K) : K :=
  ⟨t • (a : X) + (1 - t) • (T v : X),
    hKconvex a.property (T v).property ht (sub_nonneg.mpr ht1) (by ring)⟩

theorem step_contracting (hKconvex : Convex ℝ K) (T : K → K)
    (hT : LipschitzWith 1 T) (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) (a : K) :
    ContractingWith (⟨1 - t, sub_nonneg.mpr ht1⟩ : NNReal)
      (step hKconvex T t ht.le ht1 a) := by
  refine ⟨?_, LipschitzWith.of_dist_le_mul fun v w => ?_⟩
  · change 1 - t < 1
    linarith
  · have hTw : ‖(T v : X) - (T w : X)‖ ≤ ‖(v : X) - (w : X)‖ := by
      simpa only [NNReal.coe_one, one_mul, Subtype.dist_eq, dist_eq_norm]
        using hT.dist_le_mul v w
    simp only [Subtype.dist_eq, dist_eq_norm]
    change ‖(t • (a : X) + (1 - t) • (T v : X)) -
        (t • (a : X) + (1 - t) • (T w : X))‖ ≤
      (1 - t) * ‖(v : X) - (w : X)‖
    rw [show (t • (a : X) + (1 - t) • (T v : X)) -
        (t • (a : X) + (1 - t) • (T w : X)) =
        (1 - t) • ((T v : X) - (T w : X)) by module,
      norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr ht1)]
    exact mul_le_mul_of_nonneg_left hTw (sub_nonneg.mpr ht1)

variable [CompleteSpace X]

def atWeight (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) (a : K) : K :=
  letI : CompleteSpace K := hKclosed.completeSpace_coe
  letI : Nonempty K := ⟨a⟩
  (step_contracting hKconvex T hT t ht ht1 a).fixedPoint
    (step hKconvex T t ht.le ht1 a)

theorem atWeight_equation (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) (a : K) :
    (atWeight hKclosed hKconvex T hT t ht ht1 a : X) =
      t • (a : X) + (1 - t) •
        (T (atWeight hKclosed hKconvex T hT t ht ht1 a) : X) := by
  let : CompleteSpace K := hKclosed.completeSpace_coe
  let : Nonempty K := ⟨a⟩
  have hf := (step_contracting hKconvex T hT t ht ht1 a).fixedPoint_isFixedPt
  exact (congrArg Subtype.val hf).symm

theorem atWeight_unique (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) (a v : K)
    (hv : (v : X) = t • (a : X) + (1 - t) • (T v : X)) :
    v = atWeight hKclosed hKconvex T hT t ht ht1 a := by
  let : CompleteSpace K := hKclosed.completeSpace_coe
  let : Nonempty K := ⟨a⟩
  apply (step_contracting hKconvex T hT t ht ht1 a).fixedPoint_unique
  apply Subtype.ext
  exact hv.symm

theorem atWeight_nonexpansive (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) :
    LipschitzWith 1 (atWeight hKclosed hKconvex T hT t ht ht1) := by
  apply LipschitzWith.mk_one
  intro a b
  let v := atWeight hKclosed hKconvex T hT t ht ht1 a
  let w := atWeight hKclosed hKconvex T hT t ht ht1 b
  have hv := atWeight_equation hKclosed hKconvex T hT t ht ht1 a
  have hw := atWeight_equation hKclosed hKconvex T hT t ht ht1 b
  have hid : (v : X) - (w : X) =
      t • ((a : X) - (b : X)) + (1 - t) • ((T v : X) - (T w : X)) := by
    calc
      (v : X) - (w : X) =
          (t • (a : X) + (1 - t) • (T v : X)) -
            (t • (b : X) + (1 - t) • (T w : X)) := congrArg₂ (· - ·) hv hw
      _ = _ := by module
  have hTw : ‖(T v : X) - (T w : X)‖ ≤ ‖(v : X) - (w : X)‖ := by
    simpa only [NNReal.coe_one, one_mul, Subtype.dist_eq, dist_eq_norm]
      using hT.dist_le_mul v w
  have hbound : ‖(v : X) - (w : X)‖ ≤
      t * ‖(a : X) - (b : X)‖ + (1 - t) * ‖(v : X) - (w : X)‖ := by
    calc
      ‖(v : X) - (w : X)‖ =
          ‖t • ((a : X) - (b : X)) + (1 - t) • ((T v : X) - (T w : X))‖ :=
        congrArg norm hid
      _ ≤ ‖t • ((a : X) - (b : X))‖ +
          ‖(1 - t) • ((T v : X) - (T w : X))‖ := norm_add_le _ _
      _ = t * ‖(a : X) - (b : X)‖ +
          (1 - t) * ‖(T v : X) - (T w : X)‖ := by
        rw [norm_smul, norm_smul, Real.norm_of_nonneg ht.le,
          Real.norm_of_nonneg (sub_nonneg.mpr ht1)]
      _ ≤ _ := add_le_add_right
        (mul_le_mul_of_nonneg_left hTw (sub_nonneg.mpr ht1)) _
  change dist (v : X) (w : X) ≤ dist (a : X) (b : X)
  simp only [dist_eq_norm]
  apply (mul_le_mul_iff_right₀ ht).mp
  nlinarith

theorem atWeight_defect_le (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) (a : K) :
    ‖(T (atWeight hKclosed hKconvex T hT t ht ht1 a) : X) -
      (atWeight hKclosed hKconvex T hT t ht ht1 a : X)‖ ≤ t := by
  let v := atWeight hKclosed hKconvex T hT t ht ht1 a
  have hv := atWeight_equation hKclosed hKconvex T hT t ht ht1 a
  have hid : (T v : X) - (v : X) = t • ((T v : X) - (a : X)) := by
    calc
      (T v : X) - (v : X) =
          (T v : X) - (t • (a : X) + (1 - t) • (T v : X)) :=
        congrArg (fun z : X => (T v : X) - z) hv
      _ = _ := by module
  change ‖(T v : X) - (v : X)‖ ≤ t
  rw [hid, norm_smul, Real.norm_of_nonneg ht.le]
  exact (mul_le_mul_of_nonneg_left (hdiam (T v) a) ht.le).trans_eq (mul_one t)

theorem atWeight_displacement_le (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (t : ℝ) (ht : 0 < t) (ht1 : t ≤ 1) (a : K) :
    ‖(atWeight hKclosed hKconvex T hT t ht ht1 a : X) - (a : X)‖ ≤
      ((1 - t) / t) * ‖(T a : X) - (a : X)‖ := by
  let v := atWeight hKclosed hKconvex T hT t ht ht1 a
  have hv := atWeight_equation hKclosed hKconvex T hT t ht ht1 a
  have hid : (v : X) - (a : X) =
      (1 - t) • (((T v : X) - (T a : X)) + ((T a : X) - (a : X))) := by
    calc
      (v : X) - (a : X) =
          (t • (a : X) + (1 - t) • (T v : X)) - (a : X) :=
        congrArg (fun z : X => z - (a : X)) hv
      _ = _ := by module
  have hTa : ‖(T v : X) - (T a : X)‖ ≤ ‖(v : X) - (a : X)‖ := by
    simpa only [NNReal.coe_one, one_mul, Subtype.dist_eq, dist_eq_norm]
      using hT.dist_le_mul v a
  have hbound : ‖(v : X) - (a : X)‖ ≤
      (1 - t) * (‖(v : X) - (a : X)‖ + ‖(T a : X) - (a : X)‖) := by
    calc
      ‖(v : X) - (a : X)‖ =
          (1 - t) * ‖((T v : X) - (T a : X)) + ((T a : X) - (a : X))‖ := by
        rw [hid, norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr ht1)]
      _ ≤ (1 - t) * (‖(T v : X) - (T a : X)‖ + ‖(T a : X) - (a : X)‖) :=
        mul_le_mul_of_nonneg_left (norm_add_le _ _) (sub_nonneg.mpr ht1)
      _ ≤ _ := mul_le_mul_of_nonneg_left (add_le_add_left hTa _)
        (sub_nonneg.mpr ht1)
  have hquot : ‖(v : X) - (a : X)‖ ≤
      ((1 - t) * ‖(T a : X) - (a : X)‖) / t := by
    apply (le_div_iff₀ ht).mpr
    nlinarith
  simpa only [div_mul_eq_mul_div] using hquot

theorem weight_pos (n : ℕ) (hn : 1 ≤ n) : 0 < (n : ℝ)⁻¹ := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn)
  exact inv_pos.mpr hn'

theorem weight_le_one (n : ℕ) (hn : 1 ≤ n) : (n : ℝ)⁻¹ ≤ 1 := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  simpa only [one_div, inv_one] using one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 1) hn'

end ResolventConstruction

variable [CompleteSpace X]

def resolvent (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (n : ℕ) (hn : 1 ≤ n) : K → K :=
  ResolventConstruction.atWeight hKclosed hKconvex T hT (n : ℝ)⁻¹
    (ResolventConstruction.weight_pos n hn) (ResolventConstruction.weight_le_one n hn)

theorem resolvent_equation (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (n : ℕ) (hn : 1 ≤ n) (a : K) :
    (resolvent hKclosed hKconvex T hT n hn a : X) =
      (n : ℝ)⁻¹ • (a : X) + (1 - (n : ℝ)⁻¹) •
        (T (resolvent hKclosed hKconvex T hT n hn a) : X) :=
  ResolventConstruction.atWeight_equation hKclosed hKconvex T hT _ _ _ a

theorem resolvent_unique (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (n : ℕ) (hn : 1 ≤ n) (a v : K)
    (hv : (v : X) = (n : ℝ)⁻¹ • (a : X) + (1 - (n : ℝ)⁻¹) • (T v : X)) :
    v = resolvent hKclosed hKconvex T hT n hn a :=
  ResolventConstruction.atWeight_unique hKclosed hKconvex T hT _ _ _ a v hv

theorem resolvent_one (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) :
    resolvent hKclosed hKconvex T hT 1 (by decide) = id := by
  funext a
  apply Subtype.ext
  simpa only [id_eq, Nat.cast_one, inv_one, one_smul, sub_self, zero_smul,
      add_zero] using resolvent_equation hKclosed hKconvex T hT 1 (by decide) a

theorem resolvent_nonexpansive (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (n : ℕ) (hn : 1 ≤ n) :
    LipschitzWith 1 (resolvent hKclosed hKconvex T hT n hn) :=
  ResolventConstruction.atWeight_nonexpansive hKclosed hKconvex T hT _ _ _

theorem resolvent_defect_le (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (n : ℕ) (hn : 1 ≤ n) (a : K) :
    ‖(T (resolvent hKclosed hKconvex T hT n hn a) : X) -
      (resolvent hKclosed hKconvex T hT n hn a : X)‖ ≤ 1 / (n : ℝ) := by
  simpa only [resolvent, one_div] using
    ResolventConstruction.atWeight_defect_le hKclosed hKconvex T hT hdiam
      (n : ℝ)⁻¹ (ResolventConstruction.weight_pos n hn)
      (ResolventConstruction.weight_le_one n hn) a

theorem resolvent_displacement_le (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (n : ℕ) (hn : 1 ≤ n) (a : K) :
    ‖(resolvent hKclosed hKconvex T hT n hn a : X) - (a : X)‖ ≤
      ((n : ℝ) - 1) * ‖(T a : X) - (a : X)‖ := by
  have hn0 : (n : ℝ) ≠ 0 := ne_of_gt (by
    exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn) : (0 : ℝ) < n)
  have hcoeff : (1 - (n : ℝ)⁻¹) / (n : ℝ)⁻¹ = (n : ℝ) - 1 := by
    rw [div_inv_eq_mul, sub_mul, one_mul, inv_mul_cancel₀ hn0]
  simpa only [resolvent, hcoeff] using
    ResolventConstruction.atWeight_displacement_le hKclosed hKconvex T hT
      (n : ℝ)⁻¹ (ResolventConstruction.weight_pos n hn)
      (ResolventConstruction.weight_le_one n hn) a

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_023

-- Source: OAI.Analysis.Nonexpansive.GeneratedMaps
section _Consolidated_024

/-!
# The finitely generated family of nonexpansive selfmaps

The family consists of actual maps of the norm subtype. Its constructors
are identity, resolvents, composition, and binary convex combinations.
Its image in the ambient module of maps to `X` is convex, and the finite
convex-combination theorem below proves closure under every finite family.
Thus the binary presentation also gives closure under finite convex combinations. All displacement
constants are proved from the derivation.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set
open scoped BigOperators

namespace ReflexiveFixedPoints

universe u v

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}

/-- The ambient representative of an actual selfmap. -/
def ambientMap (g : K → K) : K → X := fun a => g a

@[simp] theorem ambientMap_apply {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {K : Set X} (g : K → K) (a : K) :
    ambientMap g a = (g a : X) := rfl

theorem ambientMap_injective {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {K : Set X} : Function.Injective (ambientMap (K := K)) := by
  intro f g h
  funext a
  apply Subtype.ext
  exact congrFun h a

/-- A binary convex combination, with membership proved in the ambient space. -/
def convexMix (hKconvex : Convex ℝ K) (f g : K → K)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) : K → K :=
  fun x => ⟨a • (f x : X) + b • (g x : X),
    hKconvex (f x).property (g x).property ha hb hab⟩

@[simp] theorem convexMix_val (hKconvex : Convex ℝ K) (f g : K → K)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) (x : K) :
    (convexMix hKconvex f g a b ha hb hab x : X) =
      a • (f x : X) + b • (g x : X) := rfl

theorem convexMix_nonexpansive (hKconvex : Convex ℝ K) (f g : K → K)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (hf : LipschitzWith 1 f) (hg : LipschitzWith 1 g) :
    LipschitzWith 1 (convexMix hKconvex f g a b ha hb hab) := by
  apply LipschitzWith.mk_one
  intro x y
  have hfx : ‖(f x : X) - (f y : X)‖ ≤ ‖(x : X) - (y : X)‖ := by
    simpa only [Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
      using hf.dist_le_mul x y
  have hgx : ‖(g x : X) - (g y : X)‖ ≤ ‖(x : X) - (y : X)‖ := by
    simpa only [Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
      using hg.dist_le_mul x y
  change dist (a • (f x : X) + b • (g x : X))
      (a • (f y : X) + b • (g y : X)) ≤ dist (x : X) (y : X)
  simp only [dist_eq_norm]
  calc
    ‖(a • (f x : X) + b • (g x : X)) -
        (a • (f y : X) + b • (g y : X))‖ =
        ‖a • ((f x : X) - (f y : X)) +
          b • ((g x : X) - (g y : X))‖ := by
      rw [smul_sub, smul_sub, add_sub_add_comm]
    _ ≤ ‖a • ((f x : X) - (f y : X))‖ +
        ‖b • ((g x : X) - (g y : X))‖ := norm_add_le _ _
    _ = a * ‖(f x : X) - (f y : X)‖ +
        b * ‖(g x : X) - (g y : X)‖ := by
      rw [norm_smul, norm_smul, Real.norm_of_nonneg ha, Real.norm_of_nonneg hb]
    _ ≤ a * ‖(x : X) - (y : X)‖ + b * ‖(x : X) - (y : X)‖ :=
      add_le_add (mul_le_mul_of_nonneg_left hfx ha)
        (mul_le_mul_of_nonneg_left hgx hb)
    _ = ‖(x : X) - (y : X)‖ := by rw [← add_mul, hab, one_mul]

theorem convexMix_displacement (hKconvex : Convex ℝ K) (T f g : K → K)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (cf cg : ℝ)
    (hf : ∀ x : K, ‖(f x : X) - (x : X)‖ ≤ cf * ‖(T x : X) - (x : X)‖)
    (hg : ∀ x : K, ‖(g x : X) - (x : X)‖ ≤ cg * ‖(T x : X) - (x : X)‖)
    (x : K) :
    ‖(convexMix hKconvex f g a b ha hb hab x : X) - (x : X)‖ ≤
      (a * cf + b * cg) * ‖(T x : X) - (x : X)‖ := by
  change ‖a • (f x : X) + b • (g x : X) - (x : X)‖ ≤
    (a * cf + b * cg) * ‖(T x : X) - (x : X)‖
  have hsplit : a • (f x : X) + b • (g x : X) - (x : X) =
      a • ((f x : X) - (x : X)) + b • ((g x : X) - (x : X)) := by
    rw [smul_sub, smul_sub, sub_add_sub_comm, ← add_smul, hab, one_smul]
  rw [hsplit]
  calc
    ‖a • ((f x : X) - (x : X)) + b • ((g x : X) - (x : X))‖ ≤
        ‖a • ((f x : X) - (x : X))‖ + ‖b • ((g x : X) - (x : X))‖ :=
      norm_add_le _ _
    _ = a * ‖(f x : X) - (x : X)‖ + b * ‖(g x : X) - (x : X)‖ := by
      rw [norm_smul, norm_smul, Real.norm_of_nonneg ha, Real.norm_of_nonneg hb]
    _ ≤ a * (cf * ‖(T x : X) - (x : X)‖) +
        b * (cg * ‖(T x : X) - (x : X)‖) :=
      add_le_add (mul_le_mul_of_nonneg_left (hf x) ha)
        (mul_le_mul_of_nonneg_left (hg x) hb)
    _ = (a * cf + b * cg) * ‖(T x : X) - (x : X)‖ := by
      rw [add_mul, mul_assoc, mul_assoc]

/-- Right composition is precomposition of the pointwise combination. -/
theorem convexMix_comp_right (hKconvex : Convex ℝ K) (f g k : K → K)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) :
    convexMix hKconvex f g a b ha hb hab ∘ k =
      convexMix hKconvex (f ∘ k) (g ∘ k) a b ha hb hab := rfl

/-- An actual finite pointwise convex combination, for arbitrary finite index universes. -/
def convexCombination (hKconvex : Convex ℝ K) {ι : Type v} [Fintype ι]
    (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i) (hsum : ∑ i, w i = 1)
    (g : ι → K → K) : K → K :=
  fun a => ⟨∑ i, w i • (g i a : X),
    hKconvex.sum_mem (fun i _ => hw i) hsum (fun i _ => (g i a).property)⟩

@[simp] theorem convexCombination_val (hKconvex : Convex ℝ K)
    {ι : Type v} [Fintype ι] (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hsum : ∑ i, w i = 1) (g : ι → K → K) (a : K) :
    (convexCombination hKconvex w hw hsum g a : X) =
      ∑ i, w i • (g i a : X) := rfl

theorem ambientMap_convexCombination (hKconvex : Convex ℝ K)
    {ι : Type v} [Fintype ι] (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hsum : ∑ i, w i = 1) (g : ι → K → K) :
    ambientMap (convexCombination hKconvex w hw hsum g) =
      ∑ i, w i • ambientMap (g i) := by
  funext a
  simp only [ambientMap_apply, convexCombination_val, Finset.sum_apply, Pi.smul_apply]

theorem convexCombination_comp_right (hKconvex : Convex ℝ K)
    {ι : Type v} [Fintype ι] (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hsum : ∑ i, w i = 1) (g : ι → K → K) (k : K → K) :
    convexCombination hKconvex w hw hsum g ∘ k =
      convexCombination hKconvex w hw hsum (fun i => g i ∘ k) := rfl

variable [CompleteSpace X]

/-- The actual family generated using finitely many constructors. -/
inductive Generated (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) : (K → K) → Prop where
  | id : Generated hKclosed hKconvex T hT id
  | resolvent (n : ℕ) (hn : 1 ≤ n) :
      Generated hKclosed hKconvex T hT
        (ReflexiveFixedPoints.resolvent hKclosed hKconvex T hT n hn)
  | comp {f g : K → K} (hf : Generated hKclosed hKconvex T hT f)
      (hg : Generated hKclosed hKconvex T hT g) :
      Generated hKclosed hKconvex T hT (f ∘ g)
  | mix {f g : K → K} (hf : Generated hKclosed hKconvex T hT f)
      (hg : Generated hKclosed hKconvex T hT g)
      (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) :
      Generated hKclosed hKconvex T hT (convexMix hKconvex f g a b ha hb hab)

variable {hKclosed : IsClosed K} {hKconvex : Convex ℝ K}
variable {T : K → K} {hT : LipschitzWith 1 T}

theorem generated_nonexpansive {g : K → K}
    (hg : Generated hKclosed hKconvex T hT g) : LipschitzWith 1 g := by
  induction hg with
  | id => exact LipschitzWith.id
  | resolvent n hn => exact resolvent_nonexpansive hKclosed hKconvex T hT n hn
  | comp hf hg ihf ihg => simpa only [one_mul] using ihf.comp ihg
  | @mix f g hf hg a b ha hb hab ihf ihg =>
      exact convexMix_nonexpansive hKconvex f g a b ha hb hab ihf ihg

/-- Every generated map has a finite nonnegative displacement constant. -/
theorem generated_displacement {g : K → K}
    (hg : Generated hKclosed hKconvex T hT g) :
    ∃ c : ℝ, 0 ≤ c ∧ ∀ a : K,
      ‖(g a : X) - (a : X)‖ ≤ c * ‖(T a : X) - (a : X)‖ := by
  induction hg with
  | id => exact ⟨0, le_rfl, fun a => by simp⟩
  | resolvent n hn =>
      have hn' : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      exact ⟨(n : ℝ) - 1, sub_nonneg.mpr hn',
        resolvent_displacement_le hKclosed hKconvex T hT n hn⟩
  | @comp f g hf hg ihf ihg =>
      obtain ⟨cf, hcf, hdf⟩ := ihf
      obtain ⟨cg, hcg, hdg⟩ := ihg
      refine ⟨cg + cf, add_nonneg hcg hcf, ?_⟩
      intro a
      have hfg : ‖(f (g a) : X) - (f a : X)‖ ≤ ‖(g a : X) - (a : X)‖ := by
        simpa only [Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
          using (generated_nonexpansive hf).dist_le_mul (g a) a
      change ‖(f (g a) : X) - (a : X)‖ ≤ (cg + cf) * ‖(T a : X) - (a : X)‖
      calc
        ‖(f (g a) : X) - (a : X)‖ ≤
            ‖(f (g a) : X) - (f a : X)‖ + ‖(f a : X) - (a : X)‖ :=
          norm_sub_le_norm_sub_add_norm_sub _ _ _
        _ ≤ ‖(g a : X) - (a : X)‖ + ‖(f a : X) - (a : X)‖ :=
          add_le_add_left hfg _
        _ ≤ cg * ‖(T a : X) - (a : X)‖ + cf * ‖(T a : X) - (a : X)‖ :=
          add_le_add (hdg a) (hdf a)
        _ = (cg + cf) * ‖(T a : X) - (a : X)‖ := (add_mul _ _ _).symm
  | @mix f g hf hg a b ha hb hab ihf ihg =>
      obtain ⟨cf, hcf, hdf⟩ := ihf
      obtain ⟨cg, hcg, hdg⟩ := ihg
      exact ⟨a * cf + b * cg, add_nonneg (mul_nonneg ha hcf) (mul_nonneg hb hcg),
        convexMix_displacement hKconvex T f g a b ha hb hab cf cg hdf hdg⟩

/-- The ambient function-space image of the generated actual selfmaps. -/
def ambientGenerated (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) : Set (K → X) :=
  ambientMap '' {g | Generated hKclosed hKconvex T hT g}

theorem ambientMap_mem_ambientGenerated {g : K → K}
    (hg : Generated hKclosed hKconvex T hT g) :
    ambientMap g ∈ ambientGenerated hKclosed hKconvex T hT := ⟨g, hg, rfl⟩

theorem generated_of_ambient_mem {g : K → K}
    (hg : ambientMap g ∈ ambientGenerated hKclosed hKconvex T hT) :
    Generated hKclosed hKconvex T hT g := by
  obtain ⟨f, hf, hfg⟩ := hg
  have h : f = g := ambientMap_injective hfg
  exact h ▸ hf

theorem ambientMap_mem_ambientGenerated_iff {g : K → K} :
    ambientMap g ∈ ambientGenerated hKclosed hKconvex T hT ↔
      Generated hKclosed hKconvex T hT g :=
  ⟨generated_of_ambient_mem, ambientMap_mem_ambientGenerated⟩

theorem convex_ambientGenerated (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) :
    Convex ℝ (ambientGenerated hKclosed hKconvex T hT) := by
  rintro f ⟨f', hf, rfl⟩ g ⟨g', hg, rfl⟩ a b ha hb hab
  exact ⟨convexMix hKconvex f' g' a b ha hb hab,
    Generated.mix hf hg a b ha hb hab, rfl⟩

theorem convexHull_subset_ambientGenerated {S : Set (K → X)}
    (hS : S ⊆ ambientGenerated hKclosed hKconvex T hT) :
    convexHull ℝ S ⊆ ambientGenerated hKclosed hKconvex T hT :=
  convexHull_min hS (convex_ambientGenerated hKclosed hKconvex T hT)

/-- Binary generation is closed under every finite pointwise convex combination. -/
theorem generated_convexCombination {ι : Type v} [Fintype ι]
    (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i) (hsum : ∑ i, w i = 1)
    (g : ι → K → K) (hg : ∀ i, Generated hKclosed hKconvex T hT (g i)) :
    Generated hKclosed hKconvex T hT (convexCombination hKconvex w hw hsum g) := by
  apply generated_of_ambient_mem
  rw [ambientMap_convexCombination]
  exact (convex_ambientGenerated hKclosed hKconvex T hT).sum_mem
    (fun i _ => hw i) hsum (fun i _ => ambientMap_mem_ambientGenerated (hg i))

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_024

-- Source: OAI.Analysis.Nonexpansive.SeparableInvariant
section _Consolidated_025

/-!
# A separable closed convex invariant subset

Starting at one point, repeatedly adjoin its current set's image and take
the closed convex hull. The closure of the increasing union is invariant.
The map always has domain `C`; no ambient extension is used.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set TopologicalSpace

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The successive closed convex hulls used in the separable reduction. -/
private def separableInvariantStage (C : Set X) (F : C → C) (a : X) : ℕ → Set X
  | 0 => {a}
  | n + 1 => closure (convexHull ℝ
      (separableInvariantStage C F a n ∪
        (fun x : C => (F x : X)) ''
          ((Subtype.val : C → X) ⁻¹' separableInvariantStage C F a n)))

/-- Every nonempty closed bounded convex set with a nonexpansive self-map
contains a nonempty closed bounded convex separable invariant subset. -/
theorem exists_separable_invariant_subset {C : Set X}
    (hne : C.Nonempty) (hclosed : IsClosed C) (hbounded : Bornology.IsBounded C)
    (hconvex : Convex ℝ C) (F : C → C) (hF : LipschitzWith 1 F) :
    ∃ S : Set X, S ⊆ C ∧ S.Nonempty ∧ IsClosed S ∧ Bornology.IsBounded S ∧
      Convex ℝ S ∧ IsSeparable S ∧ InvariantSubset C F S := by
  obtain ⟨a, ha⟩ := hne
  let A : ℕ → Set X := separableInvariantStage C F a
  let g : C → X := fun x => (F x : X)
  have hg : Continuous g := continuous_subtypeVal.comp hF.continuous
  have hsucc (n : ℕ) :
      A (n + 1) = closure (convexHull ℝ
        (A n ∪ g '' ((Subtype.val : C → X) ⁻¹' A n))) := rfl
  have hAsub : ∀ n, A n ⊆ C := by
    intro n
    induction n with
    | zero =>
        simpa only [A, separableInvariantStage, singleton_subset_iff] using ha
    | succ n ih =>
        rw [hsucc]
        apply closure_minimal _ hclosed
        apply convexHull_min _ hconvex
        rintro x (hx | ⟨y, hy, rfl⟩)
        · exact ih hx
        · exact (F y).property
  have hAmono : Monotone A := by
    apply monotone_nat_of_le_succ
    intro n x hx
    rw [hsucc]
    exact subset_closure (subset_convexHull ℝ _ (Or.inl hx))
  have hAconv : ∀ n, Convex ℝ (A n) := by
    intro n
    cases n with
    | zero => exact convex_singleton a
    | succ n =>
        rw [hsucc]
        exact (convex_convexHull ℝ _).closure
  have hAsep : ∀ n, IsSeparable (A n) := by
    intro n
    induction n with
    | zero => exact (countable_singleton a).isSeparable
    | succ n ih =>
        rw [hsucc]
        have hp : IsSeparable ((Subtype.val : C → X) ⁻¹' A n) :=
          Topology.IsEmbedding.subtypeVal.isSeparable_preimage ih
        have hu : IsSeparable (A n ∪ g '' ((Subtype.val : C → X) ⁻¹' A n)) :=
          ih.union (hp.image hg)
        apply IsSeparable.closure
        exact (hu.span (R := ℝ)).mono
          (convexHull_min Submodule.subset_span (Submodule.span ℝ _).convex)
  let U : Set X := ⋃ n, A n
  have hUsub : U ⊆ C := iUnion_subset hAsub
  have hSsub : closure U ⊆ C := closure_minimal hUsub hclosed
  have hUconv : Convex ℝ U :=
    hAmono.directed_le.convex_iUnion (fun {n} => hAconv n)
  have hUimage : (Subtype.val : C → X) '' ((Subtype.val : C → X) ⁻¹' U) = U := by
    apply Subset.antisymm
    · exact image_preimage_subset _ _
    · intro x hx
      exact ⟨⟨x, hUsub hx⟩, hx, rfl⟩
  have hmap : MapsTo g ((Subtype.val : C → X) ⁻¹' U) U := by
    intro x hx
    change (x : X) ∈ ⋃ n, A n at hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    apply mem_iUnion.mpr
    refine ⟨n + 1, ?_⟩
    rw [hsucc]
    exact subset_closure (subset_convexHull ℝ _ (Or.inr ⟨x, hn, rfl⟩))
  refine ⟨closure U, hSsub, ?_, isClosed_closure, hbounded.subset hSsub,
    hUconv.closure, (IsSeparable.iUnion hAsep).closure, ?_⟩
  · refine ⟨a, subset_closure ?_⟩
    exact mem_iUnion.mpr ⟨0, by simp only [A, separableInvariantStage, mem_singleton_iff]⟩
  · intro x hx
    have hxc : x ∈ closure ((Subtype.val : C → X) ⁻¹' U) := by
      rw [Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, hUimage]
      exact hx
    exact hmap.closure hg hxc

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_025

-- Source: OAI.Analysis.Nonexpansive.SequentialHistory
section _Consolidated_026

/-!
# Immutable histories whose new entry is checked against the complete past

Each stored entry is legal for its exact preceding list. Later appends preserve
that past, so data chosen before current weights cannot be retrospectively
changed by removing candidates.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

namespace ReflexiveFixedPoints

universe u

/-- Validity records chronology, not merely membership in an unordered set. -/
inductive SequentialHistory {R : Type u} (legal : List R → R → Prop) : List R → Prop
  | nil : SequentialHistory legal []
  | snoc {past : List R} {entry : R} :
      SequentialHistory legal past → legal past entry →
        SequentialHistory legal (past ++ [entry])

namespace SequentialHistory

variable {R : Type u} {legal : List R → R → Prop}

/-- Every entry was admitted using its exact earlier prefix. -/
theorem legal_get {entries : List R} (h : SequentialHistory legal entries)
    (i : ℕ) (hi : i < entries.length) :
    legal (entries.take i) entries[i] := by
  induction h generalizing i with
  | nil => simp only [List.length_nil, not_lt_zero] at hi
  | @snoc past entry history step ih =>
      by_cases hp : i < past.length
      · simpa only [List.take_append_of_le_length (Nat.le_of_lt hp), List.getElem_append_left hp]
          using ih i hp
      · have hi' : i < past.length + 1 := by
          simpa only [List.length_append, List.length_singleton] using hi
        have heq : i = past.length :=
          Nat.le_antisymm (Nat.le_of_lt_succ hi') (Nat.le_of_not_gt hp)
        subst i
        simpa only [List.take_append_of_le_length (Nat.le_refl past.length),
          List.take_length, List.getElem_append_right (Nat.le_refl past.length),
          Nat.sub_self, List.getElem_cons_zero] using step

/-- Every initial segment remains a valid history. -/
theorem take {entries : List R} (h : SequentialHistory legal entries) (n : ℕ) :
    SequentialHistory legal (entries.take n) := by
  induction n with
  | zero => simpa only [List.take_zero] using (SequentialHistory.nil (legal := legal))
  | succ n ih =>
      by_cases hn : n < entries.length
      · rw [← List.take_append_getElem hn]
        exact SequentialHistory.snoc ih (h.legal_get n hn)
      · rw [List.take_of_length_le (Nat.le_trans (Nat.le_of_not_gt hn) (Nat.le_succ n))]
        exact h

end SequentialHistory

/-- A state type in which every possible state already has a legal complete history. -/
structure HistoryState (R : Type u) (legal : List R → R → Prop) where
  entries : List R
  valid : SequentialHistory legal entries

namespace HistoryState

variable {R : Type u} {legal : List R → R → Prop}

/-- Start with the empty chronological history. -/
def empty : HistoryState R legal := ⟨[], SequentialHistory.nil⟩

/-- Append one newly chosen record without changing any previous record. -/
def append (s : HistoryState R legal) (entry : R) (h : legal s.entries entry) :
    HistoryState R legal :=
  ⟨s.entries ++ [entry], SequentialHistory.snoc s.valid h⟩

@[simp] theorem append_entries (s : HistoryState R legal) (entry : R)
    (h : legal s.entries entry) :
    (s.append entry h).entries = s.entries ++ [entry] := rfl

@[simp] theorem append_length (s : HistoryState R legal) (entry : R)
    (h : legal s.entries entry) :
    (s.append entry h).entries.length = s.entries.length + 1 := by
  simp [append]

/-- Earlier records are preserved literally. -/
theorem append_get_old (s : HistoryState R legal) (entry : R)
    (h : legal s.entries entry) (i : ℕ) (hi : i < s.entries.length) :
    (s.append entry h).entries[i]'(by simpa using Nat.lt_succ_of_lt hi) = s.entries[i] := by
  exact List.getElem_append_left hi

/-- The prefix used to choose an earlier record is preserved literally. -/
theorem append_take_old (s : HistoryState R legal) (entry : R)
    (h : legal s.entries entry) (n : ℕ) (hn : n ≤ s.entries.length) :
    (s.append entry h).entries.take n = s.entries.take n :=
  List.take_append_of_le_length hn

/-- Recover the exact preceding-history law for any actual stored entry. -/
theorem legal_get (s : HistoryState R legal) (i : ℕ) (hi : i < s.entries.length) :
    legal (s.entries.take i) s.entries[i] := s.valid.legal_get i hi

end HistoryState
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_026

-- Source: OAI.Analysis.Nonexpansive.SwitchingNorm
section _Consolidated_027

/-!
# Norm estimates for the actual switching differences

These elementary estimates are applied to root outputs from one chronological
switching experiment.  The construction of those outputs and their before- and
after-block bounds is separate from the linear-functional calculations here.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- A functional of operator norm at most one is bounded by the given norm. -/
theorem abs_functional_apply_le_norm (f : X →L[ℝ] ℝ) (hf : ‖f‖ ≤ 1) (z : X) :
    |f z| ≤ ‖z‖ := by
  calc
    |f z| = ‖f z‖ := (Real.norm_eq_abs _).symm
    _ ≤ ‖f‖ * ‖z‖ := f.le_opNorm z
    _ ≤ 1 * ‖z‖ := mul_le_mul_of_nonneg_right hf (norm_nonneg z)
    _ = ‖z‖ := one_mul _

/-- Transfer a detector from two comparison points to the actual before/after
outputs.  This uses linearity only of the detector, not of the node maps. -/
theorem detector_transfer_le (f : X →L[ℝ] ℝ) (hf : ‖f‖ ≤ 1)
    (U V y q : X) :
    f (y - q) - ‖U - y‖ - ‖V - q‖ ≤ f (U - V) := by
  have hU := abs_functional_apply_le_norm f hf (U - y)
  have hV := abs_functional_apply_le_norm f hf (V - q)
  have hU' := (abs_le.mp hU).1
  have hV' := (abs_le.mp hV).2
  have heq : f (U - V) = f (y - q) + f (U - y) - f (V - q) := by
    simp only [map_sub]
    ring
  linarith

/-- The exact `W - 5e` detector estimate from the three already proved actual
terminal, before-block, and after-block inequalities. -/
theorem block_detection_of_norm_bounds (f : X →L[ℝ] ℝ) (hf : ‖f‖ ≤ 1)
    (U V y q : X) (W e : ℝ)
    (hterminal : 1 - 2 * e ≤ f (y - q))
    (hbefore : ‖U - y‖ ≤ 1 - W + 2 * e)
    (hafter : ‖V - q‖ ≤ e) :
    W - 5 * e ≤ f (U - V) := by
  have htransfer := detector_transfer_le f hf U V y q
  linarith

/-- Normalization of a single actual root increment preserves its subspace,
puts it in the unit ball, and reconstructs it upon multiplication by its weight.
The weight may be arbitrarily small; only strict positivity is required. -/
theorem normalized_switch_difference (Y : Submodule ℝ X)
    (U V : X) (W : ℝ) (hW : 0 < W)
    (hmem : U - V ∈ Y) (hnorm : ‖U - V‖ ≤ W) :
    W⁻¹ • (U - V) ∈ Y ∧
      ‖W⁻¹ • (U - V)‖ ≤ 1 ∧
      W • (W⁻¹ • (U - V)) = U - V := by
  refine ⟨Y.smul_mem W⁻¹ hmem, ?_, ?_⟩
  · rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hW)]
    calc
      W⁻¹ * ‖U - V‖ ≤ W⁻¹ * W :=
        mul_le_mul_of_nonneg_left hnorm (le_of_lt (inv_pos.mpr hW))
      _ = 1 := inv_mul_cancel₀ (ne_of_gt hW)
  · rw [smul_smul, mul_inv_cancel₀ (ne_of_gt hW), one_smul]

/-- Unit-ball vectors have detector score at most one. -/
theorem functional_apply_le_one (f : X →L[ℝ] ℝ) (hf : ‖f‖ ≤ 1)
    (z : X) (hz : ‖z‖ ≤ 1) : f z ≤ 1 :=
  (le_abs_self _).trans ((abs_functional_apply_le_norm f hf z).trans hz)

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_027

-- Source: OAI.Analysis.Nonexpansive.SwitchingScalar
section _Consolidated_028

/-!
# Scalar estimates for finite leaf switching

The first estimates telescope the actual scaled ancestor recurrence.  The
second estimates bound a finite dyadic tolerance tail, including an empty
tail.  These lemmas involve only real scalars and finite sums; the switching
construction supplies their hypotheses from its actual maps and weights.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

open scoped BigOperators

namespace ReflexiveFixedPoints

/-- Multiplying the one-step displacement estimate by the parent weight
produces the telescoping form, using the actual child-weight equation. -/
theorem scaled_path_step {w w' a a' α δ : ℝ}
    (hw : 0 ≤ w) (hchild : w' = w * α)
    (hstep : a ≤ α * a' + (1 - α) + δ) :
    w * a ≤ w' * a' + w - w' + w * δ := by
  calc
    w * a ≤ w * (α * a' + (1 - α) + δ) :=
      mul_le_mul_of_nonneg_left hstep hw
    _ = w' * a' + w - w' + w * δ := by rw [hchild]; ring

/-- The scaled finite path recurrence telescopes without division by weights.
This identity needs no positive lower bound on any path weight. -/
theorem scaled_path_telescope (W A δ : ℕ → ℝ) (k : ℕ)
    (hstep : ∀ i < k,
      W i * A i ≤ W (i + 1) * A (i + 1) + W i - W (i + 1) + W i * δ i) :
    W 0 * A 0 ≤ W k * A k + W 0 - W k +
      ∑ i ∈ Finset.range k, W i * δ i := by
  revert hstep
  induction k with
  | zero =>
      intro _
      simp only [add_sub_cancel_right, Finset.range_zero, Finset.sum_empty, add_zero, Std.le_refl]
  | succ k ih =>
      intro hstep
      have hprev := ih (fun i hi => hstep i (Nat.lt_trans hi (Nat.lt_succ_self k)))
      have hlast := hstep k (Nat.lt_succ_self k)
      rw [Finset.sum_range_succ]
      linarith

/-- The root displacement bound used before a whole descendant block switches.
Both the terminal displacement and the unweighted ancestor error budget are
at most `e`; path weights lie in the unit interval. -/
theorem before_block_scalar_le (W A δ : ℕ → ℝ) (k : ℕ) (e : ℝ)
    (hroot : W 0 = 1)
    (hW : ∀ i ≤ k, 0 ≤ W i ∧ W i ≤ 1)
    (he : 0 ≤ e) (hterminal : A k ≤ e)
    (hδ : ∀ i < k, 0 ≤ δ i)
    (hbudget : ∑ i ∈ Finset.range k, δ i ≤ e)
    (hstep : ∀ i < k,
      W i * A i ≤ W (i + 1) * A (i + 1) + W i - W (i + 1) + W i * δ i) :
    A 0 ≤ 1 - W k + 2 * e := by
  have hterminal' : W k * A k ≤ e := by
    calc
      W k * A k ≤ W k * e := mul_le_mul_of_nonneg_left hterminal (hW k le_rfl).1
      _ ≤ 1 * e := mul_le_mul_of_nonneg_right (hW k le_rfl).2 he
      _ = e := one_mul e
  have hweighted : (∑ i ∈ Finset.range k, W i * δ i) ≤ e := by
    calc
      (∑ i ∈ Finset.range k, W i * δ i) ≤ ∑ i ∈ Finset.range k, δ i := by
        apply Finset.sum_le_sum
        intro i hi
        have hik : i < k := Finset.mem_range.mp hi
        simpa only [one_mul] using
          mul_le_mul_of_nonneg_right (hW i (Nat.le_of_lt hik)).2 (hδ i hik)
      _ ≤ e := hbudget
  have htel : A 0 ≤ W k * A k + 1 - W k +
      ∑ i ∈ Finset.range k, W i * δ i := by
    simpa only [hroot, one_mul] using scaled_path_telescope W A δ k hstep
  linarith

/-- Exact finite geometric sum for the dyadic tolerance coefficients. -/
theorem dyadic_sum_range (N : ℕ) :
    (∑ d ∈ Finset.range N, (1 / 2 : ℝ) ^ (d + 1)) = 1 - (1 / 2 : ℝ) ^ N := by
  induction N with
  | zero => simp only [Finset.range_zero, one_div, inv_pow, Finset.sum_empty, pow_zero, sub_self]
  | succ N ih =>
      rw [Finset.sum_range_succ, ih]
      simp only [pow_succ]
      ring

/-- Exact finite dyadic tail, including the endpoint term that is discarded
in the later upper bound. -/
theorem dyadic_sum_Ico (k N : ℕ) (hkN : k ≤ N) :
    (∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1)) =
      (1 / 2 : ℝ) ^ k - (1 / 2 : ℝ) ^ N := by
  rw [Finset.sum_Ico_eq_sub _ hkN, dyadic_sum_range, dyadic_sum_range]
  ring

/-- A nonnegative decreasing budget schedule bounds every finite dyadic
tolerance tail.  No infinite series or limiting interchange is used. -/
theorem dyadic_weighted_tail_le (M : ℕ → ℝ)
    (hM_nonneg : ∀ d, 0 ≤ M d) (hM_anti : Antitone M)
    (k N : ℕ) (hkN : k ≤ N) :
    (∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1) * M d) ≤
      (1 / 2 : ℝ) ^ k * M k := by
  calc
    (∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1) * M d) ≤
        ∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1) * M k := by
      apply Finset.sum_le_sum
      intro d hd
      exact mul_le_mul_of_nonneg_left (hM_anti (Finset.mem_Ico.mp hd).1)
        (pow_nonneg (by norm_num) _)
    _ = ((1 / 2 : ℝ) ^ k - (1 / 2 : ℝ) ^ N) * M k := by
      rw [← Finset.sum_mul, dyadic_sum_Ico k N hkN]
    _ ≤ (1 / 2 : ℝ) ^ k * M k := by
      apply mul_le_mul_of_nonneg_right _ (hM_nonneg k)
      exact sub_le_self _ (pow_nonneg (by norm_num) _)

/-- The same finite tail is at most the budget at its initial level. -/
theorem dyadic_weighted_tail_le_initial (M : ℕ → ℝ)
    (hM_nonneg : ∀ d, 0 ≤ M d) (hM_anti : Antitone M)
    (k N : ℕ) (hkN : k ≤ N) :
    (∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1) * M d) ≤ M k := by
  calc
    (∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1) * M d) ≤
        (1 / 2 : ℝ) ^ k * M k :=
      dyadic_weighted_tail_le M hM_nonneg hM_anti k N hkN
    _ ≤ 1 * M k := mul_le_mul_of_nonneg_right
      (pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)) (hM_nonneg k)
    _ = M k := one_mul _

/-- Uniform comparison with any particular node budget at the same level. -/
theorem dyadic_weighted_tail_le_budget (M : ℕ → ℝ)
    (hM_nonneg : ∀ d, 0 ≤ M d) (hM_anti : Antitone M)
    (k N : ℕ) (hkN : k ≤ N) {e : ℝ} (hbudget : M k ≤ e) :
    (∑ d ∈ Finset.Ico k N, (1 / 2 : ℝ) ^ (d + 1) * M d) ≤ e :=
  (dyadic_weighted_tail_le_initial M hM_nonneg hM_anti k N hkN).trans hbudget

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_028

-- Source: OAI.Analysis.Nonexpansive.TailMaps
section _Consolidated_029

/-!
# Resolvent tail families

The outer resolvent in every tail map gives a uniform approximate fixed
point bound. Convex hulls are taken in the ambient vector space of maps.
Precomposition is linear on that vector space; only this linear operation
is distributed over convex combinations.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable [CompleteSpace X] {K : Set X}
variable (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
variable (T : K → K) (hT : LipschitzWith 1 T)

/-- Tail maps retain their actual outer resolvent and generated inner map. -/
def tailFamily (m : ℕ) : Set (K → K) :=
  {h | ∃ (n : ℕ) (hn : 1 ≤ n), m ≤ n ∧
    ∃ g : K → K, Generated hKclosed hKconvex T hT g ∧
      h = resolvent hKclosed hKconvex T hT n hn ∘ g}

theorem tailFamily_nonempty (m : ℕ) (hm : 1 ≤ m) :
    (tailFamily hKclosed hKconvex T hT m).Nonempty := by
  refine ⟨resolvent hKclosed hKconvex T hT m hm ∘ id, m, hm, le_rfl,
    id, Generated.id, rfl⟩

theorem tailFamily_generated {m : ℕ} {h : K → K}
    (hh : h ∈ tailFamily hKclosed hKconvex T hT m) :
    Generated hKclosed hKconvex T hT h := by
  rcases hh with ⟨n, hn, _, g, hg, rfl⟩
  exact Generated.comp (Generated.resolvent n hn) hg

theorem tailFamily_antitone : Antitone (tailFamily hKclosed hKconvex T hT) := by
  intro m n hmn h hh
  rcases hh with ⟨k, hk, hnk, g, hg, rfl⟩
  exact ⟨k, hk, hmn.trans hnk, g, hg, rfl⟩

theorem tailFamily_nonexpansive {m : ℕ} {h : K → K}
    (hh : h ∈ tailFamily hKclosed hKconvex T hT m) :
    LipschitzWith 1 h :=
  generated_nonexpansive
    (tailFamily_generated hKclosed hKconvex T hT hh)

theorem tailFamily_defect_le
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    {m : ℕ} (hm : 1 ≤ m) {h : K → K}
    (hh : h ∈ tailFamily hKclosed hKconvex T hT m) (a : K) :
    ‖(T (h a) : X) - (h a : X)‖ ≤ 1 / (m : ℝ) := by
  rcases hh with ⟨n, hn, hmn, g, hg, rfl⟩
  have hm0 : (0 : ℝ) < m := by
    exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hm)
  have hmn' : (m : ℝ) ≤ n := by exact_mod_cast hmn
  exact (resolvent_defect_le hKclosed hKconvex T hT hdiam n hn (g a)).trans
    (one_div_le_one_div_of_le hm0 hmn')

/-- Appending any generated map on the input side retains the same tail. -/
theorem tailFamily_precomp {m : ℕ} {h g : K → K}
    (hh : h ∈ tailFamily hKclosed hKconvex T hT m)
    (hg : Generated hKclosed hKconvex T hT g) :
    h ∘ g ∈ tailFamily hKclosed hKconvex T hT m := by
  rcases hh with ⟨n, hn, hmn, f, hf, rfl⟩
  exact ⟨n, hn, hmn, f ∘ g, Generated.comp hf hg, rfl⟩

/-- Tail maps represented in the actual vector space of ambient-valued maps. -/
def ambientTailFamily (m : ℕ) : Set (K → X) :=
  ambientMap '' tailFamily hKclosed hKconvex T hT m

/-- The algebraic convex hull, before pointwise weak closure is taken. -/
def ambientTailConvexHull (m : ℕ) : Set (K → X) :=
  convexHull ℝ (ambientTailFamily hKclosed hKconvex T hT m)

theorem ambientTailFamily_nonempty (m : ℕ) (hm : 1 ≤ m) :
    (ambientTailFamily hKclosed hKconvex T hT m).Nonempty :=
  (tailFamily_nonempty hKclosed hKconvex T hT m hm).image ambientMap

theorem ambientTailFamily_antitone :
    Antitone (ambientTailFamily hKclosed hKconvex T hT) := by
  intro m n hmn
  exact image_mono (tailFamily_antitone hKclosed hKconvex T hT hmn)

theorem ambientTailConvexHull_nonempty (m : ℕ) (hm : 1 ≤ m) :
    (ambientTailConvexHull hKclosed hKconvex T hT m).Nonempty :=
  (ambientTailFamily_nonempty hKclosed hKconvex T hT m hm).convexHull

theorem ambientTailConvexHull_antitone :
    Antitone (ambientTailConvexHull hKclosed hKconvex T hT) := by
  intro m n hmn
  exact convexHull_mono (ambientTailFamily_antitone hKclosed hKconvex T hT hmn)

theorem convex_ambientTailConvexHull (m : ℕ) :
    Convex ℝ (ambientTailConvexHull hKclosed hKconvex T hT m) :=
  convex_convexHull ℝ _

theorem ambientTailFamily_subset_generated (m : ℕ) :
    ambientTailFamily hKclosed hKconvex T hT m ⊆
      ambientGenerated hKclosed hKconvex T hT := by
  rintro f ⟨g, hg, rfl⟩
  exact ⟨g, tailFamily_generated hKclosed hKconvex T hT hg, rfl⟩

theorem ambientTailConvexHull_subset_generated (m : ℕ) :
    ambientTailConvexHull hKclosed hKconvex T hT m ⊆
      ambientGenerated hKclosed hKconvex T hT :=
  convexHull_subset_ambientGenerated
    (ambientTailFamily_subset_generated hKclosed hKconvex T hT m)

/-- Every element of the ambient convex hull is a genuine generated selfmap. -/
theorem ambientTailConvexHull_representative {m : ℕ} {f : K → X}
    (hf : f ∈ ambientTailConvexHull hKclosed hKconvex T hT m) :
    ∃ g : K → K, Generated hKclosed hKconvex T hT g ∧ ambientMap g = f :=
  ambientTailConvexHull_subset_generated hKclosed hKconvex T hT m hf

theorem ambientTailConvexHull_mapsTo {m : ℕ} {f : K → X}
    (hf : f ∈ ambientTailConvexHull hKclosed hKconvex T hT m) (a : K) :
    f a ∈ K := by
  rcases ambientTailConvexHull_representative hKclosed hKconvex T hT hf with
    ⟨g, _, rfl⟩
  exact (g a).property

theorem ambientTailConvexHull_nonexpansive {m : ℕ} {f : K → X}
    (hf : f ∈ ambientTailConvexHull hKclosed hKconvex T hT m) :
    LipschitzWith 1 f := by
  rcases ambientTailConvexHull_representative hKclosed hKconvex T hT hf with
    ⟨g, hg, rfl⟩
  apply LipschitzWith.of_dist_le_mul
  intro a b
  exact (generated_nonexpansive hg).dist_le_mul a b

/-- Precomposition by a fixed selfmap is a linear map on ambient-valued maps. -/
def precompLinear (g : K → K) : (K → X) →ₗ[ℝ] (K → X) where
  toFun f := f ∘ g
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem ambientTailConvexHull_precomp {m : ℕ} {f : K → X}
    (hf : f ∈ ambientTailConvexHull hKclosed hKconvex T hT m)
    {g : K → K} (hg : Generated hKclosed hKconvex T hT g) :
    f ∘ g ∈ ambientTailConvexHull hKclosed hKconvex T hT m := by
  have hImage : precompLinear g '' ambientTailFamily hKclosed hKconvex T hT m ⊆
      ambientTailFamily hKclosed hKconvex T hT m := by
    rintro k ⟨f', ⟨h, hh, rfl⟩, rfl⟩
    exact ⟨h ∘ g, tailFamily_precomp hKclosed hKconvex T hT hh hg, rfl⟩
  have hMem : precompLinear g f ∈ precompLinear g ''
      convexHull ℝ (ambientTailFamily hKclosed hKconvex T hT m) := ⟨f, hf, rfl⟩
  rw [(precompLinear g).image_convexHull] at hMem
  exact convexHull_mono hImage hMem

/-- Composition closure follows from linear precomposition, without a
continuity or affinity assumption on the nonlinear maps. -/
theorem ambientTailConvexHull_comp {m : ℕ} {f g : K → K}
    (hf : ambientMap f ∈ ambientTailConvexHull hKclosed hKconvex T hT m)
    (hg : ambientMap g ∈ ambientTailConvexHull hKclosed hKconvex T hT m) :
    ambientMap (f ∘ g) ∈ ambientTailConvexHull hKclosed hKconvex T hT m := by
  exact ambientTailConvexHull_precomp hKclosed hKconvex T hT hf
    (generated_of_ambient_mem
      (ambientTailConvexHull_subset_generated hKclosed hKconvex T hT m hg))

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_029

-- Source: OAI.Analysis.Nonexpansive.TerminalSequence
section _Consolidated_030

/-!
# One common terminal sequence for all fixed generated maps

The terminal sequence uses zero-based indices. All quantitative estimates
retain the denominator `j+1`.
The sequence is constructed once. Every fixed finite family of generated
maps has total displacement tending to zero along this same sequence.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints

universe u v

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {K : Set X}

def terminalSequence (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (x : K) (j : ℕ) : K :=
  resolvent hKclosed hKconvex T hT (j + 1) (Nat.succ_le_succ (Nat.zero_le j)) x

theorem terminalSequence_defect_le (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1) (x : K) (j : ℕ) :
    ‖(T (terminalSequence hKclosed hKconvex T hT x j) : X) -
      (terminalSequence hKclosed hKconvex T hT x j : X)‖ ≤ 1 / ((j : ℝ) + 1) := by
  simpa only [terminalSequence, Nat.cast_add, Nat.cast_one] using
    resolvent_defect_le hKclosed hKconvex T hT hdiam (j + 1)
      (Nat.succ_le_succ (Nat.zero_le j)) x

theorem terminalSequence_defect_tendsto (hKclosed : IsClosed K)
    (hKconvex : Convex ℝ K) (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1) (x : K) :
    Tendsto (fun j : ℕ =>
      ‖(T (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖) atTop (𝓝 0) :=
  squeeze_zero (fun _ => norm_nonneg _)
    (terminalSequence_defect_le hKclosed hKconvex T hT hdiam x)
    tendsto_one_div_add_atTop_nhds_zero_nat

theorem terminalSequence_displacement_le (hKclosed : IsClosed K)
    (hKconvex : Convex ℝ K) (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (G : K → K) (c : ℝ) (hc : 0 ≤ c)
    (hG : ∀ a : K, ‖(G a : X) - (a : X)‖ ≤ c * ‖(T a : X) - (a : X)‖)
    (x : K) (j : ℕ) :
    ‖(G (terminalSequence hKclosed hKconvex T hT x j) : X) -
      (terminalSequence hKclosed hKconvex T hT x j : X)‖ ≤ c / ((j : ℝ) + 1) := by
  calc
    _ ≤ c * ‖(T (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖ := hG _
    _ ≤ c * (1 / ((j : ℝ) + 1)) := mul_le_mul_of_nonneg_left
      (terminalSequence_defect_le hKclosed hKconvex T hT hdiam x j) hc
    _ = _ := by ring

theorem terminalSequence_generated_displacement
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    {G : K → K} (hG : Generated hKclosed hKconvex T hT G) (x : K) :
    ∃ c : ℝ, 0 ≤ c ∧ ∀ j : ℕ,
      ‖(G (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖ ≤ c / ((j : ℝ) + 1) := by
  obtain ⟨c, hc, hbound⟩ := generated_displacement hG
  exact ⟨c, hc, terminalSequence_displacement_le hKclosed hKconvex T hT hdiam
    G c hc hbound x⟩

theorem terminalSequence_generated_displacement_tendsto
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    {G : K → K} (hG : Generated hKclosed hKconvex T hT G) (x : K) :
    Tendsto (fun j : ℕ =>
      ‖(G (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖) atTop (𝓝 0) := by
  obtain ⟨c, hc, hbound⟩ := generated_displacement hG
  have hlim : Tendsto (fun j : ℕ =>
      c * ‖(T (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖) atTop (𝓝 0) := by
    simpa only [mul_zero] using tendsto_const_nhds.mul
      (terminalSequence_defect_tendsto hKclosed hKconvex T hT hdiam x)
  exact squeeze_zero (fun _ => norm_nonneg _) (fun j => hbound _) hlim

theorem terminalSequence_finite_displacement_tendsto
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    {ι : Type v} [Fintype ι] (G : ι → K → K)
    (hG : ∀ i, Generated hKclosed hKconvex T hT (G i)) (x : K) :
    Tendsto (fun j : ℕ => ∑ i,
      ‖(G i (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖) atTop (𝓝 0) := by
  have hlim := tendsto_finsetSum Finset.univ fun i _ =>
    terminalSequence_generated_displacement_tendsto hKclosed hKconvex T hT hdiam (hG i) x
  simpa only [Finset.sum_const_zero] using hlim

theorem terminalSequence_eventually_finite_displacement_lt
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    {ι : Type v} [Fintype ι] (G : ι → K → K)
    (hG : ∀ i, Generated hKclosed hKconvex T hT (G i))
    (x : K) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ j : ℕ in atTop, (∑ i,
      ‖(G i (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖) < ε :=
  Filter.Tendsto.eventually_lt_const hε
    (terminalSequence_finite_displacement_tendsto hKclosed hKconvex T hT hdiam G hG x)

theorem terminalSequence_exists_common_index
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    {ι : Type v} [Fintype ι] (G : ι → K → K)
    (hG : ∀ i, Generated hKclosed hKconvex T hT (G i))
    (x : K) {ε : ℝ} (hε : 0 < ε) (N : ℕ) :
    ∃ j : ℕ, N ≤ j ∧ (∑ i,
      ‖(G i (terminalSequence hKclosed hKconvex T hT x j) : X) -
        (terminalSequence hKclosed hKconvex T hT x j : X)‖) < ε :=
  ((eventually_ge_atTop N).and
    (terminalSequence_eventually_finite_displacement_lt hKclosed hKconvex T hT
      hdiam G hG x hε)).exists

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_030

-- Source: OAI.Analysis.Nonexpansive.TreeBudget
section _Consolidated_031

/-!
# Budgets attached to retained candidate ordinals

The label of a retained node is its zero-based ordinal in the global candidate
sequence.  Thus the one-based label `ℓ = label + 1` gives the budget
`2 ^ (-ℓ - 8) = (1 / 2) ^ (label + 9)`.  Injectivity, rather than a new
enumeration of retained nodes, compares their total with the candidate series.
The actual tree construction supplies this label and its injectivity proof.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

/-- The dyadic budget of the candidate with zero-based ordinal `n`. -/
def candidateBudget (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ (n + 9)

theorem candidateBudget_pos (n : ℕ) : 0 < candidateBudget n := by
  exact pow_pos (by norm_num : (0 : ℝ) < 1 / 2) _

theorem candidateBudget_nonneg (n : ℕ) : 0 ≤ candidateBudget n :=
  (candidateBudget_pos n).le

theorem candidateBudget_le_one (n : ℕ) : candidateBudget n ≤ 1 := by
  exact pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)

/-- The complete candidate series has sum exactly `1 / 256`. -/
theorem hasSum_candidateBudget : HasSum candidateBudget (1 / 256 : ℝ) := by
  have h := HasSum.mul_right ((1 / 2 : ℝ) ^ 9) hasSum_geometric_two
  change HasSum (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 9)) (1 / 256 : ℝ)
  simpa only [candidateBudget, pow_add] using
    (show HasSum (fun n : ℕ => (1 / 2 : ℝ) ^ n * (1 / 2 : ℝ) ^ 9)
      (1 / 256 : ℝ) from by convert! h using 1; norm_num)

theorem summable_candidateBudget : Summable candidateBudget :=
  hasSum_candidateBudget.summable

theorem tsum_candidateBudget : (∑' n, candidateBudget n) = (1 / 256 : ℝ) :=
  hasSum_candidateBudget.tsum_eq

namespace OrderedTree

/-- Every nonroot node, retaining its actual positive level. -/
abbrev NonrootNode (T : OrderedTree) := Σ k : ℕ, T.Node (k + 1)

variable {T : OrderedTree}

/-- The retained budget uses the original global candidate label. -/
def retainedBudget (label : T.NonrootNode → ℕ) (v : T.NonrootNode) : ℝ :=
  candidateBudget (label v)

theorem retainedBudget_pos (label : T.NonrootNode → ℕ) (v : T.NonrootNode) :
    0 < retainedBudget label v :=
  candidateBudget_pos (label v)

theorem retainedBudget_nonneg (label : T.NonrootNode → ℕ) (v : T.NonrootNode) :
    0 ≤ retainedBudget label v :=
  (retainedBudget_pos label v).le

theorem retainedBudget_le_one (label : T.NonrootNode → ℕ) (v : T.NonrootNode) :
    retainedBudget label v ≤ 1 :=
  candidateBudget_le_one (label v)

/-- Retaining a subset of globally distinct candidate labels preserves
summability.  No bound on the number of nodes at later levels is needed. -/
theorem summable_retainedBudget (label : T.NonrootNode → ℕ)
    (hlabel : Function.Injective label) : Summable (retainedBudget label) := by
  exact summable_candidateBudget.comp_injective hlabel

/-- The total retained budget is at most the complete candidate budget. -/
theorem tsum_retainedBudget_le (label : T.NonrootNode → ℕ)
    (hlabel : Function.Injective label) :
    (∑' v, retainedBudget label v) ≤ (1 / 256 : ℝ) := by
  calc
    (∑' v, retainedBudget label v) ≤ ∑' n, candidateBudget n := by
      exact tsum_comp_le_tsum_of_inj summable_candidateBudget candidateBudget_nonneg hlabel
    _ = (1 / 256 : ℝ) := tsum_candidateBudget

theorem tsum_retainedBudget_le_one_div_128 (label : T.NonrootNode → ℕ)
    (hlabel : Function.Injective label) :
    (∑' v, retainedBudget label v) ≤ (1 / 128 : ℝ) := by
  exact (tsum_retainedBudget_le label hlabel).trans (by norm_num)

/-- Every finite retained selection satisfies the same global budget bound. -/
theorem sum_retainedBudget_le (label : T.NonrootNode → ℕ)
    (hlabel : Function.Injective label) (s : Finset T.NonrootNode) :
    (∑ v ∈ s, retainedBudget label v) ≤ (1 / 256 : ℝ) := by
  calc
    (∑ v ∈ s, retainedBudget label v) ≤ ∑' v, retainedBudget label v :=
      (summable_retainedBudget label hlabel).sum_le_tsum s
        (fun v _ => retainedBudget_nonneg label v)
    _ ≤ (1 / 256 : ℝ) := tsum_retainedBudget_le label hlabel

/-- A finite truncation, or any finite injectively indexed collection of
actual nonroot nodes, satisfies the complete retained budget bound. -/
theorem sum_retainedBudget_comp_le {ι : Type*} [Fintype ι]
    (label : T.NonrootNode → ℕ) (hlabel : Function.Injective label)
    (node : ι → T.NonrootNode) (hnode : Function.Injective node) :
    (∑ i, retainedBudget label (node i)) ≤ (1 / 256 : ℝ) := by
  calc
    (∑ i, retainedBudget label (node i)) = ∑' i, retainedBudget label (node i) :=
      (tsum_fintype _).symm
    _ ≤ ∑' v, retainedBudget label v :=
      tsum_comp_le_tsum_of_inj (summable_retainedBudget label hlabel)
        (retainedBudget_nonneg label) hnode
    _ ≤ (1 / 256 : ℝ) := tsum_retainedBudget_le label hlabel

end OrderedTree
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_031

-- Source: OAI.Analysis.Nonexpansive.TreeTolerance
section _Consolidated_032

/-!
# Tolerances from the actual budgets on the tree

At every positive depth, take the minimum of all budgets at that level and
all earlier positive levels, capped by one.  The cap makes the construction
work for arbitrary positive budgets.  When those budgets are at most one,
the cumulative minimum at every positive depth is attained by an actual
node, so the cap does not change the prescribed finite minimum.

The tolerance is the cumulative minimum multiplied by the dyadic coefficient
`2^(-(k+1))`.  Its value at depth zero is exactly one half.  Every finite tail
is bounded by every actual budget at its initial or an earlier depth.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

open scoped BigOperators

namespace ReflexiveFixedPoints
namespace OrderedTree

noncomputable section

variable (T : OrderedTree) (e : (Σ k, T.Node (k + 1)) → ℝ)

/-- Every positive level has at least one actual node. -/
theorem budgetLevel_nonempty (k : ℕ) :
    (Finset.univ : Finset (T.Node (k + 1))).Nonempty :=
  ⟨⟨0, T.size_pos (k + 1)⟩, Finset.mem_univ _⟩

/-- The minimum of all actual budgets at positive depth `k+1`. -/
def levelMinimum (k : ℕ) : ℝ :=
  Finset.univ.inf' (T.budgetLevel_nonempty k) (fun v => e ⟨k, v⟩)

theorem levelMinimum_le (k : ℕ) (v : T.Node (k + 1)) :
    T.levelMinimum e k ≤ e ⟨k, v⟩ := by
  exact Finset.inf'_le (fun v => e ⟨k, v⟩) (Finset.mem_univ v)

theorem le_levelMinimum_iff (k : ℕ) (a : ℝ) :
    a ≤ T.levelMinimum e k ↔ ∀ v : T.Node (k + 1), a ≤ e ⟨k, v⟩ := by
  simp only [levelMinimum, Finset.le_inf'_iff, Finset.mem_univ, forall_true_left]

theorem levelMinimum_pos (he : ∀ v, 0 < e v) (k : ℕ) :
    0 < T.levelMinimum e k := by
  apply (Finset.lt_inf'_iff (T.budgetLevel_nonempty k)).2
  intro v _
  exact he ⟨k, v⟩

theorem levelMinimum_attained (k : ℕ) :
    ∃ v : T.Node (k + 1), T.levelMinimum e k = e ⟨k, v⟩ := by
  obtain ⟨v, _, hv⟩ :=
    Finset.exists_mem_eq_inf' (T.budgetLevel_nonempty k) (fun v => e ⟨k, v⟩)
  exact ⟨v, hv⟩

/-- The actual cumulative minimum, with the initial cap equal to one. -/
def cumulativeMinimum : ℕ → ℝ
  | 0 => 1
  | k + 1 => min (cumulativeMinimum k) (T.levelMinimum e k)

@[simp] theorem cumulativeMinimum_zero : T.cumulativeMinimum e 0 = 1 := rfl

@[simp] theorem cumulativeMinimum_succ (k : ℕ) :
    T.cumulativeMinimum e (k + 1) =
      min (T.cumulativeMinimum e k) (T.levelMinimum e k) := rfl

theorem cumulativeMinimum_pos (he : ∀ v, 0 < e v) (k : ℕ) :
    0 < T.cumulativeMinimum e k := by
  induction k with
  | zero => norm_num [cumulativeMinimum]
  | succ k ih =>
      exact lt_min ih (T.levelMinimum_pos e he k)

theorem cumulativeMinimum_antitone : Antitone (T.cumulativeMinimum e) := by
  apply antitone_nat_of_succ_le
  intro k
  exact min_le_left _ _

theorem cumulativeMinimum_le_one (k : ℕ) : T.cumulativeMinimum e k ≤ 1 :=
  T.cumulativeMinimum_antitone e (Nat.zero_le k)

theorem cumulativeMinimum_le_budget {i k : ℕ} (hik : i + 1 ≤ k)
    (v : T.Node (i + 1)) : T.cumulativeMinimum e k ≤ e ⟨i, v⟩ := by
  calc
    T.cumulativeMinimum e k ≤ T.cumulativeMinimum e (i + 1) :=
      T.cumulativeMinimum_antitone e hik
    _ ≤ T.levelMinimum e i := min_le_right _ _
    _ ≤ e ⟨i, v⟩ := T.levelMinimum_le e i v

/-- Exact lower-bound characterization of the finite minimum: it includes
every budget through depth `k`, without choosing a branch of the tree. -/
theorem le_cumulativeMinimum_iff (k : ℕ) (a : ℝ) :
    a ≤ T.cumulativeMinimum e k ↔
      a ≤ 1 ∧ ∀ i < k, ∀ v : T.Node (i + 1), a ≤ e ⟨i, v⟩ := by
  induction k with
  | zero => simp only [cumulativeMinimum, not_lt_zero, IsEmpty.forall_iff, implies_true, and_true]
  | succ k ih =>
      rw [cumulativeMinimum_succ, le_min_iff, ih, le_levelMinimum_iff]
      constructor
      · rintro ⟨⟨ha, hprev⟩, hlast⟩
        refine ⟨ha, ?_⟩
        intro i hi v
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hik | rfl
        · exact hprev i hik v
        · exact hlast v
      · rintro ⟨ha, hlevels⟩
        refine ⟨⟨ha, ?_⟩, ?_⟩
        · intro i hi v
          exact hlevels i (Nat.lt_trans hi (Nat.lt_succ_self k)) v
        · exact hlevels k (Nat.lt_succ_self k)

/-- When actual budgets are at most one, the positive-depth minimum is
attained by an actual node.  Together with `cumulativeMinimum_le_budget`,
this identifies it with the uncapped minimum of the finite collection. -/
theorem cumulativeMinimum_attained (he : ∀ v, e v ≤ 1) (k : ℕ) :
    ∃ i < k + 1, ∃ v : T.Node (i + 1),
      T.cumulativeMinimum e (k + 1) = e ⟨i, v⟩ := by
  induction k with
  | zero =>
      obtain ⟨v, hv⟩ := T.levelMinimum_attained e 0
      refine ⟨0, Nat.lt_succ_self 0, v, ?_⟩
      rw [cumulativeMinimum_succ, cumulativeMinimum_zero, hv, min_eq_right (he ⟨0, v⟩)]
  | succ k ih =>
      rcases le_total (T.cumulativeMinimum e (k + 1)) (T.levelMinimum e (k + 1))
        with h | h
      · obtain ⟨i, hi, v, hv⟩ := ih
        refine ⟨i, Nat.lt_trans hi (Nat.lt_succ_self (k + 1)), v, ?_⟩
        rw [cumulativeMinimum_succ, min_eq_left h, hv]
      · obtain ⟨v, hv⟩ := T.levelMinimum_attained e (k + 1)
        refine ⟨k + 1, Nat.lt_succ_self (k + 1), v, ?_⟩
        rw [cumulativeMinimum_succ, min_eq_right h, hv]

/-- The dyadic tolerance obtained from the actual cumulative budgets. -/
def tolerance (k : ℕ) : ℝ := (1 / 2 : ℝ) ^ (k + 1) * T.cumulativeMinimum e k

@[simp] theorem tolerance_zero : T.tolerance e 0 = 1 / 2 := by
  simp only [tolerance, one_div, zero_add, pow_one, cumulativeMinimum_zero, mul_one]

theorem tolerance_pos (he : ∀ v, 0 < e v) (k : ℕ) : 0 < T.tolerance e k :=
  mul_pos (pow_pos (by norm_num) _) (T.cumulativeMinimum_pos e he k)

theorem tolerance_le_dyadic (k : ℕ) :
    T.tolerance e k ≤ (1 / 2 : ℝ) ^ (k + 1) := by
  simpa only [tolerance, mul_one] using
    mul_le_mul_of_nonneg_left (T.cumulativeMinimum_le_one e k)
      (pow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2) (k + 1))

theorem tolerance_le_one (k : ℕ) : T.tolerance e k ≤ 1 :=
  (T.tolerance_le_dyadic e k).trans
    (pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num))

/-- The stronger dyadic finite-tail estimate.  The empty tail is included. -/
theorem tolerance_tail_le_dyadic (he : ∀ v, 0 < e v)
    (k N : ℕ) (hkN : k ≤ N) :
    (∑ d ∈ Finset.Ico k N, T.tolerance e d) ≤
      (1 / 2 : ℝ) ^ k * T.cumulativeMinimum e k := by
  exact dyadic_weighted_tail_le (T.cumulativeMinimum e)
    (fun d => (T.cumulativeMinimum_pos e he d).le)
    (T.cumulativeMinimum_antitone e) k N hkN

/-- A tail starting at depth `k` is bounded by the dyadic coefficient times
the budget of any actual node at positive depth at most `k`. -/
theorem tolerance_tail_le_dyadic_budget (he : ∀ v, 0 < e v)
    {i k N : ℕ} (hik : i + 1 ≤ k) (hkN : k ≤ N) (v : T.Node (i + 1)) :
    (∑ d ∈ Finset.Ico k N, T.tolerance e d) ≤ (1 / 2 : ℝ) ^ k * e ⟨i, v⟩ := by
  exact (T.tolerance_tail_le_dyadic e he k N hkN).trans
    (mul_le_mul_of_nonneg_left (T.cumulativeMinimum_le_budget e hik v)
      (pow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2) k))

/-- The unweighted node-budget bound used by the switching construction. -/
theorem tolerance_tail_le_budget (he : ∀ v, 0 < e v)
    {i k N : ℕ} (hik : i + 1 ≤ k) (hkN : k ≤ N) (v : T.Node (i + 1)) :
    (∑ d ∈ Finset.Ico k N, T.tolerance e d) ≤ e ⟨i, v⟩ := by
  exact dyadic_weighted_tail_le_budget (T.cumulativeMinimum e)
    (fun d => (T.cumulativeMinimum_pos e he d).le)
    (T.cumulativeMinimum_antitone e) k N hkN
    (T.cumulativeMinimum_le_budget e hik v)

end
end OrderedTree
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_032

-- Source: OAI.Analysis.Nonexpansive.CandidateTolerance
section _Consolidated_033

/-!
# Conservative candidate scales imply the exact retained-budget tolerance

The construction may request a smaller return tolerance, using its complete
candidate counter. Every retained earlier ordinal is at most that counter,
so its geometric budget bounds this requested scale from below. The exposed
tolerance remains the exact dyadic multiple of the retained-budget minimum.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



namespace ReflexiveFixedPoints

theorem candidateBudget_antitone : Antitone candidateBudget := by
  intro m n hmn
  exact pow_le_pow_of_le_one
    (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (1 / 2 : ℝ) ≤ 1)
    (Nat.add_le_add_right hmn 9)

namespace OrderedTree

variable (T : OrderedTree) (label : T.NonrootNode → ℕ)

/-- A counter beyond all preceding labels supplies a lower bound for their
actual finite minimum. The zero-depth case is included. -/
theorem candidateBudget_le_cumulativeMinimum (k counter : ℕ)
    (hcounter : ∀ i < k, ∀ v : T.Node (i + 1), label ⟨i, v⟩ ≤ counter) :
    candidateBudget counter ≤ T.cumulativeMinimum (retainedBudget label) k := by
  apply (T.le_cumulativeMinimum_iff (retainedBudget label) k
    (candidateBudget counter)).2
  refine ⟨candidateBudget_le_one counter, ?_⟩
  intro i hi v
  exact candidateBudget_antitone (hcounter i hi v)

/-- The actual requested selection scale is no larger than the exact
retained-budget tolerance specified by the retained budgets. -/
theorem candidateScale_le_tolerance (k counter : ℕ)
    (hcounter : ∀ i < k, ∀ v : T.Node (i + 1), label ⟨i, v⟩ ≤ counter) :
    (1 / 2 : ℝ) ^ (k + 1) * candidateBudget counter ≤
      T.tolerance (retainedBudget label) k := by
  exact mul_le_mul_of_nonneg_left
    (T.candidateBudget_le_cumulativeMinimum label k counter hcounter)
    (pow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2) (k + 1))

/-- Strictly earlier candidate ordinals are a sufficient chronological bound. -/
theorem candidateScale_le_tolerance_of_lt (k counter : ℕ)
    (hcounter : ∀ i < k, ∀ v : T.Node (i + 1), label ⟨i, v⟩ < counter) :
    (1 / 2 : ℝ) ^ (k + 1) * candidateBudget counter ≤
      T.tolerance (retainedBudget label) k :=
  T.candidateScale_le_tolerance label k counter
    (fun i hi v => (hcounter i hi v).le)

end OrderedTree
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_033

-- Source: OAI.Analysis.Nonexpansive.WeakBranchIntersection
section _Consolidated_034

/-!
# One vector satisfying every branch halfspace

The finite-prefix witnesses lie in the same actual weakly compact set.
Continuous linear evaluations define weakly closed halfspaces. Compactness
then keeps one vector in all the constraints. In the final application the
set is the whole unit ball of the closed difference span, viewed in X.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

namespace ReflexiveFixedPoints

/-- Finite-prefix feasibility in an actual weakly compact set gives one point
in every halfspace. Only scalar linear evaluations use weak continuity. -/
theorem exists_weaklyCompact_all_halfspaces
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (B : Set X) (hB : WeaklyCompact B)
    (f : ℕ → X →L[ℝ] ℝ) (c : ℝ)
    (hPrefix : ∀ n : ℕ, ∃ x ∈ B, ∀ i < n, c ≤ f i x) :
    ∃ x ∈ B, ∀ i, c ≤ f i x := by
  classical
  let H : ℕ → Set (WeakSpace ℝ X) :=
    fun i => {w | c ≤ f i ((toWeakSpace ℝ X).symm w)}
  have hclosed (i : ℕ) : IsClosed (H i) :=
    isClosed_le continuous_const
      (LinearMap.IsWeak.continuous_eval (WeakBilin.pairing (topDualPairing ℝ X).flip) (f i))
  have hfinite (s : Finset ℕ) :
      (((toWeakSpace ℝ X) '' B) ∩ ⋂ i ∈ s, H i).Nonempty := by
    obtain ⟨x, hx, hfx⟩ := hPrefix (s.sup id + 1)
    refine ⟨toWeakSpace ℝ X x, ⟨x, hx, rfl⟩, ?_⟩
    simp only [Set.mem_iInter]
    intro i hi
    change c ≤ f i ((toWeakSpace ℝ X).symm (toWeakSpace ℝ X x))
    simpa only [LinearEquiv.symm_apply_apply] using
      hfx i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))
  have hcompact : IsCompact ((toWeakSpace ℝ X) '' B) := hB
  obtain ⟨w, hwB, hwH⟩ := hcompact.inter_iInter_nonempty H hclosed hfinite
  obtain ⟨x, hx, rfl⟩ := hwB
  refine ⟨x, hx, ?_⟩
  intro i
  have hi := Set.mem_iInter.mp hwH i
  simpa only [H, Set.mem_ofPred_eq, LinearEquiv.symm_apply_apply] using hi

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_034

-- Source: OAI.Analysis.Nonexpansive.BranchContradiction
section _Consolidated_035

/-!
# The branch contradiction from the actual finite witnesses

The actual ordered tree supplies detector labels and summable budgets. The
finite switching witnesses give a feasible branch. Weak compactness of the
whole difference ball keeps one common vector, whereas the same detectors
vanish on its closed difference span by density and their uniform norm bound.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



open Filter Topology

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Two detector values in the same interval of length e differ by at most e. -/
theorem abs_apply_sub_le_of_detector (f : X →L[ℝ] ℝ) (hf : ‖f‖ ≤ 1)
    (y a b : X) (e : ℝ)
    (hya : ‖y - a‖ ≤ 1) (hyb : ‖y - b‖ ≤ 1)
    (ha : 1 - e ≤ f (y - a)) (hb : 1 - e ≤ f (y - b)) :
    |f (a - b)| ≤ e := by
  have hupper (z : X) (hz : ‖y - z‖ ≤ 1) : f (y - z) ≤ 1 := by
    calc
      f (y - z) ≤ |f (y - z)| := le_abs_self _
      _ = ‖f (y - z)‖ := (Real.norm_eq_abs _).symm
      _ ≤ ‖f‖ * ‖y - z‖ := f.le_opNorm _
      _ ≤ 1 * 1 := mul_le_mul hf hz (norm_nonneg _) zero_le_one
      _ = 1 := one_mul _
  have hua := hupper a hya
  have hub := hupper b hyb
  simp only [map_sub] at ha hb hua hub ⊢
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The precise outputs of the tree and finite switching construction cannot
coexist in the normalized minimal data. Every listed input is supplied by an
earlier concrete producer; no branch or pointwise-vanishing premise is used. -/
theorem tree_finite_witnesses_contradiction
    (D : NormalizedMinimalData (X := X)) (T : OrderedTree)
    (f : (k : ℕ) → T.Node k → (X →L[ℝ] ℝ))
    (y : (k : ℕ) → T.Node k → D.K)
    (e : (k : ℕ) → T.Node k → ℝ)
    (hnorm : ∀ k, 0 < k → ∀ v : T.Node k, ‖f k v‖ ≤ 1)
    (hdetector : ∀ k, 0 < k → ∀ v : T.Node k, ∀ i, i < k →
      1 - e k v ≤ f k v ((y k v : X) - (D.z i : X)))
    (hbudget : Summable (fun v : Σ k, T.Node (k + 1) => e (v.1 + 1) v.2))
    (hfinite : ∀ n, 0 < n → ∃ v : T.Node n,
      ∃ d ∈ differenceBall D.K,
        T.DetectsPrefix (fun k v x => f k v x) v d) :
    False := by
  have hB : (differenceBall D.K).Nonempty := by
    refine ⟨0, ?_⟩
    change 0 ∈ differenceSpan D.K ∧ ‖(0 : X)‖ ≤ 1
    exact ⟨(differenceSpan D.K).zero_mem, by simp only [norm_zero, zero_le_one]⟩
  obtain ⟨b, _hbranch, hprefix⟩ :=
    T.exists_branch_of_finite_witnesses (differenceBall D.K)
      (fun k v x => f k v x) hB hfinite
  let φ : ℕ → X →L[ℝ] ℝ := fun n => f (n + 1) (b (n + 1))
  have hφ (n : ℕ) : ‖φ n‖ ≤ 1 := hnorm (n + 1) (Nat.succ_pos n) _
  have hprefixφ : ∀ n : ℕ, ∃ d ∈ differenceBall D.K,
      ∀ i < n, (1 / 2 : ℝ) ≤ φ i d := by
    intro n
    obtain ⟨d, hdB, hd⟩ := hprefix n
    refine ⟨d, hdB, ?_⟩
    intro i hi
    exact hd (i + 1) (Nat.succ_pos i) (Nat.succ_le_of_lt hi)
  obtain ⟨d, hdB, hlarge⟩ := exists_weaklyCompact_all_halfspaces
    (differenceBall D.K) D.weak_ball_compact φ (1 / 2) hprefixφ
  let branchIndex : ℕ → Σ k, T.Node (k + 1) := fun n => ⟨n, b (n + 1)⟩
  have hbranchIndex : Function.Injective branchIndex := by
    intro i j hij
    exact congrArg (fun v : Σ k, T.Node (k + 1) => v.1) hij
  have hezero : Tendsto (fun n => e (n + 1) (b (n + 1))) atTop (𝓝 0) :=
    summable_budget_tendsto
      (fun v : Σ k, T.Node (k + 1) => e (v.1 + 1) v.2)
      hbudget branchIndex hbranchIndex
  have hpair (i j : ℕ) :
      Tendsto (fun n => φ n ((D.z i : X) - (D.z j : X))) atTop (𝓝 0) := by
    apply squeeze_zero_norm' (a := fun n => e (n + 1) (b (n + 1))) _ hezero
    refine Filter.eventually_atTop.mpr ⟨max i j, ?_⟩
    intro n hn
    have hi : i < n + 1 := Nat.lt_succ_of_le ((le_max_left i j).trans hn)
    have hj : j < n + 1 := Nat.lt_succ_of_le ((le_max_right i j).trans hn)
    have h := abs_apply_sub_le_of_detector (φ n) (hφ n)
      (y (n + 1) (b (n + 1))) (D.z i) (D.z j) (e (n + 1) (b (n + 1)))
      (D.norm_sub_le_one _ _) (D.norm_sub_le_one _ _)
      (hdetector (n + 1) (Nat.succ_pos n) _ i hi)
      (hdetector (n + 1) (Nat.succ_pos n) _ j hj)
    simpa only [Real.norm_eq_abs] using h
  have hzero : Tendsto (fun n => φ n d) atTop (𝓝 0) := by
    apply tendsto_zero_of_mem_closedSpan φ hφ
      (s := Set.range (fun ij : ℕ × ℕ => (D.z ij.1 : X) - (D.z ij.2 : X)))
    · rintro x ⟨⟨i, j⟩, rfl⟩
      exact hpair i j
    · rw [closure_span_pairwiseDifferences_eq_differenceSpan D.z D.dense_z]
      exact hdB.1
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hzero (1 / 4) (by linarith)
  have hsmall : |φ N d| < 1 / 4 := by
    simpa only [Real.dist_eq, sub_zero] using hN N le_rfl
  have hlargeN := hlarge N
  have habs := le_abs_self (φ N d)
  linarith

end ReflexiveFixedPoints

end OAI

end

end _Consolidated_035

-- Source: OAI.Analysis.Nonexpansive.WeakCommonTerminal
section _Consolidated_036

/-!
# A common actual resolvent terminal for weak prediction detectors

The scalar convergence is derived from weak convergence of the fully evaluated
predictions.  The displacement convergence is the proved estimate for the actual
resolvent terminal sequence and actual generated maps.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {K : Set X}

/-- A continuous linear functional converts an actual weak prediction limit to
the scalar detector limit.  No weak continuity of a nonlinear map is used. -/
theorem detector_tendsto_of_weak_tendsto {X : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    {J : Type*} {l : Filter J} (f : X →L[ℝ] ℝ) (y z : X) (q : J → X)
    (hq : Tendsto (fun j => toWeakSpace ℝ X (q j)) l
      (𝓝 (toWeakSpace ℝ X z))) :
    Tendsto (fun j => f (y - q j)) l (𝓝 (f (y - z))) := by
  have hcont : Continuous (fun w : WeakSpace ℝ X => f ((toWeakSpace ℝ X).symm w)) :=
    LinearMap.IsWeak.continuous_eval (WeakBilin.pairing (topDualPairing ℝ X).flip) f
  have heval := hcont.continuousAt.tendsto.comp hq
  simpa only [LinearEquiv.symm_apply_apply, map_sub] using
    (tendsto_const_nhds.sub heval :
      Tendsto (fun j => f y - f ((toWeakSpace ℝ X).symm (toWeakSpace ℝ X (q j)))) l
        (𝓝 (f y - f ((toWeakSpace ℝ X).symm (toWeakSpace ℝ X z)))))

/-- Choose one index of the actual terminal resolvent sequence satisfying every
finite weak prediction detector and every fixed generated map's total bound. -/
theorem exists_common_terminalSequence
    (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T)
    (hdiam : ∀ a c : K, ‖(a : X) - c‖ ≤ 1) (x : K)
    {I J : Type*} [Finite I] [Fintype J]
    {l : Filter ℕ} [NeBot l] (hl : l ≤ atTop)
    (q : I → K → K) (y z : I → K) (f : I → X →L[ℝ] ℝ) (e : I → ℝ)
    (he : ∀ i, 0 < e i)
    (hz : ∀ i, Tendsto
      (fun j => toWeakSpace ℝ X (q i (terminalSequence hKclosed hKconvex T hT x j)))
      l (𝓝 (toWeakSpace ℝ X (z i))))
    (hdet : ∀ i, 1 - e i ≤ f i ((y i : X) - z i))
    (G : J → K → K) (hG : ∀ a, Generated hKclosed hKconvex T hT (G a))
    (M : ℝ) (hM : 0 < M) :
    ∃ j,
      (∀ i, 1 - 2 * e i ≤
        f i ((y i : X) - q i (terminalSequence hKclosed hKconvex T hT x j))) ∧
      (∑ a, ‖(G a (terminalSequence hKclosed hKconvex T hT x j) : X) -
        terminalSequence hKclosed hKconvex T hT x j‖) ≤ M := by
  apply common_terminal_of_tendsto_mono hl e
    (fun i => f i ((y i : X) - z i))
    (fun i j => f i ((y i : X) - q i (terminalSequence hKclosed hKconvex T hT x j)))
    (fun j => ∑ a, ‖(G a (terminalSequence hKclosed hKconvex T hT x j) : X) -
      terminalSequence hKclosed hKconvex T hT x j‖) M he hdet
  · intro i
    exact detector_tendsto_of_weak_tendsto (f i) (y i) (z i)
      (fun j => q i (terminalSequence hKclosed hKconvex T hT x j)) (hz i)
  · exact terminalSequence_finite_displacement_tendsto hKclosed hKconvex T hT
      hdiam G hG x
  · exact hM

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_036

-- Source: OAI.Analysis.Nonexpansive.WeakCompactness
section _Consolidated_037

/-!
# Weak compactness from the actual canonical bidual map

The inverse of the surjective canonical inclusion is weak-star to weak
continuous because its scalar evaluations are precisely the evaluations
of the bidual. Banach–Alaoglu then gives weak compactness of norm balls.
Closed convex subsets are weakly closed by Hahn–Banach separation.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Metric NormedSpace
open scoped Pointwise

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Continuous linear functionals separate points of the actual weak space. -/
theorem weakSpaceT2Space : T2Space (WeakSpace ℝ X) := by
  apply T2Space.of_injective_continuous
    (f := fun z : WeakSpace ℝ X =>
      fun f : StrongDual ℝ X => f ((toWeakSpace ℝ X).symm z))
  · intro z w h
    apply (toWeakSpace ℝ X).symm.injective
    exact (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).mpr (fun f => congrFun h f)
  · exact LinearMap.IsWeak.coeFn_continuous (WeakBilin.pairing (topDualPairing ℝ X).flip)

/-- The separate weak carrier inherits Hausdorffness from the weak space. -/
theorem weakCarrierT2Space (K : Set X) : T2Space (WeakCarrier K) := by
  let : T2Space (WeakSpace ℝ X) := weakSpaceT2Space
  infer_instance

/-- Norm-closed convex sets are closed in the actual weak topology. -/
theorem isClosed_toWeakSpace_image_of_closed_convex {K : Set X}
    (hclosed : IsClosed K) (hconvex : Convex ℝ K) :
    IsClosed ((toWeakSpace ℝ X) '' K) := by
  apply closure_eq_iff_isClosed.mp
  rw [← hconvex.toWeakSpace_closure ℝ, hclosed.closure_eq]

theorem weaklyClosed_of_closed_convex {K : Set X}
    (hclosed : IsClosed K) (hconvex : Convex ℝ K) : WeaklyClosed K :=
  isClosed_toWeakSpace_image_of_closed_convex hclosed hconvex

/-- Every norm closed ball is weakly closed, including an empty ball. -/
theorem weaklyClosed_closedBall (x : X) (r : ℝ) :
    WeaklyClosed (closedBall x r) :=
  weaklyClosed_of_closed_convex isClosed_closedBall (convex_closedBall x r)

private def bidualIsometryEquiv (hX : CanonicallyReflexive X) :
    X ≃ₗᵢ[ℝ] StrongDual ℝ (StrongDual ℝ X) :=
  LinearIsometryEquiv.ofSurjective (inclusionInDoubleDualLi ℝ) hX

private def weakBidualInverse (hX : CanonicallyReflexive X)
    (φ : WeakDual ℝ (StrongDual ℝ X)) : WeakSpace ℝ X :=
  toWeakSpace ℝ X ((bidualIsometryEquiv hX).symm (WeakDual.toStrongDual φ))

private theorem weakBidualInverse_eval (hX : CanonicallyReflexive X)
    (φ : WeakDual ℝ (StrongDual ℝ X)) (f : StrongDual ℝ X) :
    f ((toWeakSpace ℝ X).symm (weakBidualInverse hX φ)) = φ f := by
  have h := congrArg (fun ψ : StrongDual ℝ (StrongDual ℝ X) => ψ f)
    ((bidualIsometryEquiv hX).apply_symm_apply (WeakDual.toStrongDual φ))
  exact h

private theorem continuous_weakBidualInverse (hX : CanonicallyReflexive X) :
    Continuous (weakBidualInverse hX) := by
  apply WeakBilin.continuous_of_continuous_eval (topDualPairing ℝ X).flip
  intro f
  change Continuous (fun φ => f ((toWeakSpace ℝ X).symm (weakBidualInverse hX φ)))
  simpa only [weakBidualInverse_eval, id_eq] using
    (WeakDual.continuous_eval (𝕜 := ℝ) (E := StrongDual ℝ X) continuous_id f)

private theorem weakBidualInverse_image_closedBall
    (hX : CanonicallyReflexive X) (r : ℝ) :
    weakBidualInverse hX ''
        (WeakDual.toStrongDual ⁻¹' closedBall (0 : StrongDual ℝ (StrongDual ℝ X)) r) =
      (toWeakSpace ℝ X) '' closedBall (0 : X) r := by
  ext x
  constructor
  · rintro ⟨φ, hφ, rfl⟩
    refine ⟨(bidualIsometryEquiv hX).symm (WeakDual.toStrongDual φ), ?_, rfl⟩
    have hφ' : WeakDual.toStrongDual φ ∈
        closedBall (0 : StrongDual ℝ (StrongDual ℝ X)) r := hφ
    simpa only [LinearIsometryEquiv.map_zero] using
      (bidualIsometryEquiv hX).symm.isometry.mapsTo_closedBall
        (0 : StrongDual ℝ (StrongDual ℝ X)) r hφ'
  · rintro ⟨x, hx, rfl⟩
    refine ⟨StrongDual.toWeakDual (bidualIsometryEquiv hX x), ?_, ?_⟩
    · change bidualIsometryEquiv hX x ∈ closedBall (0 : StrongDual ℝ (StrongDual ℝ X)) r
      simpa only [LinearIsometryEquiv.map_zero] using
        (bidualIsometryEquiv hX).isometry.mapsTo_closedBall (0 : X) r hx
    · change toWeakSpace ℝ X
        ((bidualIsometryEquiv hX).symm (bidualIsometryEquiv hX x)) = toWeakSpace ℝ X x
      rw [LinearIsometryEquiv.symm_apply_apply]

/-- Canonical bidual surjectivity implies weak compactness of every ball.
No completeness or nontriviality assumption is needed for this implication. -/
theorem weaklyCompact_closedBall_zero (hX : CanonicallyReflexive X) (r : ℝ) :
    WeaklyCompact (closedBall (0 : X) r) := by
  have hc := WeakDual.isCompact_closedBall
    (𝕜 := ℝ) (E := StrongDual ℝ X) (0 : StrongDual ℝ (StrongDual ℝ X)) r
  have hi := hc.image (continuous_weakBidualInverse hX)
  rw [weakBidualInverse_image_closedBall hX r] at hi
  exact hi

/-- Every norm-closed bounded convex set in a canonically reflexive space
is weakly compact in the topology generated by its continuous dual. -/
theorem weaklyCompact_of_closed_bounded_convex (hX : CanonicallyReflexive X)
    {K : Set X} (hclosed : IsClosed K) (hbounded : Bornology.IsBounded K)
    (hconvex : Convex ℝ K) : WeaklyCompact K := by
  obtain ⟨r, hr⟩ := hbounded.subset_closedBall (0 : X)
  exact (weaklyCompact_closedBall_zero hX r).of_isClosed_subset
    (weaklyClosed_of_closed_convex hclosed hconvex) (Set.image_mono hr)

theorem weaklyCompact_closedBall (hX : CanonicallyReflexive X) (x : X) (r : ℝ) :
    WeaklyCompact (closedBall x r) :=
  weaklyCompact_of_closed_bounded_convex hX isClosed_closedBall
    isBounded_closedBall (convex_closedBall x r)

/-- The weak carrier really is the subtype of the weak image. -/
theorem weakCarrier_set_eq_image (K : Set X) :
    {x : WeakSpace ℝ X | (toWeakSpace ℝ X).symm x ∈ K} =
      (toWeakSpace ℝ X) '' K := by
  ext x
  constructor
  · intro hx
    exact ⟨(toWeakSpace ℝ X).symm x, hx, (toWeakSpace ℝ X).apply_symm_apply x⟩
  · rintro ⟨x, hx, rfl⟩
    simpa only [mem_ofPred_eq, LinearEquiv.symm_apply_apply] using hx

/-- Transfer actual ambient weak compactness to the separate weak carrier. -/
theorem WeaklyCompact.compactSpace {K : Set X} (hK : WeaklyCompact K) :
    CompactSpace (WeakCarrier K) := by
  change CompactSpace {x : WeakSpace ℝ X | (toWeakSpace ℝ X).symm x ∈ K}
  apply isCompact_iff_compactSpace.mp
  rw [weakCarrier_set_eq_image]
  exact hK

theorem differenceBall_eq_inter (K : Set X) :
    differenceBall K = (differenceSpan K : Set X) ∩ closedBall (0 : X) 1 := by
  ext x
  simp only [differenceBall, mem_ofPred_eq, mem_inter_iff, mem_closedBall, dist_zero_right,
    SetLike.mem_coe]

theorem isClosed_differenceBall (K : Set X) : IsClosed (differenceBall K) := by
  rw [differenceBall_eq_inter]
  exact (Submodule.isClosed_topologicalClosure _).inter isClosed_closedBall

theorem isBounded_differenceBall (K : Set X) : Bornology.IsBounded (differenceBall K) := by
  rw [differenceBall_eq_inter]
  exact isBounded_closedBall.subset Set.inter_subset_right

theorem convex_differenceBall (K : Set X) : Convex ℝ (differenceBall K) := by
  rw [differenceBall_eq_inter]
  exact (differenceSpan K).convex.inter (convex_closedBall (0 : X) 1)

/-- Weak compactness of the entire unit ball of the closed difference span. -/
theorem weaklyCompact_differenceBall (hX : CanonicallyReflexive X) (K : Set X) :
    WeaklyCompact (differenceBall K) :=
  weaklyCompact_of_closed_bounded_convex hX (isClosed_differenceBall K)
    (isBounded_differenceBall K) (convex_differenceBall K)

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_037

-- Source: OAI.Analysis.Nonexpansive.MinimalInvariant
section _Consolidated_038

/-!
# A genuine minimal invariant set

The order is reverse inclusion among the nonempty norm-closed convex
invariant subsets of a separable invariant set.  Intersections of chains
are nonempty in the actual weak topology.  No weak continuity of the
nonexpansive map is used: invariance passes to intersections pointwise.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set TopologicalSpace

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The weak compactness argument used for the lower bound of a chain. -/
theorem nonempty_sInter_of_weaklyCompact_chain
    {c : Set (Set X)} (hne : c.Nonempty) (hc : IsChain (· ⊆ ·) c)
    (hcompact : ∀ s ∈ c, WeaklyCompact s)
    (hclosed : ∀ s ∈ c, WeaklyClosed s)
    (hnonempty : ∀ s ∈ c, s.Nonempty) : (⋂₀ c).Nonempty := by
  classical
  let : Nonempty c := hne.to_subtype
  let w : c → Set (WeakSpace ℝ X) := fun s => (toWeakSpace ℝ X) '' (s : Set X)
  have hdir : Directed (· ⊇ ·) w := by
    intro s t
    rcases hc.total s.property t.property with hst | hts
    · exact ⟨s, Subset.rfl, Set.image_mono hst⟩
    · exact ⟨t, Set.image_mono hts, Subset.rfl⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    w hdir (fun s => (hnonempty s s.property).image _)
    (fun s => hcompact s s.property) (fun s => hclosed s s.property)
  refine ⟨(toWeakSpace ℝ X).symm z, Set.mem_sInter.mpr ?_⟩
  intro s hs
  obtain ⟨x, hx, hzx⟩ := Set.mem_iInter.mp hz ⟨s, hs⟩
  have heq : (toWeakSpace ℝ X).symm z = x := by
    rw [← hzx]
    exact (toWeakSpace ℝ X).symm_apply_apply x
  simpa only [heq] using hx

/-- Restricting an actual fixed-point-free nonexpansive selfmap gives
minimal invariant data in the same ambient space and the same norm. -/
theorem exists_minimalInvariantData_of_counterexample
    (hX : CanonicallyReflexive X) {C : Set X}
    (hne : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : C → C) (hF : LipschitzWith 1 F) (hno : ∀ x : C, F x ≠ x) :
    ∃ D : MinimalInvariantData (X := X), D.K ⊆ C := by
  classical
  obtain ⟨S, hSC, hSne, hSclosed, hSbounded, hSconvex, hSsep, hSinv⟩ :=
    exists_separable_invariant_subset hne hclosed hbounded hconvex F hF
  let family : Set (Set X) := {s | s ⊆ S ∧ s.Nonempty ∧ IsClosed s ∧
    Convex ℝ s ∧ InvariantSubset C F s}
  have hSmem : S ∈ family :=
    ⟨Subset.rfl, hSne, hSclosed, hSconvex, hSinv⟩
  have lower : ∀ c ⊆ family, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ lb ∈ family, ∀ s ∈ c, lb ⊆ s := by
    intro c hcf hc hcn
    obtain ⟨s₀, hs₀⟩ := hcn
    have hinterS : ⋂₀ c ⊆ S :=
      (Set.sInter_subset_of_mem hs₀).trans (hcf hs₀).1
    have hinterne : (⋂₀ c).Nonempty := by
      apply nonempty_sInter_of_weaklyCompact_chain ⟨s₀, hs₀⟩ hc
      · intro s hs
        exact weaklyCompact_of_closed_bounded_convex hX (hcf hs).2.2.1
          (hSbounded.subset (hcf hs).1) (hcf hs).2.2.2.1
      · intro s hs
        exact weaklyClosed_of_closed_convex (hcf hs).2.2.1 (hcf hs).2.2.2.1
      · intro s hs
        exact (hcf hs).2.1
    refine ⟨⋂₀ c, ⟨hinterS, hinterne, ?_, ?_, ?_⟩,
      fun s hs => Set.sInter_subset_of_mem hs⟩
    · exact isClosed_sInter fun s hs => (hcf hs).2.2.1
    · exact convex_sInter fun s hs => (hcf hs).2.2.2.1
    · intro x hx
      apply Set.mem_sInter.mpr
      intro s hs
      exact (hcf hs).2.2.2.2 x (Set.mem_sInter.mp hx s hs)
  obtain ⟨K, hKS, hKmin⟩ := zorn_superset_nonempty family lower S hSmem
  have hK := hKmin.prop
  have hKC : K ⊆ C := hKS.trans hSC
  let T : K → K := fun x =>
    ⟨F ⟨x, hKC x.property⟩, hK.2.2.2.2 ⟨x, hKC x.property⟩ x.property⟩
  have hT : LipschitzWith 1 T := by
    intro x y
    exact hF ⟨x, hKC x.property⟩ ⟨y, hKC y.property⟩
  have hTno : ∀ x : K, T x ≠ x := by
    intro x hx
    apply hno ⟨x, hKC x.property⟩
    apply Subtype.ext
    exact congrArg (fun y : K => (y : X)) hx
  have hTmin : MinimalInvariant K T := by
    intro s hsK hsne hsclosed hsconvex hsinv
    apply hKmin.eq_of_subset
    · refine ⟨hsK.trans hKS, hsne, hsclosed, hsconvex, ?_⟩
      intro x hx
      have hxK : (x : X) ∈ K := hsK hx
      exact hsinv ⟨x, hxK⟩ hx
    · exact hsK
  refine ⟨{
    K := K
    nonempty := hK.2.1
    closed := hK.2.2.1
    bounded := hSbounded.subset hKS
    convex := hK.2.2.2.1
    separable := hSsep.mono hKS
    weak_compact := weaklyCompact_of_closed_bounded_convex hX hK.2.2.1
      (hSbounded.subset hKS) hK.2.2.2.1
    T := T
    nonexpansive := hT
    no_fixed := hTno
    minimal := hTmin
  }, hKC⟩

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_038
