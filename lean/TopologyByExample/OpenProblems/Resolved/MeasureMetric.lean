/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
import Mathlib.MeasureTheory.Function.ConvergenceInMeasure

/-!
# Function spaces of compact spaces with a strictly positive measure

Let `X` be a compact space. If a function `f` belongs to the closure of a subset `A` of a compact
subset of `C_p(X)`, then a sequence of elements of `A` converges to `f`; this is a classical result
of Grothendieck, Eberlein and Šmulian, and `exists_seq_tendsto` gives a direct proof. If `X` is a
compact Hausdorff space with a finite Borel measure which is positive on all nonempty open sets,
then the topology of the convergence in measure is metrizable on `C(X)`. By the dominated
convergence theorem it agrees with the pointwise topology on all compact subsets of `C_p(X)`, so
that `C_p(X)` is jointly metrizable on compacta.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter MeasureTheory

public section

namespace TopologyByExample.OpenProblems.Resolved.MeasureMetric

/-- In a compact space, finitely many continuous functions are determined up to `ε` by their values
on a finite set. -/
private theorem exists_net {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (G : Finset (CpSpace X)) {ε : ℝ} (hε : 0 < ε) :
    ∃ D : Finset X, ∀ x, ∃ y ∈ D, ∀ g ∈ G, |g.val y - g.val x| < ε := by
  let U (y : X) : Set X := ⋂ g ∈ G, {x | |g.val y - g.val x| < ε}
  have hU (y : X) : U y ∈ 𝓝 y := (biInter_finset_mem G).mpr fun g _ ↦
    (isOpen_lt (continuous_const.sub g.property).abs continuous_const).mem_nhds (by simpa using hε)
  obtain ⟨D, -, hD⟩ := isCompact_univ.elim_nhds_subcover U fun y _ ↦ hU y
  refine ⟨D, fun x ↦ ?_⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hD (mem_univ x))
  exact ⟨y, hy, fun g hg ↦ mem_iInter₂.mp hx g hg⟩

private theorem exists_near {X : Type*} [TopologicalSpace X] {A : Set (CpSpace X)} {f : CpSpace X}
    (hf : f ∈ closure A) (D : Finset X) {ε : ℝ} (hε : 0 < ε) :
    ∃ g ∈ A, ∀ y ∈ D, |g.val y - f.val y| < ε := by
  have hU : (⋂ y ∈ D, {g : CpSpace X | |g.val y - f.val y| < ε}) ∈ 𝓝 f :=
    (biInter_finset_mem D).mpr fun y _ ↦
      (isOpen_lt (((continuous_apply y).comp continuous_subtypeVal).sub continuous_const).abs
        continuous_const).mem_nhds (by
          change |f.val y - f.val y| < ε
          rwa [sub_self, abs_zero])
  obtain ⟨g, hg, hgA⟩ := mem_closure_iff_nhds.mp hf _ hU
  exact ⟨g, hgA, fun y hy ↦ mem_iInter₂.mp hg y hy⟩

