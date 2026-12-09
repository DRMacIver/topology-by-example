/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Analysis.Convex.Gauge
public import Mathlib.Analysis.LocallyConvex.AbsConvex
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.LocallyFinite

/-!
# Non-metrizable locally convex spaces have the discrete shrinking property

Let `V` be a Hausdorff locally convex real topological vector space that is not metrizable, and
let `U₀, U₁, …` be nonempty open subsets of `V`. We construct nonempty open sets `V'ₙ ⊆ Uₙ` and
points `zₙ ∈ V'ₙ` such that every point of `V` has an open neighbourhood meeting at most one of
the sets `V'ₙ`. Consequently `V` has the discrete shrinking property, the disjoint shrinking
property, and is discretely selective.

The result is due to V. V. Tkachuk (*Discrete and disjoint shrinking properties of locally convex
spaces*, Acta Math. Hungar. 170 (2023), 709–720), answering Problems 38–40 of his survey in
Questions Answers Gen. Topology 41 (2023). The full text of the paper was not read: its publisher
abstract (read) states that a locally convex space has the discrete shrinking property if and
only if it is not metrizable, and the disjoint shrinking property if and only if its weight is
uncountable, and its zbMATH review (read) agrees. The proof formalized here is our own
reconstruction, not taken from the paper:

* choose `xₙ ∈ Uₙ` and an open neighbourhood `Oₙ` of `0` with `xₙ + Oₙ + Oₙ ⊆ Uₙ`;
* some absolutely convex open neighbourhood `W` of `0` has a gauge `q` unbounded on every `Oₙ`:
  otherwise the sets `(k + 1)⁻¹ • Oₙ` form a countable base at `0`, and a first-countable
  Hausdorff topological group is metrizable;
* choose recursively `zₙ ∈ xₙ + Oₙ` with `q zₙ` exceeding `q zₘ + 4` for all `m < n`, and put
  `V'ₙ = zₙ + (Oₙ ∩ W)`; a translate `p + W` cannot meet two of these sets by the triangle
  inequality for `q`.

The definition `QagtPartQ3.IsLocallyConvexTVS` is stated with raw continuity hypotheses, so we
first build the corresponding Mathlib instances.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

open TopologyByExample.OpenProblems Set Filter Topology Pointwise

variable {V : Type} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]

/-- A space satisfying `IsLocallyConvexTVS` is a topological additive group. -/
theorem isTopologicalAddGroup (h : QagtPartQ3.IsLocallyConvexTVS V) :
    IsTopologicalAddGroup V where
  continuous_add := h.2.1
  continuous_neg := h.2.2.1

/-- A space satisfying `IsLocallyConvexTVS` has jointly continuous scalar multiplication. -/
theorem continuousSMul (h : QagtPartQ3.IsLocallyConvexTVS V) : ContinuousSMul ℝ V :=
  ⟨h.2.2.2.1⟩

/-- A space satisfying `IsLocallyConvexTVS` is a locally convex space in Mathlib's sense. -/
theorem locallyConvexSpace (h : QagtPartQ3.IsLocallyConvexTVS V) : LocallyConvexSpace ℝ V := by
  have := isTopologicalAddGroup h
  refine (locallyConvexSpace_iff_exists_convex_subset_zero ℝ V).2 fun U hU => ?_
  obtain ⟨U', hU'U, hU'o, h0⟩ := mem_nhds_iff.1 hU
  obtain ⟨W, hWo, hW0, hWU, hWc⟩ := h.2.2.2.2 U' hU'o h0
  refine ⟨W, hWo.mem_nhds hW0, fun x hx y hy a b ha hb hab => ?_, hWU.trans hU'U⟩
  have := hWc x hx y hy a ha (by linarith)
  rwa [show 1 - a = b by linarith] at this

omit [Module ℝ V] in
/-- A Hausdorff topological additive commutative group whose neighbourhood filter at `0` is
countably generated is metrizable. -/
theorem metrizableSpace_of_isCountablyGenerated [IsTopologicalAddGroup V] [T2Space V]
    (hc : (𝓝 (0 : V)).IsCountablyGenerated) : TopologicalSpace.MetrizableSpace V := by
  let _ := IsTopologicalAddGroup.rightUniformSpace V
  have := isUniformAddGroup_of_addCommGroup (G := V)
  have := IsUniformAddGroup.uniformity_countably_generated (α := V)
  exact UniformSpace.metrizableSpace

