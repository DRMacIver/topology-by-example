/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import TopologyByExample.Theorems.TinyBundle007

/-!
# Convergent sequences in dense subspaces of function spaces

Let `X` be a compact Hausdorff space with a closed second countable subspace `P` such that `X \ P`
is uncountable and each of its points has a countable neighbourhood. If `C_p(X)` is hereditarily
Lindelöf, then every dense subspace `D` of `C_p(X)` contains a nontrivial convergent sequence.

For the proof we show that a countable set `H` of continuous functions separates only countably many
points of `X \ P` from all points of `P`. So if `f` belongs to the closure of the set of those `g`
in `D \ {f}` that are uniformly close to `f` on `P`, then it suffices to approximate `f` on the
points of a countable set, and `f` is the limit of a sequence in `D \ {f}`. If this fails for all
`f` in `D`, then `D` is a countable union of discrete subspaces, because the space of continuous
functions on `P` is separable. So `D` is countable, and as it separates points, `X \ P` is
countable, too.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

public section

namespace TopologyByExample.OpenProblems.Resolved.DenseConvergence

variable {X : Type*} [TopologicalSpace X]

private theorem continuous_eval (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

variable [CompactSpace X]

/-- A countable set of continuous functions separates only countably many points from a closed set
with a locally countable complement. -/
private theorem countable_separated {P : Set X} (hP : IsClosed P)
    (hloc : ∀ x ∉ P, ∃ U ∈ 𝓝 x, U.Countable) {H : Set (CpSpace X)} (hH : H.Countable) :
    {x | ∀ p ∈ P, ∃ h ∈ H, h.val x ≠ h.val p}.Countable := by
  obtain ⟨e, he⟩ := (hH.insert ⟨fun _ ↦ 0, continuous_const⟩).exists_eq_range (insert_nonempty _ _)
  let V (k : ℕ) : Set X := ⋃ p ∈ P, ⋂ j ∈ Finset.range (k + 1),
    {x | |(e j).val p - (e j).val x| < 1 / (k + 1)}
  have hV (k : ℕ) : IsOpen (V k) := isOpen_biUnion fun p _ ↦ isOpen_biInter_finset fun j _ ↦
    isOpen_lt (continuous_const.sub (e j).property).abs continuous_const
  have hPV (k : ℕ) : P ⊆ V k := fun p hp ↦ mem_biUnion hp (mem_iInter₂.mpr fun j _ ↦ by
    change |(e j).val p - (e j).val p| < 1 / (k + 1)
    rw [sub_self, abs_zero]
    positivity)
  have hVc (k : ℕ) : (V k)ᶜ.Countable := by
    choose! U hU hUc using hloc
    obtain ⟨t, ht, htV⟩ := (hV k).isClosed_compl.isCompact.elim_nhds_subcover U
      fun x hx ↦ hU x fun hxP ↦ hx (hPV k hxP)
    exact (t.countable_toSet.biUnion fun x hx ↦ hUc x fun hxP ↦ ht x hx (hPV k hxP)).mono htV
  refine (countable_iUnion hVc).mono fun x hx ↦ ?_
  by_contra hcon
  have hxV (k : ℕ) : x ∈ V k := by_contra fun h ↦ hcon (mem_iUnion.mpr ⟨k, h⟩)
  choose p hp hpx using fun k ↦ mem_iUnion₂.mp (hxV k)
  obtain ⟨q, hq, hpq⟩ := hP.isCompact.exists_mapClusterPt (f := atTop) (u := p)
    (tendsto_principal.mpr (.of_forall hp))
  obtain ⟨h, hh, hne⟩ := hx q hq
  obtain ⟨j, rfl⟩ := he.subset (mem_insert_of_mem _ hh)
  have h1 : Tendsto ((e j).val ∘ p) atTop (𝓝 ((e j).val x)) := by
    refine tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_
      tendsto_one_div_add_atTop_nhds_zero_nat)
    filter_upwards [eventually_ge_atTop j] with k hk
    exact (mem_iInter₂.mp (hpx k) j (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))).le
  have := ClusterPt.mono (hpq.continuousAt_comp (e j).property.continuousAt) h1
  exact hne (eq_of_nhds_neBot this).symm

