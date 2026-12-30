/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# A meagre pre-Hilbert space whose countable power fails to absorb a retract

Following Dobrowolski and Marciszewski, *Failure of the Factor Theorem for Borel pre-Hilbert
spaces*, §4, we use the subspace of sequences whose entries span a finite-dimensional rational
space. We construct a retraction by a distance cutoff. We apply Brouwer directly to the maps
obtained by conjugating changes of single coordinates of the retract.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace Metric
open TopologyByExample.WeakHilbert TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open scoped lp

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2723

private def E : Submodule ℝ H where
  carrier := {x | ∃ V : Submodule ℚ ℝ, FiniteDimensional ℚ V ∧ ∀ i, x i ∈ V}
  zero_mem' := ⟨⊥, inferInstance, fun _ ↦ Submodule.zero_mem _⟩
  add_mem' := by
    rintro x y ⟨V, hV, hv⟩ ⟨W, hW, hw⟩
    exact ⟨V ⊔ W, inferInstance, fun i ↦ Submodule.add_mem_sup (hv i) (hw i)⟩
  smul_mem' := by
    rintro c x ⟨V, hV, hv⟩
    exact ⟨V.map (LinearMap.mul ℚ ℝ c), inferInstance, fun i ↦ ⟨_, hv i, rfl⟩⟩

private def ev (i : ℕ) : H →L[ℝ] ℝ := lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i

private def axis (i : ℕ) : E :=
  ⟨lp.single 2 i 1, ℚ ∙ (1 : ℝ), inferInstance, fun j ↦ by
    rw [lp.single_apply, Pi.single_apply]
    split
    · exact Submodule.mem_span_singleton_self _
    · exact Submodule.zero_mem _⟩

private theorem axis_apply (i j : ℕ) :
    ev j (axis i) = if j = i then 1 else 0 := by
  exact (lp.single_apply (E := fun _ : ℕ ↦ ℝ) 2 i 1 j).trans (Pi.single_apply _ _ _)

private theorem rank_bound {x : H} {V : Submodule ℚ ℝ} [FiniteDimensional ℚ V]
    (hx : ∀ i, x i ∈ V) {n : ℕ} (s : Fin n → ℕ)
    (hi : LinearIndependent ℚ (fun i ↦ x (s i))) : n ≤ Module.finrank ℚ V := by
  have h : LinearIndependent ℚ (fun i : Fin n ↦ (⟨x (s i), hx _⟩ : V)) :=
    .of_comp V.subtype hi
  simpa using h.fintype_card_le_finrank

private def rel {n : ℕ} (a : Fin n → ℚ) : E →L[ℝ] ℝ :=
  ∑ i, (a i : ℝ) • (ev i.val).comp E.subtypeL

