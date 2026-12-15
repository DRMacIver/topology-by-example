/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.HewittSequential
public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Instances.RatLemmas

/-!
# A simply connected KC-space whose square is not KC (TBE-OP-10030)

Let `X = ℚ × [0, 1)` and let `X*` be its one-point compactification.

* `X` is metrizable, so `X*` is a KC-space (one-point compactifications of sequential KC-spaces
  are KC).
* `X*` is contractible: the homotopy `H_t(q, s) = (q, 1 - (1 - s)(1 - t))` for `t < 1`, with
  `H_1 ≡ ∞` and `H_t(∞) = ∞`, is continuous, because a compact subset of `X` has its second
  coordinates bounded by some `M < 1` and `H_t(q, s)` lies in it only if `t, s ≤ M`. Hence `X*`
  is simply connected.
* `X*` is not Hausdorff, since `X` is not locally compact (`ℚ` is not). A compact space with KC
  square is Hausdorff, so `X*` does not have a KC square.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10030

/-- The half-open unit interval. -/
abbrev J : Type := Set.Ico (0 : ℝ) 1

/-- The base space `ℚ × [0, 1)`. -/
abbrev X : Type := ℚ × J

/-- The witness: the one-point compactification of `ℚ × [0, 1)`. -/
abbrev Space : Type := OnePoint X

/-- The deformation of the second coordinate: `1 - (1 - s)(1 - t)`. -/
def push (s t : ℝ) : ℝ := 1 - (1 - s) * (1 - t)

/-- The deformation stays in `[0, 1)` for `t < 1`. -/
theorem pushMem {s t : ℝ} (hs : s ∈ Ico (0 : ℝ) 1) (ht0 : 0 ≤ t) (ht : t < 1) :
    push s t ∈ Ico (0 : ℝ) 1 := by
  obtain ⟨hs0, hs1⟩ := hs
  simp only [push, mem_Ico]
  constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 hs1.le) (sub_nonneg.2 ht.le),
    mul_pos (sub_pos.2 hs1) (sub_pos.2 ht)]

/-- The contracting homotopy, as a function. -/
noncomputable def homotopyFun (z : unitInterval × Space) : Space :=
  z.2.elim ∞ fun x => if ht : (z.1 : ℝ) < 1 then
    (((x.1, ⟨push x.2 z.1, pushMem x.2.property (unitInterval.nonneg z.1) ht⟩) : X) : Space) else ∞

/-- The second coordinates of a compact subset of `X` are bounded below `1`. -/
theorem existsBound {K : Set X} (hK : IsCompact K) :
    ∃ M : ℝ, M < 1 ∧ ∀ x ∈ K, ((x.2 : ℝ)) ≤ M := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨0, one_pos, fun x hx => hx.elim⟩
  obtain ⟨x0, hx0, hmax⟩ := hK.exists_isMaxOn hne
    (continuous_subtypeVal.comp continuous_snd).continuousOn
  exact ⟨(x0.2 : ℝ), x0.2.property.2, fun x hx => hmax hx⟩

/-- A point of `X` whose image lies in `K` has both coordinates controlled. -/
theorem escape {K : Set X} {M : ℝ} (hM : ∀ x ∈ K, (x.2 : ℝ) ≤ M) (t : unitInterval) (x : X)
    (h : homotopyFun (t, (x : Space)) ∈ ((↑) : X → Space) '' K) :
    (t : ℝ) ≤ M ∧ (x.2 : ℝ) ≤ M ∧ x.1 ∈ Prod.fst '' K := by
  by_cases ht : (t : ℝ) < 1
  · have h' : (((x.1, ⟨push x.2 t, pushMem x.2.property (unitInterval.nonneg t) ht⟩) : X) : Space) ∈
        ((↑) : X → Space) '' K := by
      simpa [homotopyFun, ht] using h
    obtain ⟨y, hyK, hy⟩ := h'
    rw [OnePoint.coe_injective hy] at hyK
    have hb := hM _ hyK
    simp only [push] at hb
    obtain ⟨hs0, hs1⟩ := x.2.property
    have ht0 := unitInterval.nonneg t
    refine ⟨by nlinarith [mul_nonneg hs0 (sub_nonneg.2 ht.le)],
      by nlinarith [mul_nonneg ht0 (sub_nonneg.2 hs1.le)], ⟨_, hyK, rfl⟩⟩
  · simp [homotopyFun, ht] at h