/-- In a non-metrizable Hausdorff locally convex space, for any sequence of open neighbourhoods
`O n` of `0` there is an absolutely convex open neighbourhood `W` of `0` whose gauge is unbounded
on every `O n`. -/
theorem exists_absConvex_gauge_unbounded [IsTopologicalAddGroup V] [ContinuousSMul ℝ V]
    [LocallyConvexSpace ℝ V] [T2Space V] (hnm : ¬ TopologicalSpace.MetrizableSpace V)
    (O : ℕ → Set V) (hO : ∀ n, IsOpen (O n) ∧ (0 : V) ∈ O n) :
    ∃ W : Set V, (0 : V) ∈ W ∧ IsOpen W ∧ AbsConvex ℝ W ∧
      ∀ n (M : ℝ), ∃ v ∈ O n, M < gauge W v := by
  by_contra hcon
  push Not at hcon
  apply hnm
  apply metrizableSpace_of_isCountablyGenerated
  have hb : (𝓝 (0 : V)).HasBasis (fun _ : ℕ × ℕ => True)
      (fun p => ((p.1 : ℝ) + 1)⁻¹ • O p.2) := by
    refine ⟨fun t => ⟨fun ht => ?_, fun ⟨p, _, hpt⟩ => ?_⟩⟩
    · obtain ⟨W, ⟨hW0, hWo, hWac⟩, hWt⟩ := (nhds_hasBasis_absConvex_open ℝ V).mem_iff.1 ht
      obtain ⟨n, M, hM⟩ := hcon W hW0 hWo hWac
      refine ⟨(⌈M⌉₊, n), trivial, ?_⟩
      rintro _ ⟨v, hv, rfl⟩
      apply hWt
      have hk : (0 : ℝ) < (⌈M⌉₊ : ℝ) + 1 := by positivity
      have hMk : M < (⌈M⌉₊ : ℝ) + 1 := (Nat.le_ceil M).trans_lt (lt_add_one _)
      rw [← setOfPred_gauge_lt_one_eq_self_of_isOpen hWac.2 hW0 hWo]
      change gauge W (((⌈M⌉₊ : ℝ) + 1)⁻¹ • v) < 1
      rw [gauge_smul_of_nonneg (inv_nonneg.2 hk.le), smul_eq_mul, inv_mul_lt_iff₀ hk, mul_one]
      exact (hM v hv).trans_lt hMk
    · refine mem_of_superset (IsOpen.mem_nhds ?_ ?_) hpt
      · exact (hO p.2).1.smul₀ (inv_ne_zero (by positivity))
      · simpa using smul_mem_smul_set (a := ((p.1 : ℝ) + 1)⁻¹) (hO p.2).2
  exact hb.isCountablyGenerated