/-- If `f` belongs to the closure of `A`, then countably many elements of `A` approximate `f` on all
finite sets. -/
private theorem exists_countable_approx {A : Set (CpSpace X)} {f : CpSpace X}
    (hf : f ∈ closure A) : ∃ B ⊆ A, B.Countable ∧ ∀ (n : ℕ) (x : Fin n → X) (k : ℕ),
      ∃ g ∈ B, ∀ i, |g.val (x i) - f.val (x i)| < 1 / (k + 1) := by
  have h1 (n k : ℕ) (x : Fin n → X) :
      ∃ g ∈ A, ∀ i, |g.val (x i) - f.val (x i)| < 1 / (k + 1) := by
    have hU : (⋂ i, {g : CpSpace X | |g.val (x i) - f.val (x i)| < 1 / (k + 1)}) ∈ 𝓝 f :=
      iInter_mem.mpr fun i ↦ (isOpen_lt ((continuous_eval (x i)).sub continuous_const).abs
        continuous_const).mem_nhds (by
          change |f.val (x i) - f.val (x i)| < 1 / (k + 1)
          rw [sub_self, abs_zero]
          positivity)
    obtain ⟨g, hg, hgA⟩ := mem_closure_iff_nhds.mp hf _ hU
    exact ⟨g, hgA, fun i ↦ mem_iInter.mp hg i⟩
  choose g hgA hg using h1
  have h2 (n k : ℕ) : ∃ t : Finset (Fin n → X), ∀ x : Fin n → X,
      ∃ y ∈ t, ∀ i, |(g n k y).val (x i) - f.val (x i)| < 1 / (k + 1) := by
    let U (y : Fin n → X) : Set (Fin n → X) :=
      ⋂ i, {x | |(g n k y).val (x i) - f.val (x i)| < 1 / (k + 1)}
    have hU (y : Fin n → X) : U y ∈ 𝓝 y := by
      refine iInter_mem.mpr fun i ↦ IsOpen.mem_nhds ?_ (hg n k y i)
      exact isOpen_lt (((g n k y).property.comp (continuous_apply i)).sub
        (f.property.comp (continuous_apply i))).abs continuous_const
    obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover U fun y _ ↦ hU y
    refine ⟨t, fun x ↦ ?_⟩
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
    exact ⟨y, hy, fun i ↦ mem_iInter.mp hx i⟩
  choose t ht using h2
  refine ⟨⋃ n, ⋃ k, g n k '' t n k, iUnion₂_subset fun n k ↦ image_subset_iff.mpr fun y _ ↦
    hgA n k y, countable_iUnion fun n ↦ countable_iUnion fun k ↦
      (t n k).countable_toSet.image _, fun n x k ↦ ?_⟩
  obtain ⟨y, hy, h⟩ := ht n k x
  exact ⟨g n k y, mem_iUnion₂.mpr ⟨n, k, mem_image_of_mem _ hy⟩, h⟩