/-- A point outside `coe '' K` lies in the basic neighbourhood of `∞` determined by `K`. -/
theorem memBasic {K : Set X} {w : Space} (hw : w ∉ ((↑) : X → Space) '' K) :
    w ∈ ((↑) : X → Space) '' Kᶜ ∪ {∞} := by
  induction w using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe x => exact Or.inl ⟨x, fun hx => hw ⟨x, hx, rfl⟩, rfl⟩

/-- The homotopy is continuous. -/
theorem continuousHomotopyFun : Continuous homotopyFun := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t0, p0⟩
  induction p0 using OnePoint.rec with
  | infty =>
    change Tendsto homotopyFun (𝓝 (t0, ∞)) (𝓝 ∞)
    unfold Tendsto
    rw [OnePoint.le_nhds_infty]
    intro K _ hKc
    rw [Filter.mem_map]
    obtain ⟨M, hM1, hM⟩ := existsBound hKc
    let L : Set J := {s | (s : ℝ) ≤ M}
    have hL : IsCompact L := by
      rw [Subtype.isCompact_iff]
      have : ((↑) : J → ℝ) '' L = Icc 0 M := by
        ext r
        constructor
        · rintro ⟨s, hs, rfl⟩
          exact ⟨s.property.1, hs⟩
        · intro hr
          exact ⟨⟨r, hr.1, lt_of_le_of_lt hr.2 hM1⟩, hr.2, rfl⟩
      rw [this]
      exact isCompact_Icc
    have hK' : IsCompact ((Prod.fst '' K) ×ˢ L) := (hKc.image continuous_fst).prod hL
    have hopen : IsOpen (((↑) : X → Space) '' ((Prod.fst '' K) ×ˢ L))ᶜ :=
      isOpen_compl_image_coe.2 ⟨hK'.isClosed, hK'⟩
    refine Filter.mem_of_superset (prod_mem_nhds univ_mem
      (hopen.mem_nhds infty_notMem_image_coe)) ?_
    rintro ⟨t, p⟩ ⟨-, hp⟩
    refine memBasic fun hmem => ?_
    induction p using OnePoint.rec with
    | infty => simp [homotopyFun] at hmem
    | coe x =>
      obtain ⟨-, hx2, hx1⟩ := escape hM t x hmem
      exact hp ⟨x, ⟨hx1, hx2⟩, rfl⟩
  | coe x0 =>
    by_cases ht0 : (t0 : ℝ) < 1
    · refine ((IsOpenEmbedding.id.prodMap isOpenEmbedding_coe).continuousAt_iff
        (g := homotopyFun) (x := (t0, x0))).1 ?_
      set c : ℝ := (1 + t0) / 2 with hc
      have hc1 : c < 1 := by rw [hc]; linarith
      have hcpos : 0 ≤ c := by rw [hc]; linarith [unitInterval.nonneg t0]
      let G : unitInterval × X → X := fun z =>
        (z.2.1, ⟨push z.2.2 (min (z.1 : ℝ) c), pushMem z.2.2.property
          (le_min (unitInterval.nonneg z.1) hcpos) (lt_of_le_of_lt (min_le_right _ _) hc1)⟩)
      have hG : Continuous G := by
        refine (continuous_fst.comp continuous_snd).prodMk (Continuous.subtype_mk ?_ _)
        exact (continuous_const.sub ((continuous_const.sub
          (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))).mul
          (continuous_const.sub ((continuous_subtypeVal.comp continuous_fst).min
            continuous_const))))
      refine ((continuous_coe.comp hG).continuousAt).congr ?_
      have hev : ∀ᶠ z : unitInterval × X in 𝓝 (t0, x0), (z.1 : ℝ) < c :=
        (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).mem_nhds
          (show (t0 : ℝ) < c by rw [hc]; linarith)
      filter_upwards [hev] with z hz
      have hz1 : (z.1 : ℝ) < 1 := hz.trans hc1
      change ((G z : X) : Space) = homotopyFun (z.1, (z.2 : Space))
      simp only [homotopyFun, OnePoint.elim_some, hz1, dite_true, G, min_eq_left hz.le]
    · change Tendsto homotopyFun (𝓝 (t0, (x0 : Space))) (𝓝 (homotopyFun (t0, (x0 : Space))))
      have hval : homotopyFun (t0, (x0 : Space)) = ∞ := by simp [homotopyFun, ht0]
      rw [hval]
      unfold Tendsto
      rw [OnePoint.le_nhds_infty]
      intro K _ hKc
      rw [Filter.mem_map]
      obtain ⟨M, hM1, hM⟩ := existsBound hKc
      have hopen : IsOpen {z : unitInterval × Space | M < (z.1 : ℝ)} :=
        isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)
      refine Filter.mem_of_superset (hopen.mem_nhds
        (show M < (t0 : ℝ) by push Not at ht0; linarith)) ?_
      rintro ⟨t, p⟩ hp
      refine memBasic fun hmem => ?_
      induction p using OnePoint.rec with
      | infty => simp [homotopyFun] at hmem
      | coe x =>
        have := (escape hM t x hmem).1
        exact absurd hp (not_lt.2 this)

/-- The contraction of the witness onto `∞`. -/
noncomputable def contraction :
    ContinuousMap.Homotopy (ContinuousMap.id Space) (ContinuousMap.const Space ∞) where
  toFun := homotopyFun
  continuous_toFun := continuousHomotopyFun
  map_zero_left x := by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe x =>
      simp only [homotopyFun, OnePoint.elim_some, Set.Icc.coe_zero, zero_lt_one, dite_true,
        ContinuousMap.id_apply]
      congr 1
      refine Prod.ext rfl (Subtype.ext ?_)
      simp [push]
  map_one_left x := by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe x => simp [homotopyFun]

/-- The witness is contractible. -/
theorem contractible : ContractibleSpace Space :=
  (contractible_iff_id_nullhomotopic Space).2 ⟨∞, ⟨contraction⟩⟩

/-- The witness is not Hausdorff. -/
theorem notT2 : ¬ T2Space Space := by
  intro hT2
  have : LocallyCompactSpace X := isOpenEmbedding_coe.locallyCompactSpace
  let x0 : X := (0, ⟨0, le_rfl, one_pos⟩)
  obtain ⟨N, hNc, hN⟩ := exists_compact_mem_nhds x0
  rw [nhds_prod_eq, mem_prod_iff] at hN
  obtain ⟨U, hU, V, hV, hUV⟩ := hN
  have hsub : U ⊆ Prod.fst '' N := fun q hq => ⟨(q, x0.2), hUV ⟨hq, mem_of_mem_nhds hV⟩, rfl⟩
  have hint : (0 : ℚ) ∈ interior (Prod.fst '' N) :=
    mem_interior_iff_mem_nhds.2 (Filter.mem_of_superset hU hsub)
  rw [Rat.interior_compact_eq_empty (hNc.image continuous_fst)] at hint
  exact hint

/-- TBE-OP-10030 has a positive answer. -/
theorem curated100Frontier10030 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10030 := by
  have hc := contractible
  have : KCSpace X := kcSpace_of_t2Space
  refine ⟨Space, inferInstance, kcSpace_onePoint_of_sequential, inferInstance, fun h => ?_⟩
  exact notT2 (t2Space_of_compactSpace_of_kcSquare (X := Space))

end TopologyByExample.OpenProblems.Solutions.TbeOp10030