private theorem eq_of_mapClusterPt {X ι : Type*} [TopologicalSpace X] [T2Space X] {l : Filter ι}
    {u : ι → X} {x y : X} (h : MapClusterPt x l u) (h' : Tendsto u l (𝓝 y)) : x = y :=
  have := ClusterPt.mono h h'
  eq_of_nhds_neBot this

/-- In a compact subset of `C_p(X)`, where `X` is compact, each point of the closure of a set `A`
is the limit of a sequence in `A`. -/
theorem exists_seq_tendsto {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {K A : Set (CpSpace X)} (hK : IsCompact K) (hA : A ⊆ K) {f : CpSpace X} (hf : f ∈ closure A) :
    ∃ g : ℕ → CpSpace X, (∀ n, g n ∈ A) ∧ Tendsto g atTop (𝓝 f) := by
  classical
  have hpos (n : ℕ) : (0 : ℝ) < 1 / (n + 1) := by positivity
  choose net hnet using fun (G : Finset (CpSpace X)) (n : ℕ) ↦ exists_net G (hpos n)
  choose near hnearA hnear using fun (D : Finset X) (n : ℕ) ↦ exists_near hf D (hpos n)
  let F : ℕ → Finset (CpSpace X) × Finset X := Nat.rec ({f}, net {f} 0) fun n p ↦
    (insert (near p.2 n) p.1, p.2 ∪ net (insert (near p.2 n) p.1) (n + 1))
  let g (n : ℕ) : CpSpace X := near (F n).2 n
  have hF (n : ℕ) : F (n + 1) = (insert (g n) (F n).1, (F n).2 ∪ net (F (n + 1)).1 (n + 1)) := rfl
  have hG : Monotone fun n ↦ (F n).1 := monotone_nat_of_le_succ fun n ↦ by
    rw [hF]
    exact Finset.subset_insert _ _
  have hD : Monotone fun n ↦ (F n).2 := monotone_nat_of_le_succ fun n ↦ by
    rw [hF]
    exact Finset.subset_union_left
  have hfF (n : ℕ) : f ∈ (F n).1 := hG n.zero_le (Finset.mem_singleton_self f)
  have hgF {m n : ℕ} (h : m < n) : g m ∈ (F n).1 := hG (Nat.succ_le_of_lt h) (by
    change g m ∈ (F (m + 1)).1
    rw [hF]
    exact Finset.mem_insert_self _ _)
  have hDn (n : ℕ) (x : X) :
      ∃ y ∈ (F n).2, ∀ φ ∈ (F n).1, |φ.val y - φ.val x| < 1 / (n + 1) := by
    cases n with
    | zero => exact hnet {f} 0 x
    | succ n =>
      obtain ⟨y, hy, h⟩ := hnet (F (n + 1)).1 (n + 1) x
      exact ⟨y, by rw [hF]; exact Finset.mem_union_right _ hy, h⟩
  have hlim : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (n + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have heval (x : X) : Continuous fun φ : CpSpace X ↦ φ.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  -- The sequence converges at all points of the finite sets.
  have hconv {m : ℕ} {y : X} (hy : y ∈ (F m).2) :
      Tendsto (fun n ↦ (g n).val y) atTop (𝓝 (f.val y)) := by
    refine tendsto_iff_dist_tendsto_zero.mpr
      (squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_ hlim)
    filter_upwards [eventually_ge_atTop m] with n hn
    exact (hnear (F n).2 n y (hD hn hy)).le
  refine ⟨g, fun n ↦ hnearA _ _,
    hK.tendsto_nhds_of_unique_mapClusterPt (.of_forall fun n ↦ hA (hnearA _ _)) fun h _ hh ↦ ?_⟩
  have hhD {m : ℕ} {y : X} (hy : y ∈ (F m).2) : h.val y = f.val y :=
    eq_of_mapClusterPt (hh.continuousAt_comp (f := fun φ : CpSpace X ↦ φ.val y)
      (heval y).continuousAt) (hconv hy)
  refine Subtype.ext (funext fun x ↦ ?_)
  choose z hz hzx using fun n ↦ hDn n x
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := z) (by simp)
  have hzφ {φ : CpSpace X} (hφ : ∀ᶠ n in atTop, φ ∈ (F n).1) :
      Tendsto (φ.val ∘ z) atTop (𝓝 (φ.val x)) := by
    refine tendsto_iff_dist_tendsto_zero.mpr
      (squeeze_zero' (.of_forall fun _ ↦ dist_nonneg) ?_ hlim)
    filter_upwards [hφ] with n hn
    exact (hzx n φ hn).le
  have hval {φ : CpSpace X} (hφ : ∀ᶠ n in atTop, φ ∈ (F n).1) : φ.val y = φ.val x :=
    eq_of_mapClusterPt (hy.continuousAt_comp φ.property.continuousAt) (hzφ hφ)
  have hgy (m : ℕ) : (g m).val y = (g m).val x :=
    hval ((eventually_gt_atTop m).mono fun n hn ↦ hgF hn)
  have hhy : h.val y = h.val x := by
    have hcl : IsClosed {φ : CpSpace X | φ.val y = φ.val x} := isClosed_eq (heval y) (heval x)
    exact isClosed_iff_clusterPt.mp hcl h (hh.clusterPt.mono (le_principal_iff.mpr
      (mem_map.mpr (univ_mem' hgy))))
  rw [← hhy]
  refine eq_of_mapClusterPt (hy.continuousAt_comp h.property.continuousAt) ?_
  rw [show h.val ∘ z = f.val ∘ z from funext fun n ↦ hhD (hz n)]
  exact hzφ (.of_forall hfF)

/-- If there is a finite measure on a compact space `X` which is positive on nonempty open
sets, then `C_p(X)` is jointly metrizable on compacta. -/
theorem isJCMSpace_of_measure {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (ν : Measure X) [IsFiniteMeasure ν] [ν.IsOpenPosMeasure] :
    QagtPartQ3.IsJCMSpace (CpSpace X) := by
  classical
  let a (f : CpSpace X) : C(X, ℝ) := ⟨fun x ↦ Real.arctan (f.val x),
    Real.continuous_arctan.comp f.property⟩
  have ha : Function.Injective a := fun f g h ↦
    Subtype.ext (funext fun x ↦ Real.arctan_injective (DFunLike.congr_fun h x))
  let T (f : CpSpace X) : Lp ℝ 1 ν := ContinuousMap.toLp 1 ν ℝ (a f)
  have hT : Function.Injective T := (ContinuousMap.toLp_injective ν).comp ha
  have hseq {g : ℕ → CpSpace X} {f : CpSpace X} (h : Tendsto g atTop (𝓝 f)) :
      Tendsto (T ∘ g) atTop (𝓝 (T f)) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr ?_
    have hnorm (n : ℕ) : ‖T (g n) - T f‖ = ∫ x, ‖(a (g n) - a f) x‖ ∂ν := by
      rw [show T (g n) - T f = ContinuousMap.toLp 1 ν ℝ (a (g n) - a f) from (map_sub _ _ _).symm,
        L1.norm_eq_integral_norm]
      exact integral_congr_ae ((ContinuousMap.coeFn_toLp ν (a (g n) - a f)).fun_comp norm)
    simp only [Function.comp_apply, hnorm]
    rw [show (0 : ℝ) = ∫ _ : X, (0 : ℝ) ∂ν by simp]
    refine tendsto_integral_of_dominated_convergence (fun _ ↦ Real.pi)
      (fun n ↦ (a (g n) - a f).continuous.norm.aestronglyMeasurable) (integrable_const _)
      (fun n ↦ .of_forall fun x ↦ ?_) (.of_forall fun x ↦ ?_)
    · rw [norm_norm, Real.norm_eq_abs, abs_le]
      change -Real.pi ≤ Real.arctan _ - Real.arctan _ ∧ Real.arctan _ - Real.arctan _ ≤ Real.pi
      have h1 := Real.neg_pi_div_two_lt_arctan
      have h2 := Real.arctan_lt_pi_div_two
      constructor <;> linarith [h1 ((g n).val x), h2 ((g n).val x), h1 (f.val x), h2 (f.val x)]
    · have h1 : Tendsto (fun n ↦ (g n).val x) atTop (𝓝 (f.val x)) :=
        (((continuous_apply x).comp continuous_subtypeVal).tendsto f).comp h
      have h2 := (Real.continuous_arctan.tendsto _).comp h1
      have h3 := (h2.sub_const (Real.arctan (f.val x))).norm
      rw [sub_self, norm_zero] at h3
      exact h3
  have hcont {K : Set (CpSpace X)} (hK : IsCompact K) : ContinuousOn T K := by
    intro f hf
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    by_contra hcon
    have hf' : f ∈ closure (K ∩ {g | ¬dist (T g) (T f) < ε}) := by
      refine mem_closure_iff_frequently.mpr ?_
      exact (frequently_nhdsWithin_iff.mp (not_eventually.mp hcon)).mono fun g hg ↦ ⟨hg.2, hg.1⟩
    obtain ⟨g, hg, hgf⟩ := exists_seq_tendsto hK inter_subset_left hf'
    obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.mp (hseq hgf) ε hε).exists
    exact (hg n).2 hn
  refine ⟨.induced T inferInstance, ?_, fun K hK ↦ ?_⟩
  · let _ : TopologicalSpace (CpSpace X) := .induced T inferInstance
    exact (IsEmbedding.mk ⟨rfl⟩ hT).metrizableSpace
  · have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have hTK : Continuous (T ∘ ((↑) : K → CpSpace X)) := continuousOn_iff_continuous_domRestrict.mp
      (hcont hK)
    have hind := (hTK.isClosedEmbedding (hT.comp Subtype.val_injective)).eq_induced
    refine ⟨continuous_induced_rng.mpr hTK, ?_⟩
    have h1 : TopologicalSpace.induced ((↑) : K → CpSpace X) (.induced T inferInstance) =
        instTopologicalSpaceSubtype := by
      rw [hind, induced_compose]
    change @Continuous K _ (.induced ((↑) : K → CpSpace X) (.induced T inferInstance)) _ _
    rw [h1]
    exact continuous_subtypeVal

end TopologyByExample.OpenProblems.Resolved.MeasureMetric