/-- The key lemma: a function which is approximated by elements of `D` that are uniformly close on
`P` is the limit of a sequence of these elements. -/
private theorem exists_seq {P : Set X} (hP : IsClosed P)
    (hloc : ∀ x ∉ P, ∃ U ∈ 𝓝 x, U.Countable) {D : Set (CpSpace X)} {f : CpSpace X}
    (hf : ∀ n : ℕ, f ∈ closure {g ∈ D | ∀ p ∈ P, |g.val p - f.val p| < 1 / (n + 1)}) :
    ∃ g : ℕ → CpSpace X, (∀ n, g n ∈ D) ∧ Tendsto g atTop (𝓝 f) := by
  obtain hX | ⟨⟨a⟩⟩ := isEmpty_or_nonempty X
  · have (g : CpSpace X) : g = f := Subtype.ext (funext fun x ↦ hX.elim x)
    obtain ⟨g, hg⟩ := closure_nonempty_iff.mp ⟨f, hf 0⟩
    exact ⟨fun _ ↦ f, fun _ ↦ this g ▸ hg.1, tendsto_const_nhds⟩
  choose B hBA hBc hB using fun n ↦ exists_countable_approx (hf n)
  let H : Set (CpSpace X) := insert f (⋃ n, B n)
  have hH : H.Countable := (countable_iUnion hBc).insert f
  obtain ⟨x, hx⟩ :=
    ((countable_separated hP hloc hH).insert a).exists_eq_range (insert_nonempty _ _)
  choose g hgB hg using fun n : ℕ ↦ hB n (n + 1) (fun i ↦ x i) n
  refine ⟨g, fun n ↦ (hBA n (hgB n)).1,
    tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun y ↦ ?_)⟩
  refine tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_
    tendsto_one_div_add_atTop_nhds_zero_nat)
  by_cases hy : y ∈ {x | ∀ p ∈ P, ∃ h ∈ H, h.val x ≠ h.val p}
  · obtain ⟨j, rfl⟩ := hx.subset (mem_insert_of_mem a hy)
    filter_upwards [eventually_ge_atTop j] with n hn
    exact (hg n ⟨j, Nat.lt_succ_of_le hn⟩).le
  · simp only [mem_ofPred_eq, not_forall, not_exists, not_and, not_not] at hy
    obtain ⟨p, hp, h⟩ := hy
    refine .of_forall fun n ↦ ?_
    change |(g n).val y - f.val y| ≤ _
    rw [h (g n) (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hgB n⟩)), h f (mem_insert _ _)]
    exact ((hBA n (hgB n)).2 p hp).le