/-- The central construction: in a non-metrizable Hausdorff locally convex real topological
vector space, every sequence of nonempty open sets `U n` has open subsets `V' n ⊆ U n` with chosen
points `z n ∈ V' n` forming a discrete family. -/
theorem exists_discreteFamily_shrinking (h : QagtPartQ3.IsLocallyConvexTVS V)
    (hnm : ¬ TopologicalSpace.MetrizableSpace V) (U : ℕ → Set V)
    (hU : ∀ n, IsOpen (U n) ∧ (U n).Nonempty) :
    ∃ (V' : ℕ → Set V) (z : ℕ → V), (∀ n, IsOpen (V' n) ∧ z n ∈ V' n ∧ V' n ⊆ U n) ∧
      IsDiscreteFamily V' := by
  have := isTopologicalAddGroup h
  have := continuousSMul h
  have := locallyConvexSpace h
  have : T2Space V := h.1
  choose x hx using fun n => (hU n).2
  have hs : ∀ n, (fun v => x n + v) ⁻¹' U n ∈ 𝓝 (0 : V) := fun n =>
    ((hU n).1.preimage (continuous_const.add continuous_id)).mem_nhds (by simpa using hx n)
  choose O hOo hO0 hOU using fun n => exists_open_nhds_zero_half (hs n)
  obtain ⟨W, hW0, hWo, hWac, hunb⟩ :=
    exists_absConvex_gauge_unbounded hnm O fun n => ⟨hOo n, hO0 n⟩
  let q : Seminorm ℝ V :=
    gaugeSeminorm hWac.1 hWac.2 (absorbent_nhds_zero (hWo.mem_nhds hW0))
  have hqW : ∀ v, v ∈ W → q v < 1 := fun v hv => gaugeSeminorm_lt_one_of_isOpen hWo hv
  have hunb' : ∀ n (C : ℝ), ∃ w ∈ O n, C < q (x n + w) := by
    intro n C
    obtain ⟨w, hw, hlt⟩ := hunb n (C + q (x n))
    refine ⟨w, hw, ?_⟩
    have hle : q w ≤ q (x n + w) + q (x n) := by
      calc q w = q ((x n + w) + -x n) := by congr 1; abel
        _ ≤ q (x n + w) + q (-x n) := map_add_le_add q _ _
        _ = q (x n + w) + q (x n) := by rw [map_neg_eq_map]
    have : q w = gauge W w := rfl
    linarith
  choose w hwO hwq using hunb'
  let B : ℕ → ℝ := fun n => Nat.rec 0 (fun k b => max b (q (x k + w k b)) + 4) n
  have hBsucc : ∀ n, B (n + 1) = max (B n) (q (x n + w n (B n))) + 4 := fun n => rfl
  let z : ℕ → V := fun n => x n + w n (B n)
  have hzB : ∀ n, B n < q (z n) := fun n => hwq n (B n)
  have hBmono : Monotone B := monotone_nat_of_le_succ fun n => by
    rw [hBsucc]; linarith [le_max_left (B n) (q (x n + w n (B n)))]
  have hsep : ∀ m n, m < n → q (z m) + 4 ≤ B n := fun m n hmn => by
    have h1 : q (z m) + 4 ≤ B (m + 1) := by
      rw [hBsucc]; linarith [le_max_right (B m) (q (x m + w m (B m)))]
    exact h1.trans (hBmono hmn)
  -- the triangle-inequality estimate behind discreteness
  have hkey : ∀ m n (p a b : V), a - p ∈ W → a - z m ∈ W → b - p ∈ W → b - z n ∈ W →
      q (z n) < q (z m) + 4 := by
    intro m n p a b hap ham hbp hbn
    have e : z n = -(b - z n) + (b - p) + -(a - p) + (a - z m) + z m := by abel
    have h1 := hqW _ hap
    have h2 := hqW _ ham
    have h3 := hqW _ hbp
    have h4 := hqW _ hbn
    calc q (z n) = q (-(b - z n) + (b - p) + -(a - p) + (a - z m) + z m) := by rw [← e]
      _ ≤ q (-(b - z n)) + q (b - p) + q (-(a - p)) + q (a - z m) + q (z m) := by
          refine (map_add_le_add q _ _).trans (add_le_add_left ?_ _)
          refine (map_add_le_add q _ _).trans (add_le_add_left ?_ _)
          refine (map_add_le_add q _ _).trans (add_le_add_left ?_ _)
          exact map_add_le_add q _ _
      _ < q (z m) + 4 := by rw [map_neg_eq_map, map_neg_eq_map]; linarith
  refine ⟨fun n => (fun y => y - z n) ⁻¹' (O n ∩ W), z, fun n => ⟨?_, ?_, ?_⟩, ?_⟩
  · exact ((hOo n).inter hWo).preimage (continuous_id.sub continuous_const)
  · simpa using ⟨hO0 n, hW0⟩
  · intro y hy
    have := hOU n (w n (B n)) (hwO n (B n)) (y - z n) hy.1
    simp only [mem_preimage] at this
    convert this using 1
    simp only [z]
    abel
  · intro p
    refine ⟨(fun y => y - p) ⁻¹' W, hWo.preimage (continuous_id.sub continuous_const),
      by simpa using hW0, ?_⟩
    rintro i j ⟨a, hap, hai⟩ ⟨b, hbp, hbj⟩
    by_contra hij
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · linarith [hkey i j p a b hap hai.2 hbp hbj.2, hsep i j hlt, hzB j]
    · linarith [hkey j i p b a hbp hbj.2 hap hai.2, hsep j i hlt, hzB i]

/-- The members of a discrete family are pairwise disjoint. -/
theorem IsDiscreteFamily.pairwise_disjoint {X ι : Type*} [TopologicalSpace X] {F : ι → Set X}
    (hF : IsDiscreteFamily F) : Pairwise fun i j => Disjoint (F i) (F j) := by
  intro i j hij
  rw [Set.disjoint_left]
  intro y hyi hyj
  obtain ⟨U, -, hyU, hU⟩ := hF y
  exact hij (hU i j ⟨y, hyU, hyi⟩ ⟨y, hyU, hyj⟩)

/-- In a `T₁` space, a selection of one point from each member of a discrete family has closed
discrete range. -/
theorem IsDiscreteFamily.isClosed_isDiscrete_range {X ι : Type*} [TopologicalSpace X] [T1Space X]
    {F : ι → Set X} (hF : IsDiscreteFamily F) {z : ι → X} (hz : ∀ i, z i ∈ F i) :
    IsClosed (range z) ∧ IsDiscrete (range z) := by
  have hlf : LocallyFinite F := by
    intro p
    obtain ⟨U, hUo, hpU, hU⟩ := hF p
    refine ⟨U, hUo.mem_nhds hpU, Set.Subsingleton.finite ?_⟩
    intro i hi j hj
    exact hU i j (by rwa [inter_comm]) (by rwa [inter_comm])
  refine ⟨?_, ?_⟩
  · rw [← iUnion_singleton_eq_range]
    exact (hlf.subset fun i => singleton_subset_iff.2 (hz i)).isClosed_iUnion
      fun _ => isClosed_singleton
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hUo, hiU, hU⟩ := hF (z i)
    refine ⟨U, hUo, Subset.antisymm ?_ (singleton_subset_iff.2 ⟨hiU, i, rfl⟩)⟩
    rintro _ ⟨hjU, j, rfl⟩
    rw [hU j i ⟨z j, hjU, hz j⟩ ⟨z i, hiU, hz i⟩]
    rfl

end TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking
