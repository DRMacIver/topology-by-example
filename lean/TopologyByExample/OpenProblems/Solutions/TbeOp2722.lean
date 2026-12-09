/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.Spaces.SequentialFan

/-!
# TBE-OP-2722: the sequential fan is a Tychonoff `ℝ`-harmonic space that is not locally compact

On `C(S_ω, ℝ)` the compact-open, Isbell and greatest splitting topologies coincide
(F. Jordan, *Coincidence of function space topologies*, Topology Appl. 2009). We prove the chain
`tSplit ≤ tIsbell ≤ compactOpen ≤ tSplit` (Mathlib order: finer is smaller).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2722

open Set Filter Topology TopologyByExample TopologyByExample.SequentialFan
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open scoped OnePoint Uniformity

/-- The family of splitting topologies on `C(Y, ℝ)`, as in the problem statement. -/
def splitSet (Y : Type) [TopologicalSpace Y] : Set (TopologicalSpace C(Y, ℝ)) :=
  {t : TopologicalSpace C(Y, ℝ) |
        ∀ (X : Type) [TopologicalSpace X] (g : X × Y → ℝ) (hg : Continuous g),
          @Continuous X C(Y, ℝ) _ t
            (fun x => ⟨fun y => g (x, y),
              hg.comp ((continuous_const : Continuous fun _ : Y => x).prodMk continuous_id)⟩)}

/-- The Isbell subbasis, as in the problem statement. -/
def isbellSub (Y : Type) [TopologicalSpace Y] : Set (Set C(Y, ℝ)) :=
  {S : Set C(Y, ℝ) | ∃ (H : Set (Set Y)) (W : Set ℝ),
          (∀ U ∈ H, IsOpen U) ∧
          (∀ U ∈ H, ∀ V : Set Y, IsOpen V → U ⊆ V → V ∈ H) ∧
          (∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 ∈ H →
            ∃ ℱ : Finset (Set Y),
              (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ ⋃₀ (↑ℱ : Set (Set Y)) ∈ H) ∧
          IsOpen W ∧ S = {f : C(Y, ℝ) | {y : Y | f y ∈ W} ∈ H}}

section General

variable {Y : Type} [TopologicalSpace Y]

/-- The Isbell topology is finer than the compact-open topology. -/
theorem isbell_le_co :
    TopologicalSpace.generateFrom (isbellSub Y) ≤ ContinuousMap.compactOpen := by
  rw [ContinuousMap.compactOpen_eq]
  refine le_generateFrom ?_
  rintro _ ⟨K, hK, U, hU, rfl⟩
  apply TopologicalSpace.isOpen_generateFrom_of_mem
  refine ⟨{V | IsOpen V ∧ K ⊆ V}, U, fun V hV => hV.1,
    fun V hV W hW hVW => ⟨hW, hV.2.trans hVW⟩, ?_, hU, ?_⟩
  · intro 𝒰 h𝒰 hU𝒰
    obtain ⟨b, hb𝒰, hbfin, hcover⟩ :=
      hK.elim_finite_subcover_image (c := id) (b := 𝒰) h𝒰
        (by simpa [sUnion_eq_biUnion] using hU𝒰.2)
    refine ⟨hbfin.toFinset, by simpa using hb𝒰, ?_, ?_⟩
    · simp only [Finite.coe_toFinset]
      exact isOpen_sUnion fun V hV => h𝒰 V (hb𝒰 hV)
    · simpa [sUnion_eq_biUnion] using hcover
  · ext f
    simp only [mem_ofPred_eq, MapsTo]
    exact ⟨fun h => ⟨hU.preimage f.continuous, fun y hy => h hy⟩, fun h y hy => h.2 hy⟩

/-- The Isbell topology is a splitting topology. -/
theorem isbell_mem_split : TopologicalSpace.generateFrom (isbellSub Y) ∈ splitSet Y := by
  intro X _ g hg
  rw [continuous_generateFrom_iff]
  rintro _ ⟨H, W, hHo, hHup, hHc, hW, rfl⟩
  rw [isOpen_iff_mem_nhds]
  intro x0 hx0
  change {y | g (x0, y) ∈ W} ∈ H at hx0
  set 𝒰 : Set (Set Y) := {B | IsOpen B ∧ ∀ᶠ x in 𝓝 x0, ∀ y ∈ B, g (x, y) ∈ W} with h𝒰def
  have hU𝒰 : {y | g (x0, y) ∈ W} ⊆ ⋃₀ 𝒰 := by
    intro y hy
    have : g ⁻¹' W ∈ 𝓝 (x0, y) := hg.continuousAt.preimage_mem_nhds (hW.mem_nhds hy)
    rw [nhds_prod_eq] at this
    obtain ⟨t1, ht1, t2, ht2, hsub⟩ := mem_prod_iff.1 this
    refine ⟨interior t2, ⟨isOpen_interior, ?_⟩, mem_interior_iff_mem_nhds.2 ht2⟩
    filter_upwards [ht1] with x hx y' hy'
    exact hsub ⟨hx, interior_subset hy'⟩
  have hopen : IsOpen (⋃₀ 𝒰) := isOpen_sUnion fun B hB => hB.1
  obtain ⟨ℱ, hℱ, hℱH⟩ := hHc 𝒰 (fun B hB => hB.1) (hHup _ hx0 _ hopen hU𝒰)
  have hev : ∀ᶠ x in 𝓝 x0, ∀ B ∈ ℱ, ∀ y ∈ B, g (x, y) ∈ W :=
    (eventually_all_finset ℱ).2 fun B hB => (hℱ hB).2
  filter_upwards [hev] with x hx
  refine hHup _ hℱH _ ?_ ?_
  · exact hW.preimage (hg.comp (Continuous.prodMk continuous_const continuous_id))
  · rintro y ⟨B, hB, hy⟩
    exact hx B hB y hy

end General

/-! ### The sequential fan -/

theorem initialSpines_mono {M N : ℕ} (h : M ≤ N) : initialSpines M ⊆ initialSpines N :=
  fun _ hx m n e => (hx m n e).trans_le h

/-- If `s` is not a compact-open neighbourhood of `f`, a sequence outside `s` converges to `f`. -/
theorem exists_seq {f : C(SequentialFan, ℝ)} {s : Set C(SequentialFan, ℝ)} (hs : s ∉ 𝓝 f) :
    ∃ F : ℕ → C(SequentialFan, ℝ), (∀ N, F N ∉ s) ∧ Tendsto F atTop (𝓝 f) := by
  have hV : ∀ N : ℕ, ∃ h, h ∉ s ∧
      ∀ y ∈ initialSpines N, dist (f y) (h y) < 1 / ((N : ℝ) + 1) := by
    intro N
    by_contra! hcon
    apply hs
    have hmem : {fg : C(SequentialFan, ℝ) × C(SequentialFan, ℝ) | ∀ y ∈ initialSpines N,
        (fg.1 y, fg.2 y) ∈ {p : ℝ × ℝ | dist p.1 p.2 < 1 / ((N : ℝ) + 1)}} ∈
          𝓤 C(SequentialFan, ℝ) :=
      (ContinuousMap.hasBasis_compactConvergenceUniformity (α := SequentialFan)
        (β := ℝ)).mem_of_mem
        (i := (initialSpines N, {p : ℝ × ℝ | dist p.1 p.2 < 1 / ((N : ℝ) + 1)}))
        ⟨isCompact_initialSpines N, Metric.dist_mem_uniformity (by positivity)⟩
    filter_upwards [SetRel.ball_mem_nhds f hmem] with h hh
    by_contra hns
    obtain ⟨y, hy, hle⟩ := hcon h hns
    exact absurd (hh y hy) (not_lt.2 (by simpa [dist_comm] using hle))
  choose F hFs hF using hV
  refine ⟨F, hFs, ?_⟩
  rw [ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn]
  intro K hK
  obtain ⟨M, hKM⟩ := exists_spine_bound_of_isCompact hK
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  obtain ⟨N0, hN0⟩ := exists_nat_one_div_lt hε
  filter_upwards [eventually_ge_atTop (max M N0)] with N hN y hy
  calc dist (f y) (F N y) < 1 / ((N : ℝ) + 1) :=
        hF N y (initialSpines_mono (le_of_max_le_left hN) (hKM hy))
    _ ≤ 1 / ((N0 : ℝ) + 1) := by
        gcongr
        exact_mod_cast le_of_max_le_right hN
    _ < ε := hN0

/-- The map `OnePoint ℕ → C(S_ω, ℝ)` sending `N` to `F N` and `∞` to `f`. -/
def seqMap (F : ℕ → C(SequentialFan, ℝ)) (f : C(SequentialFan, ℝ)) :
    OnePoint ℕ → C(SequentialFan, ℝ) :=
  fun x => Option.elim x f F

@[simp] theorem seqMap_coe (F : ℕ → C(SequentialFan, ℝ)) (f : C(SequentialFan, ℝ)) (N : ℕ) :
    seqMap F f (N : OnePoint ℕ) = F N := rfl

@[simp] theorem seqMap_infty (F : ℕ → C(SequentialFan, ℝ)) (f : C(SequentialFan, ℝ)) :
    seqMap F f (∞ : OnePoint ℕ) = f := rfl

theorem continuous_seqMap {F : ℕ → C(SequentialFan, ℝ)} {f : C(SequentialFan, ℝ)}
    (hF : Tendsto F atTop (𝓝 f)) : Continuous (seqMap F f) := by
  rw [OnePoint.continuous_iff_from_discrete]
  simpa [Nat.cofinite_eq_atTop] using hF

/-- The neighbourhoods of `∞` in `OnePoint ℕ` contain a tail. -/
theorem mem_nhds_infty_of {M0 : ℕ} :
    {x : OnePoint ℕ | ∀ N : ℕ, x = (N : OnePoint ℕ) → M0 ≤ N} ∈ 𝓝 (∞ : OnePoint ℕ) := by
  rw [OnePoint.nhds_infty_eq, mem_sup, mem_map, mem_pure]
  refine ⟨?_, fun N h => absurd h.symm (OnePoint.coe_ne_infty N)⟩
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
  filter_upwards [eventually_ge_atTop M0] with N hN N' hN'
  rw [OnePoint.coe_eq_coe] at hN'
  exact hN' ▸ hN

/-- The key continuity: `(x, y) ↦ seqMap F f x y` is continuous on `OnePoint ℕ × S_ω`. -/
theorem continuous_g {F : ℕ → C(SequentialFan, ℝ)} {f : C(SequentialFan, ℝ)}
    (hF : Tendsto F atTop (𝓝 f)) :
    Continuous (fun p : OnePoint ℕ × SequentialFan => seqMap F f p.1 p.2) := by
  have hc := continuous_seqMap hF
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  induction x using OnePoint.rec with
  | infty =>
    rcases eq_vertex_or_exists_pt y with rfl | ⟨m, n, rfl⟩
    · -- the main case
      rw [ContinuousAt, Metric.tendsto_nhds]
      intro ε hε
      have hε3 : 0 < ε / 3 := by positivity
      have hv : Tendsto (fun N => F N vertex) atTop (𝓝 (f vertex)) :=
        ((continuous_eval_const vertex).tendsto f).comp hF
      obtain ⟨M0, hM0⟩ := eventually_atTop.1 (Metric.tendsto_nhds.1 hv _ hε3)
      have hA := mem_nhds_infty_of (M0 := M0)
      set A := {x : OnePoint ℕ | ∀ N : ℕ, x = (N : OnePoint ℕ) → M0 ≤ N}
      set B := {y : SequentialFan | ∀ x ∈ A, dist (seqMap F f x y) (f vertex) < ε}
      have hB : B ∈ 𝓝 vertex := by
        rw [nhds_vertex, mem_sup, mem_pure, mem_spineFilter]
        refine ⟨?_, fun m => ?_⟩
        · intro x hx
          induction x using OnePoint.rec with
          | infty => simpa using hε
          | coe N =>
            have := hM0 N (hx N rfl)
            simp only [seqMap_coe]
            linarith
        · rw [← eventually_cofinite, Nat.cofinite_eq_atTop]
          have hunif := (ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn.1 hF
            _ (isCompact_initialSpines (m + 1)))
          rw [Metric.tendstoUniformlyOn_iff] at hunif
          obtain ⟨Nm, hNm⟩ := eventually_atTop.1 (hunif _ hε3)
          have hpt := tendsto_pt_vertex m (u := id) Function.injective_id
          have hfm : ∀ᶠ n in atTop, dist (f (pt m n)) (f vertex) < ε / 3 :=
            Metric.tendsto_nhds.1 ((f.continuous.tendsto vertex).comp hpt) _ hε3
          have hFm : ∀ᶠ n in atTop, ∀ N ∈ Finset.range Nm,
              dist (F N (pt m n)) (F N vertex) < ε / 3 :=
            (eventually_all_finset _).2 fun N _ =>
              Metric.tendsto_nhds.1 (((F N).continuous.tendsto vertex).comp hpt) _ hε3
          filter_upwards [hfm, hFm] with n h1 h2
          intro x hx
          induction x using OnePoint.rec with
          | infty =>
            simp only [seqMap_infty]
            linarith
          | coe N =>
            simp only [seqMap_coe]
            have hN0 := hM0 N (hx N rfl)
            by_cases hN : N < Nm
            · have h3 := h2 N (Finset.mem_range.2 hN)
              calc dist (F N (pt m n)) (f vertex)
                  ≤ dist (F N (pt m n)) (F N vertex) + dist (F N vertex) (f vertex) :=
                    dist_triangle _ _ _
                _ < ε := by linarith
            · have h3 := hNm N (not_lt.1 hN) (pt m n)
                (pt_mem_initialSpines.2 (Nat.lt_succ_self m))
              rw [dist_comm] at h3
              calc dist (F N (pt m n)) (f vertex)
                  ≤ dist (F N (pt m n)) (f (pt m n)) + dist (f (pt m n)) (f vertex) :=
                    dist_triangle _ _ _
                _ < ε := by linarith
      filter_upwards [prod_mem_nhds hA hB] with p hp
      exact hp.2 p.1 hp.1
    · have hcont : ContinuousAt (fun x => seqMap F f x (pt m n)) ∞ :=
        ((continuous_eval_const (pt m n)).comp hc).continuousAt
      refine (hcont.comp continuousAt_fst).congr ?_
      filter_upwards [prod_mem_nhds univ_mem ((isOpen_singleton_pt m n).mem_nhds rfl)]
        with p hp
      rw [show p.2 = pt m n from hp.2]
      rfl
  | coe N =>
    have hopen : IsOpen ({(N : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      rw [← image_singleton]
      exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)
    refine ((F N).continuous.continuousAt.comp continuousAt_snd).congr ?_
    filter_upwards [prod_mem_nhds (hopen.mem_nhds rfl) univ_mem] with p hp
    rw [show p.1 = (N : OnePoint ℕ) from hp.1]
    rfl

/-- A set closed under limits of compact-open convergent sequences (from outside) is open. -/
theorem isOpen_co_of {s : Set C(SequentialFan, ℝ)}
    (h : ∀ (F : ℕ → C(SequentialFan, ℝ)) (f : C(SequentialFan, ℝ)),
      Tendsto F atTop (𝓝 f) → f ∈ s → ∃ N, F N ∈ s) : IsOpen s := by
  refine isOpen_iff_mem_nhds.2 fun f hf => ?_
  by_contra hns
  obtain ⟨F, hFs, hF⟩ := exists_seq hns
  obtain ⟨N, hN⟩ := h F f hF hf
  exact hFs N hN

/-- Every splitting topology on `C(S_ω, ℝ)` is coarser than the compact-open topology. -/
theorem co_le_of_split {t : TopologicalSpace C(SequentialFan, ℝ)}
    (ht : t ∈ splitSet SequentialFan) :
    (ContinuousMap.compactOpen : TopologicalSpace C(SequentialFan, ℝ)) ≤ t := by
  rw [TopologicalSpace.le_def]
  intro s hs
  refine isOpen_co_of fun F f hF hf => ?_
  have hφ := ht (OnePoint ℕ) _ (continuous_g hF)
  have hpre := continuous_def.1 hφ s hs
  have hev := OnePoint.tendsto_coe_infty.eventually (hpre.mem_nhds (x := ∞) hf)
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] at hev
  exact hev.exists

theorem not_locallyCompact : ¬ LocallyCompactSpace SequentialFan := by
  intro h
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (vertex : SequentialFan)
  obtain ⟨N, hN⟩ := exists_spine_bound_of_isCompact hKc
  rw [nhds_vertex, mem_sup] at hK
  have hfin := mem_spineFilter.1 hK.2 N
  exact Set.infinite_univ (hfin.subset fun n _ hn =>
    lt_irrefl N (pt_mem_initialSpines.1 (hN hn)))

/-- Verified resolution of TBE-OP-2722. -/
public theorem proved : TychonoffRHarmonicNotLocallyCompact := by
  refine ⟨SequentialFan, inferInstance, inferInstance, not_locallyCompact, ?_⟩
  intro tSplit tIsbell
  have h1 : tIsbell ≤ ContinuousMap.compactOpen := isbell_le_co
  have h2 : tSplit ≤ tIsbell := sInf_le isbell_mem_split
  have h3 : ContinuousMap.compactOpen ≤ tSplit := le_sInf fun t ht => co_le_of_split ht
  exact ⟨le_antisymm (h3.trans h2) h1, le_antisymm (h1.trans h3) h2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2722