/-- A sequence of points different from its limit gives a nontrivial convergent sequence. -/
private theorem hasNontrivialConvergentSequence {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {u : ℕ → Y} {y : Y} (hu : ∀ n, u n ≠ y) (h : Tendsto u atTop (𝓝 y)) :
    HasNontrivialConvergentSequence Y := by
  have hinf : (range u).Infinite := by
    intro hfin
    have h1 : (range u)ᶜ ∈ 𝓝 y := hfin.isClosed.isOpen_compl.mem_nhds (by
      rintro ⟨n, hn⟩
      exact hu n hn)
    obtain ⟨n, hn⟩ := (h.eventually h1).exists
    exact hn (mem_range_self n)
  obtain ⟨e, he, hei⟩ := SelectionPrinciples.exists_strictMono_injective_subsequence hinf
  exact ⟨u ∘ e, y, hei, h.comp he.tendsto_atTop⟩

/-- If `C_p(X)` is hereditarily Lindelöf and `P` is a closed second countable subspace of the
compact Hausdorff space `X` such that `X \ P` is uncountable and locally countable, then every dense
subspace of `C_p(X)` contains a nontrivial convergent sequence. -/
theorem of_dense [T2Space X] [HereditarilyLindelofSpace (CpSpace X)] {P : Set X} (hP : IsClosed P)
    [SecondCountableTopology P] (hloc : ∀ x ∉ P, ∃ U ∈ 𝓝 x, U.Countable) (hunc : ¬Pᶜ.Countable)
    {D : Set (CpSpace X)} (hD : Dense D) : HasNontrivialConvergentSequence D := by
  have : T2Space (CpSpace X) := inferInstanceAs (T2Space {f : X → ℝ // Continuous f})
  by_contra hcon
  have hiso (f : D) : ∃ n : ℕ, ∃ O : Set (CpSpace X), IsOpen O ∧ f.val ∈ O ∧ ∀ g ∈ D, g ∈ O →
      (∀ p ∈ P, |g.val p - f.val.val p| < 1 / (n + 1)) → g = f.val := by
    by_contra! h
    obtain ⟨g, hg, hgf⟩ := exists_seq (D := D \ {f.val}) (f := f.val) hP hloc fun n ↦
      mem_closure_iff.mpr fun O hO hfO ↦ by
        obtain ⟨g, hgD, hgO, hgP, hne⟩ := h n O hO hfO
        exact ⟨g, hgO, ⟨hgD, hne⟩, hgP⟩
    refine hcon (hasNontrivialConvergentSequence (u := fun n ↦ ⟨g n, (hg n).1⟩) (y := f)
      (fun n h ↦ (hg n).2 (congrArg Subtype.val h)) (tendsto_subtype_rng.mpr hgf))
  choose n O hO hfO hiso using hiso
  have : CompactSpace P := isCompact_iff_compactSpace.mp hP.isCompact
  let r (f : CpSpace X) : C(P, ℝ) := ⟨fun p ↦ f.val p, f.property.comp continuous_subtypeVal⟩
  let c := TopologicalSpace.denseSeq C(P, ℝ)
  have hc (f : D) : ∃ i, dist (r f.val) (c i) < 1 / (2 * (n f + 1)) := by
    obtain ⟨_, h, ⟨i, rfl⟩⟩ := Metric.dense_iff.mp (TopologicalSpace.denseRange_denseSeq C(P, ℝ))
      (r f.val) (1 / (2 * (n f + 1))) (by positivity)
    exact ⟨i, by rwa [dist_comm]⟩
  choose i hi using hc
  have hDc : Countable D := by
    let E (q : ℕ × ℕ) : Set (CpSpace X) := Subtype.val '' {f : D | (n f, i f) = q}
    have hE (q : ℕ × ℕ) : (E q).Countable := by
      have : DiscreteTopology (E q) := by
        refine discreteTopology_iff_isOpen_singleton.mpr ?_
        rintro ⟨_, f, hf, rfl⟩
        refine isOpen_induced_iff.mpr ⟨O f, hO f, eq_singleton_iff_unique_mem.mpr ⟨hfO f, ?_⟩⟩
        rintro ⟨_, g, hg, rfl⟩ hgO
        refine Subtype.ext (hiso f g.val g.property hgO fun p hp ↦ ?_)
        have hnn : n g = n f := congrArg Prod.fst (hg.trans hf.symm)
        have hii : i g = i f := congrArg Prod.snd (hg.trans hf.symm)
        have h1 : dist (r g.val) (r f.val) < 1 / (n f + 1) := by
          have h2 := hi g
          rw [hnn, hii] at h2
          calc _ ≤ _ := dist_triangle_right _ _ (c (i f))
            _ < 1 / (2 * (n f + 1)) + 1 / (2 * (n f + 1)) := add_lt_add h2 (hi f)
            _ = _ := by field_simp; norm_num
        exact (ContinuousMap.dist_apply_le_dist (f := r g.val) (g := r f.val) ⟨p, hp⟩).trans_lt h1
      have : LindelofSpace (E q) := isLindelof_iff_lindelofSpace.mp
        (HereditarilyLindelofSpace.isLindelof _)
      exact countable_of_Lindelof_of_discrete
    refine ((countable_iUnion hE).mono fun f hf ↦ ?_ : D.Countable).to_subtype
    exact mem_iUnion.mpr ⟨_, ⟨⟨f, hf⟩, rfl, rfl⟩⟩
  refine hunc ((countable_separated hP hloc (to_countable D)).mono ?_)
  intro x hx p hp
  have hne : x ≠ p := fun h ↦ hx (h ▸ hp)
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := x))
    (isClosed_singleton (x := p)) (disjoint_singleton.mpr hne)
  have hU : IsOpen {g : CpSpace X | g.val x ≠ g.val p} :=
    isOpen_ne_fun (continuous_eval x) (continuous_eval p)
  obtain ⟨g, hg, hgD⟩ := hD.inter_open_nonempty _ hU ⟨⟨f, f.continuous⟩, by
    change f x ≠ f p
    rw [hf0 rfl, hf1 rfl]
    exact zero_ne_one⟩
  exact ⟨g, hgD, hg⟩

end TopologyByExample.OpenProblems.Resolved.DenseConvergence