private theorem meagre : IsMeagre (univ : Set E) := by
  let K (n : ℕ) (a : {a : Fin n → ℚ // ∃ i, a i ≠ 0}) := (rel a.val).ker
  have hm (n : ℕ) (a : {a : Fin n → ℚ // ∃ i, a i ≠ 0}) : IsMeagre (K n a : Set E) := by
    apply IsNowhereDense.isMeagre
    unfold IsNowhereDense
    rw [((rel a.val).isClosed_ker).closure_eq]
    by_contra h
    have ht := (K n a).eq_top_of_nonempty_interior' (ne_empty_iff_nonempty.mp h)
    obtain ⟨i, hi⟩ := a.property
    have he : rel a.val (axis i.val) = 0 := by
      change axis i.val ∈ K n a
      rw [ht]
      exact Submodule.mem_top
    simp [rel, axis_apply, Fin.val_inj, hi] at he
  apply (isMeagre_iUnion fun n ↦ isMeagre_iUnion (hm n)).mono
  rintro ⟨x, V, hV, hx⟩ -
  let n := Module.finrank ℚ V + 1
  have hn : ¬LinearIndependent ℚ (fun i : Fin n ↦ x i.val) :=
    fun h ↦ (Nat.not_succ_le_self _) (rank_bound hx Fin.val h)
  obtain ⟨a, ha, ha'⟩ := Fintype.not_linearIndependent_iff.mp hn
  refine mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨⟨a, ha'⟩, ?_⟩⟩
  change rel a ⟨x, _⟩ = 0
  simp only [rel, sum_apply, smul_apply, smul_eq_mul]
  change ∑ i, (a i : ℝ) * x i.val = 0
  simpa only [Rat.smul_def] using ha

private abbrev Q := ℕ → unitInterval
private abbrev X := {t : Q // ∀ᶠ i in atTop, t i = 0}

private theorem rows :
    ∃ b : ℕ → E, (∀ n, ‖b n‖ ≤ (1 / 2 : ℝ) ^ n) ∧
      (∀ n, LinearIndependent ℚ (fun i : Fin (n + 1) ↦ ev (Nat.pair n i.val) (b n))) ∧
      ∀ n m k, n ≠ m → ev (Nat.pair m k) (b n) = 0 := by
  have h (n : ℕ) : ∃ f : Fin (n + 1) → ℝ, LinearIndependent ℚ f :=
    exists_linearIndependent_of_le_rank (by rw [Real.rank_rat_real]; exact
      (Cardinal.natCast_lt_aleph0.trans Cardinal.aleph0_lt_continuum).le)
  choose f hf using h
  let a (n : ℕ) := ∑ i, f n i • axis (Nat.pair n i.val)
  let c (n : ℕ) := (1 / 2 : ℝ) ^ n / (‖a n‖ + 1)
  have hc (n : ℕ) : 0 < c n := by unfold c; positivity
  refine ⟨fun n ↦ c n • a n, ?_, ?_, ?_⟩
  · intro n
    rw [norm_smul, Real.norm_of_nonneg (hc n).le]
    unfold c
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  · intro n
    have he (j : Fin (n + 1)) : ev (Nat.pair n j.val) ((c n • a n : E) : H) = c n * f n j := by
      simp [a, map_sum, axis_apply, Nat.pair_eq_pair, Fin.val_inj]
    simp_rw [he]
    exact (hf n).map' (LinearMap.mul ℚ ℝ (c n))
      (LinearMap.ker_eq_bot.mpr (mul_right_injective₀ (hc n).ne'))
  · intro n m k hnm
    simp [a, map_sum, axis_apply, Nat.pair_eq_pair, Ne.symm hnm]

private theorem cube_code :
    ∃ (F : Q → H) (D : ℕ → H → ℝ), Continuous F ∧ (∀ n, Continuous (D n)) ∧
      (∀ t n, D n (F t) = t n) ∧ ∀ t, F t ∈ E ↔ ∀ᶠ i in atTop, t i = 0 := by
  obtain ⟨b, hb, hi, hd⟩ := rows
  let g (n : ℕ) (t : Q) := (t n : ℝ) • (b n : H)
  have hg (n : ℕ) (t : Q) : ‖g n t‖ ≤ (1 / 2 : ℝ) ^ n := by
    unfold g
    rw [norm_smul, Real.norm_of_nonneg (t n).property.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) (t n).property.2).trans (hb n)
  have hs := summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  let F (t : Q) : H := ∑' n, g n t
  have hF : Continuous F := continuous_tsum (f := g)
    (fun n ↦ by unfold g; fun_prop) hs hg
  have hev (t : Q) (n k : ℕ) :
      ev (Nat.pair n k) (F t) = (t n : ℝ) * ev (Nat.pair n k) (b n) := by
    unfold F
    rw [ContinuousLinearMap.map_tsum _
      (Summable.of_norm_bounded hs (fun j ↦ hg j t)), tsum_eq_single n]
    · exact map_smul (ev _) _ _
    · intro m hmn
      simp [g, hd m n k hmn]
  let D (n : ℕ) (x : H) := ev (Nat.pair n 0) x / ev (Nat.pair n 0) (b n)
  refine ⟨F, D, hF, fun n ↦ (ev _).continuous.div_const _, ?_, fun t ↦ ⟨?_, ?_⟩⟩
  · intro t n
    unfold D
    rw [hev]
    exact mul_div_cancel_right₀ _ ((hi n).ne_zero 0)
  · rintro ⟨V, hV, hx⟩
    filter_upwards [eventually_ge_atTop (Module.finrank ℚ V)] with n hn
    by_contra h
    have ht : (t n : ℝ) ≠ 0 := fun h' ↦ h (Subtype.ext h')
    apply (Nat.not_succ_le_self n)
    apply le_trans _ hn
    apply rank_bound hx (fun i : Fin (n + 1) ↦ Nat.pair n i.val)
    change LinearIndependent ℚ (fun i : Fin (n + 1) ↦ ev (Nat.pair n i.val) (F t))
    simp_rw [hev]
    exact (hi n).map' (LinearMap.mul ℚ ℝ (t n : ℝ))
      (LinearMap.ker_eq_bot.mpr (mul_right_injective₀ ht))
  · intro h
    obtain ⟨N, hN⟩ := eventually_atTop.1 h
    unfold F
    rw [tsum_eq_sum (s := Finset.range N)]
    · exact E.sum_mem (fun n _ ↦ E.smul_mem _ (b n).property)
    · intro n hn
      simp [g, hN n (Nat.le_of_not_gt (mt Finset.mem_range.mpr hn))]

private theorem retract :
    ∃ (i : X → E) (r : E → X), IsEmbedding i ∧ Continuous r ∧ LeftInverse r i := by
  obtain ⟨F, D, hF, hD, hd, he⟩ := cube_code
  let i (t : X) : E := ⟨F t, (he _).mpr t.property⟩
  let R (x : H) (n : ℕ) := projIcc (0 : ℝ) 1 zero_le_one
    (min (D n x) (1 - (n : ℝ) * infDist (x : H) (range F)))
  have hR : Continuous R := continuous_pi fun n ↦ continuous_projIcc.comp
    ((hD n).min (continuous_const.sub
      (continuous_const.mul (continuous_infDist_pt (range F)))))
  have hRF (t : Q) : R (F t) = t := by
    funext n
    apply Subtype.ext
    simp [R, hd, infDist_zero_of_mem (mem_range_self t : F t ∈ range F),
      min_eq_left (t n).property.2]
  have hr (x : E) : ∀ᶠ n in atTop, R x n = 0 := by
    by_cases hx : (x : H) ∈ range F
    · obtain ⟨t, ht⟩ := hx
      rw [← ht, hRF]
      exact (he t).mp (ht.symm ▸ x.property)
    have hp := ((isCompact_range hF).isClosed.notMem_iff_infDist_pos
      (range_nonempty F)).1 hx
    filter_upwards [tendsto_natCast_atTop_atTop.eventually
      (eventually_ge_atTop (1 / infDist (x : H) (range F)))] with n hn
    have hh : 1 - (n : ℝ) * infDist (x : H) (range F) ≤ 0 :=
      sub_nonpos.mpr ((div_le_iff₀ hp).mp hn)
    apply Subtype.ext
    unfold R
    rw [coe_projIcc, max_eq_left ((min_le_right _ _).trans ((min_le_right _ _).trans hh))]
    rfl
  let r (x : E) : X := ⟨R x, hr x⟩
  have hrc : Continuous r := (hR.comp continuous_subtypeVal).subtype_mk hr
  have hic : Continuous i := (hF.comp continuous_subtypeVal).subtype_mk _
  have hri : LeftInverse r i := fun t ↦ Subtype.ext (hRF t)
  exact ⟨i, r, IsEmbedding.of_leftInverse hri hrc hic, hrc, hri⟩

private abbrev Y := ℕ → E
private abbrev Z := ℕ → H

private def put (x : Y) : Z := fun i ↦ x i

private theorem emb : IsEmbedding put :=
  IsEmbedding.piMap (A := fun _ : ℕ ↦ E) (B := fun _ ↦ H)
    (f := fun _ ↦ Subtype.val) (fun _ ↦ IsEmbedding.subtypeVal)

private def entry (n : ℕ) : Y →L[ℝ] ℝ :=
  ((ev n.unpair.2).comp E.subtypeL).comp (ContinuousLinearMap.proj n.unpair.1)

private def dir (n : ℕ) : Y := Pi.single n.unpair.1 (axis n.unpair.2)

private theorem entry_dir (n m : ℕ) :
    entry n (dir m) = if n = m then 1 else 0 := by
  change ev n.unpair.2 ((dir m n.unpair.1 : E) : H) = _
  have e : n = m ↔ n.unpair.1 = m.unpair.1 ∧ n.unpair.2 = m.unpair.2 :=
    Nat.pairEquiv.symm.injective.eq_iff.symm.trans Prod.ext_iff
  by_cases h : n.unpair.1 = m.unpair.1 <;> simp [dir, e, h, axis_apply]

private def reset (n : ℕ) (x : X) : X :=
  ⟨update x.val n 1, by
    filter_upwards [x.property, eventually_gt_atTop n] with k hk hn
    rw [update_of_ne hn.ne', hk]⟩

private theorem reset_cont (n : ℕ) : Continuous (reset n) :=
  ((continuous_update n).comp (continuous_subtypeVal.prodMk continuous_const)).subtype_mk _

private theorem reset_lim {u : ℕ → X} {x : X} {φ : ℕ → ℕ}
    (hu : Tendsto u atTop (𝓝 x)) (hφ : Tendsto φ atTop atTop) :
    Tendsto (fun k ↦ reset (φ k) (u k)) atTop (𝓝 x) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds] at hu ⊢
  intro i
  apply (hu i).congr'
  filter_upwards [hφ.eventually (eventually_gt_atTop i)] with k hk
  exact (update_of_ne hk.ne _ _).symm

private def move (e : (X × Y) ≃ₜ Y) (n : ℕ) (x : Y) : Y :=
  e (reset n (e.symm x).1, (e.symm x).2)

private theorem move_cont (e : (X × Y) ≃ₜ Y) (n : ℕ) : Continuous (move e n) :=
  e.continuous.comp (((reset_cont n).comp e.symm.continuous.fst).prodMk e.symm.continuous.snd)

private theorem move_lim (e : (X × Y) ≃ₜ Y) {u : ℕ → Y} {x : Y} {φ : ℕ → ℕ}
    (hu : Tendsto u atTop (𝓝 x)) (hφ : Tendsto φ atTop atTop) :
    Tendsto (fun k ↦ move e (φ k) (u k)) atTop (𝓝 x) := by
  have he := e.symm.continuous.continuousAt.tendsto.comp hu
  have ht := (reset_lim (continuous_fst.continuousAt.tendsto.comp he) hφ).prodMk_nhds
    (continuous_snd.continuousAt.tendsto.comp he)
  simpa only [Prod.mk.eta, Homeomorph.apply_symm_apply] using!
    e.continuous.continuousAt.tendsto.comp ht

private abbrev Cube (n : ℕ) := Fin n → unitInterval

private def center (n : ℕ) : Cube n := fun _ ↦ ⟨1 / 2, by constructor <;> norm_num⟩

private def patch {n : ℕ} (x : Y) (t : Cube n) : Y :=
  x + ∑ i, ((t i : ℝ) - 1 / 2) • dir i.val

private theorem patch_cont (n : ℕ) (x : Y) : Continuous (patch (n := n) x) := by
  unfold patch
  fun_prop

private theorem patch_center (n : ℕ) (x : Y) : patch x (center n) = x := by
  simp [patch, center]

private theorem patch_entry {n : ℕ} (x : Y) (t : Cube n) (i : Fin n) :
    entry i.val (patch x t) = entry i.val x + ((t i : ℝ) - 1 / 2) := by
  simp [patch, map_sum, entry_dir, Fin.val_inj]

/-- Prescribing finitely many coordinates does not prevent escaping any given tail condition. -/
private theorem escape (e : (X × Y) ≃ₜ Y) (n : ℕ) (x : Y) {U : Set Y} (hU : U ∈ 𝓝 x) :
    ∃ y ∈ U, (∀ i < n, entry i y = entry i x) ∧ ∃ m ≥ n, (e.symm y).1.val m ≠ 0 := by
  let d (m : ℕ) (t : Cube n) (i : Fin n) : ℝ :=
    1 / 2 + entry i.val (patch x t) - entry i.val (move e m (patch x t))
  let G (m : ℕ) (t : Cube n) (i : Fin n) :=
    projIcc (0 : ℝ) 1 zero_le_one (d m t i)
  have hc (m : ℕ) : Continuous (G m) :=
    continuous_pi fun i ↦ continuous_projIcc.comp ((continuous_const.add
      ((entry i.val).continuous.comp (patch_cont n x))).sub
        ((entry i.val).continuous.comp ((move_cont e m).comp (patch_cont n x))))
  choose t ht using fun m ↦ (PolishSpaces.fixedPointProperty_fin_unitInterval n).out (G m) (hc m)
  obtain ⟨a, φ, hφ, ha⟩ := CompactSpace.tendsto_subseq t
  have hp := (patch_cont n x).continuousAt.tendsto.comp ha
  have hm := move_lim e hp hφ.tendsto_atTop
  have hd (i : Fin n) : Tendsto (fun k ↦ d (φ k) (t (φ k)) i) atTop (𝓝 (1 / 2)) := by
    have hv := (entry i.val).continuous
    have he := ((tendsto_const_nhds (x := (1/2 : ℝ))).add
      (hv.continuousAt.tendsto.comp hp)).sub (hv.continuousAt.tendsto.comp hm)
    simpa only [add_sub_cancel_right] using! he
  have ha0 : a = center n := by
    funext i
    have hv := (continuous_apply i).continuousAt.tendsto.comp ha
    have hq : Tendsto (fun k ↦ G (φ k) (t (φ k)) i) atTop (𝓝 (center n i)) := by
      have hc' : Continuous (projIcc (0 : ℝ) 1 zero_le_one) := continuous_projIcc
      rw [← projIcc_val zero_le_one (center n i)]
      exact hc'.continuousAt.tendsto.comp (hd i)
    exact tendsto_nhds_unique hv (hq.congr' (Eventually.of_forall fun k ↦ congrFun (ht _) i))
  rw [ha0, patch_center] at hm
  have he : ∀ᶠ k in atTop, ∀ i, d (φ k) (t (φ k)) i ∈ Icc (0 : ℝ) 1 :=
    eventually_all.2 fun i ↦ (hd i).eventually (Icc_mem_nhds (by norm_num) (by norm_num))
  obtain ⟨k, hk, hu, hk'⟩ := (he.and ((hm.eventually hU).and
    (hφ.tendsto_atTop.eventually (eventually_ge_atTop n)))).exists
  refine ⟨move e (φ k) (patch x (t (φ k))), hu, ?_, φ k, hk', ?_⟩
  · intro j hj
    let i : Fin n := ⟨j, hj⟩
    have h : projIcc (0 : ℝ) 1 zero_le_one (d (φ k) (t (φ k)) i) = t (φ k) i :=
      congrFun (ht (φ k)) i
    rw [projIcc_of_mem _ (hk i)] at h
    have hd' : d (φ k) (t (φ k)) i = (t (φ k) i : ℝ) := congrArg Subtype.val h
    unfold d at hd'
    rw [patch_entry x _ i] at hd'
    change entry i.val _ = entry i.val _
    linarith
  · simp [move, reset]

private def escaped (e : (X × Y) ≃ₜ Y) (n : ℕ) : Set Y :=
  {y | ∃ m ≥ n, (e.symm y).1.val m ≠ 0}

private theorem escaped_open (e : (X × Y) ≃ₜ Y) (n : ℕ) : IsOpen (escaped e n) := by
  apply isOpen_iff_mem_nhds.2
  rintro x ⟨m, hm, hx⟩
  have hc := (continuous_apply m).comp
    (continuous_subtypeVal.comp e.symm.continuous.fst)
  filter_upwards [(isOpen_ne_fun hc (continuous_const (y := (0 : unitInterval)))).mem_nhds hx]
    with y hy
  exact ⟨m, hm, hy⟩

private theorem step (e : (X × Y) ≃ₜ Y) (n : ℕ) (x : Y) {U : Set Y} (ho : IsOpen U)
    (hx : x ∈ U) :
    ∃ y ∈ U ∩ escaped e n, (∀ i < n, entry i y = entry i x) ∧ ∃ q : ℚ, entry n y = q := by
  obtain ⟨z, hz, hzx, hze⟩ := escape e n x (ho.mem_nhds hx)
  let F (a : ℝ) := z + (a - entry n z) • dir n
  have hc : Continuous F := by unfold F; fun_prop
  have hf : F (entry n z) = z := by simp [F]
  have hu := (ho.inter (escaped_open e n)).preimage hc
  obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open hu
    ⟨entry n z, show F _ ∈ U ∩ escaped e n by rw [hf]; exact ⟨hz, hze⟩⟩
  refine ⟨F q, hq, fun i hi ↦ ?_, q, ?_⟩
  · simp [F, entry_dir, hi.ne, hzx i hi]
  · simp [F, entry_dir]

private theorem limit_in_range (u : ℕ → Y) (z : Z) (hz : Tendsto (put ∘ u) atTop (𝓝 z))
    (h : ∀ n, (∀ i < n, entry i (u (n + 1)) = entry i (u n)) ∧
      ∃ q : ℚ, entry n (u (n + 1)) = q) : z ∈ range put := by
  have ha (n : ℕ) : ∃ q : ℚ, ev n.unpair.2 (z n.unpair.1) = q := by
    obtain ⟨q, hq⟩ := (h n).2
    refine ⟨q, tendsto_nhds_unique ((ev _).continuous.continuousAt.tendsto.comp
      (tendsto_pi_nhds.mp hz n.unpair.1)) (tendsto_const_nhds.congr' ?_)⟩
    filter_upwards [eventually_ge_atTop (n + 1)] with k hk
    change (q : ℝ) = entry n (u k)
    induction k, hk using Nat.le_induction with
    | base => exact hq.symm
    | succ k hk ih => exact ih.trans ((h k).1 n hk).symm
  have he (i : ℕ) : z i ∈ E := by
    refine ⟨ℚ ∙ (1 : ℝ), inferInstance, fun j ↦ ?_⟩
    obtain ⟨q, hq⟩ := ha (Nat.pair i j)
    rw [Nat.unpair_pair] at hq
    change ev j (z i) ∈ ℚ ∙ (1 : ℝ)
    rw [hq]
    exact Submodule.mem_span_singleton.mpr ⟨q, by simp [Rat.smul_def]⟩
  exact ⟨fun i ↦ ⟨z i, he i⟩, rfl⟩

private theorem no_absorption (e : (X × Y) ≃ₜ Y) : False := by
  let _ := upgradeIsCompletelyMetrizable Z
  let _ : UniformSpace Z := PseudoMetricSpace.toUniformSpace
  let S := Y × {r : ℝ // 0 < r}
  let B (s : S) := closedBall (put s.1) s.2.val
  have hstep (n : ℕ) (s : S) : ∃ t : S,
      B t ⊆ B s ∧ put ⁻¹' B t ⊆ escaped e n ∧
      dist (put s.1) (put t.1) ≤ (1/2 : ℝ)^n ∧
      (∀ i < n, entry i t.1 = entry i s.1) ∧ ∃ q : ℚ, entry n t.1 = q := by
    let δ := min s.2.val ((1/2 : ℝ)^n)
    have hδ : 0 < δ := lt_min s.2.property (by positivity)
    obtain ⟨y, ⟨hy, hye⟩, hi⟩ := step e n s.1
      ((isOpen_ball (x := put s.1) (ε := δ)).preimage emb.continuous) (mem_ball_self hδ)
    have he := (escaped_open e n).mem_nhds hye
    rw [emb.isInducing.nhds_eq_comap] at he
    obtain ⟨V, hV, hVe⟩ := mem_comap.mp he
    have hb := isOpen_ball.mem_nhds (show put y ∈ ball (put s.1) δ from hy)
    obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp (inter_mem hV hb)
    refine ⟨(y, ⟨r, hr⟩), ?_, ?_, ?_, hi⟩
    · exact fun z hz ↦ (mem_ball.mp (hsub hz).2).le.trans (min_le_left _ _)
    · exact fun z hz ↦ hVe (hsub hz).1
    · rw [dist_comm]
      exact (mem_ball.mp hy).le.trans (min_le_right _ _)
  choose next hnext using hstep
  let s : ℕ → S := Nat.rec (motive := fun _ ↦ S) (0, ⟨1, one_pos⟩) next
  let u (n : ℕ) := (s n).1
  have hn : Antitone (B ∘ s) := antitone_nat_of_succ_le fun n ↦ (hnext n (s n)).1
  have hC : CauchySeq (put ∘ u) := by
    apply cauchySeq_of_le_geometric (1/2 : ℝ) 1 (by norm_num)
    intro n
    rw [one_mul]
    exact (hnext n (s n)).2.2.1
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete hC
  obtain ⟨y, rfl⟩ := limit_in_range u z hz (fun n ↦ (hnext n (s n)).2.2.2)
  obtain ⟨n, hn0⟩ := eventually_atTop.mp (e.symm y).1.property
  have hmem : put y ∈ B (s (n + 1)) := by
    apply isClosed_closedBall.mem_of_tendsto hz
    filter_upwards [eventually_ge_atTop (n + 1)] with k hk
    exact hn hk (mem_closedBall_self (s k).2.property.le)
  obtain ⟨m, hm, hne⟩ := (hnext n (s n)).2.1 (show y ∈ put ⁻¹' B (s (n + 1)) from hmem)
  exact hne (hn0 m hm)

/-- Countable powers of first-category pre-Hilbert spaces need not absorb their retracts. -/
public theorem disproved :
    ¬ DobrowolskiMogilskiFirstCategoryPreHilbertRetractCountablePower := by
  intro h
  obtain ⟨i, r, hi, hr, hri⟩ := retract
  obtain ⟨e⟩ := h (E : Set H) ⟨E.zero_mem, fun _ hx _ hy ↦ E.add_mem hx hy,
    fun c _ hx ↦ E.smul_mem c hx⟩ meagre X i r hi hr hri
  exact no_absorption e

end TopologyByExample.OpenProblems.Resolved.TbeOp2723
