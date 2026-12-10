/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.LpPerm
public import TopologyByExample.OpenProblems.Solutions.TbeOp2409.IsoGroup

/-!
# The isometry action on the sphere of `ℓ⁴` is not equinormal

Megrelishvili asks (Pearl (ed.), *Open Problems in Topology II* (2007), Ch. 43, Question 3.5,
p. 425) whether, for `1 < p < ∞` with `p ≠ 2`, the action of the linear isometry group
`Is(ℓ^p)`, with the strong operator topology, on the unit sphere `S` of `ℓ^p` is `G`-normal:
whether any two closed `π`-disjoint subsets of `S` are separated by a bounded continuous
right-uniformly continuous function. We show that it is not for `p = 4`, which gives a negative
answer to the question as posed for the whole range; other exponents are not addressed.

The witness is real `ℓ⁴(ℕ)` with its group of linear isometries. The identity
`(a + b)⁴ + (a - b)⁴ - 2 a⁴ - 2 b⁴ = 12 a² b²` gives
`‖x + y‖⁴ + ‖x - y‖⁴ - 2 ‖x‖⁴ - 2 ‖y‖⁴ = 12 ∑ xᵢ² yᵢ²`, so linear isometries preserve disjointness
of supports. A basis vector `e k` is not a sum of two nonzero disjointly supported vectors,
whereas `b n = w n / ‖w n‖` with `w n = e (2n) + e (2n + 1) / (n + 1)` is. Hence no isometry
maps a point of `A = {e (2n)}` into `B = {b n}`, and these closed (uniformly discrete) subsets
of `S` are `π`-disjoint. If `f` separated them, choose a neighbourhood `W` of the identity on
which `f` moves by less than `1 / 4`; the transpositions of coordinates `2i ↔ 2j` tend to the
identity, so some `N` has these transpositions in `W` for `i, j ≥ N`. Transposing `2N ↔ 2n`
sends `b n` to points of `S` with `f > 3 / 4` that converge to `e (2N)`, where `f = 0`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; it is carried out at `p = 4`, and other
exponents are not addressed. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open TopologyByExample.OpenProblems.Solutions.TbeOp2409

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4177

/-- The exponent `4` is at least `1`. -/
local instance fact_one_le_four : Fact (1 ≤ (4 : ENNReal)) := ⟨by norm_num⟩

/-- The real sequence space `ℓ⁴(ℕ)`. -/
abbrev E4 : Type := lp (fun _ : ℕ => ℝ) 4

/-- The fourth power of the `ℓ⁴` norm is the sum of the fourth powers of the coordinates. -/
theorem hasSum_pow_four (x : E4) : HasSum (fun i => x i ^ 4) (‖x‖ ^ 4) := by
  have h4 : (4 : ENNReal).toReal = ((4 : ℕ) : ℝ) := by norm_num
  have h := lp.hasSum_norm (p := 4) (by norm_num) x
  simp only [h4, Real.rpow_natCast, Real.norm_eq_abs] at h
  simpa only [Even.pow_abs ⟨2, rfl⟩] using h

/-- The quantity `‖x + y‖⁴ + ‖x - y‖⁴ - 2 ‖x‖⁴ - 2 ‖y‖⁴`. -/
noncomputable def psi (x y : E4) : ℝ :=
  ‖x + y‖ ^ 4 + ‖x - y‖ ^ 4 - 2 * ‖x‖ ^ 4 - 2 * ‖y‖ ^ 4

/-- `psi x y = 12 ∑ xᵢ² yᵢ²`. -/
theorem hasSum_psi (x y : E4) : HasSum (fun i => 12 * (x i ^ 2 * y i ^ 2)) (psi x y) := by
  have h := ((((hasSum_pow_four (x + y)).add (hasSum_pow_four (x - y))).sub
    ((hasSum_pow_four x).mul_left 2)).sub ((hasSum_pow_four y).mul_left 2))
  refine (h.congr_fun fun i => ?_)
  simp only [lp.coeFn_add, lp.coeFn_sub, Pi.add_apply, Pi.sub_apply]
  ring

/-- `psi x y` vanishes exactly when `x` and `y` have disjoint supports. -/
theorem psi_eq_zero_iff (x y : E4) : psi x y = 0 ↔ ∀ i, x i * y i = 0 := by
  constructor
  · intro h i
    have h0 := hasSum_psi x y
    rw [h, hasSum_zero_iff_of_nonneg fun i => by positivity] at h0
    have := congrFun h0 i
    simp only [Pi.zero_apply] at this
    have : (x i * y i) ^ 2 = 0 := by linarith [mul_pow (x i) (y i) 2]
    exact pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  · intro h
    refine (hasSum_psi x y).unique ?_
    convert hasSum_zero with i
    rw [← mul_pow, h i]; ring

/-- Linear isometries preserve `psi`. -/
theorem psi_map (T : E4 ≃ₗᵢ[ℝ] E4) (x y : E4) : psi (T x) (T y) = psi x y := by
  simp only [psi, ← map_add, ← map_sub, LinearIsometryEquiv.norm_map]

/-- The basis vector `e k` of `ℓ⁴`, scaled by `a`. -/
noncomputable abbrev bv (k : ℕ) (a : ℝ) : E4 := lp.single 4 k a

/-- Coordinates of a scaled basis vector. -/
theorem bv_apply (k : ℕ) (a : ℝ) (i : ℕ) : bv k a i = if i = k then a else 0 := by
  simp [bv, lp.single_apply, Pi.single_apply]

/-- A basis vector is not a sum of two nonzero disjointly supported vectors. -/
theorem eq_zero_or_eq_zero_of_add_eq_bv {k : ℕ} {u w : E4} (h : u + w = bv k 1)
    (hd : ∀ i, u i * w i = 0) : u = 0 ∨ w = 0 := by
  have hc : ∀ i, u i + w i = bv k 1 i := fun i => by
    rw [← h, lp.coeFn_add, Pi.add_apply]
  have hoff : ∀ i, i ≠ k → u i = 0 ∧ w i = 0 := by
    intro i hi
    have h1 := hc i
    rw [bv_apply, ite_eq_right hi] at h1
    have hw : w i = -u i := by linarith
    have h2 := hd i
    rw [hw] at h2
    have hu : u i = 0 := by nlinarith [sq_nonneg (u i)]
    exact ⟨hu, by rw [hw, hu, neg_zero]⟩
  rcases mul_eq_zero.1 (hd k) with hu | hw
  · left
    refine lp.ext (funext fun i => ?_)
    by_cases hi : i = k
    · rw [hi, hu]; rfl
    · rw [(hoff i hi).1]; rfl
  · right
    refine lp.ext (funext fun i => ?_)
    by_cases hi : i = k
    · rw [hi, hw]; rfl
    · rw [(hoff i hi).2]; rfl

/-- The coefficients `t n = 1 / (n + 1)`. -/
noncomputable abbrev tc (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The coefficients `t n` are positive. -/
theorem tc_pos (n : ℕ) : 0 < tc n := by positivity

/-- The coefficients `t n` are at most `1`. -/
theorem tc_le_one (n : ℕ) : tc n ≤ 1 := by
  rw [tc, div_le_one (by positivity)]; simp

/-- The unnormalised vectors `w n = e (2n) + t n e (2n + 1)`. -/
noncomputable abbrev wv (n : ℕ) : E4 := bv (2 * n) 1 + bv (2 * n + 1) (tc n)

/-- Coordinates of a vector `e a + c e b`. -/
theorem add_bv_apply (a b : ℕ) (c : ℝ) (i : ℕ) :
    (bv a 1 + bv b c) i = (if i = a then 1 else 0) + (if i = b then c else 0) := by
  rw [lp.coeFn_add, Pi.add_apply, bv_apply, bv_apply]

/-- `1 ≤ ‖e a + c e b‖` when `a ≠ b`. -/
theorem one_le_norm_add_bv {a b : ℕ} (hab : a ≠ b) (c : ℝ) : 1 ≤ ‖bv a 1 + bv b c‖ := by
  have := lp.norm_apply_le_norm (p := 4) (by norm_num) (bv a 1 + bv b c) a
  rwa [add_bv_apply, ite_eq_left rfl, ite_eq_right hab, add_zero, norm_one] at this

/-- `‖e a + c e b‖ ≤ 1 + |c|`. -/
theorem norm_add_bv_le (a b : ℕ) (c : ℝ) : ‖bv a 1 + bv b c‖ ≤ 1 + |c| := by
  have h4 : (0 : ENNReal) < 4 := by norm_num
  calc ‖bv a 1 + bv b c‖ ≤ ‖bv a 1‖ + ‖bv b c‖ := norm_add_le _ _
    _ = 1 + |c| := by
      rw [lp.norm_single (E := fun _ : ℕ => ℝ) h4, lp.norm_single (E := fun _ : ℕ => ℝ) h4,
        norm_one, Real.norm_eq_abs]

/-- `1 ≤ ‖w n‖`. -/
theorem one_le_norm_wv (n : ℕ) : 1 ≤ ‖wv n‖ := one_le_norm_add_bv (by omega) _

/-- `‖w n‖ ≤ 1 + t n`. -/
theorem norm_wv_le (n : ℕ) : ‖wv n‖ ≤ 1 + tc n := by
  have := norm_add_bv_le (2 * n) (2 * n + 1) (tc n)
  rwa [abs_of_pos (tc_pos n)] at this

/-- The normalised vectors `b n = w n / ‖w n‖`. -/
noncomputable abbrev bvec (n : ℕ) : E4 := ‖wv n‖⁻¹ • wv n

/-- `b n` has norm `1`. -/
theorem norm_bvec (n : ℕ) : ‖bvec n‖ = 1 := by
  have := one_le_norm_wv n
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (by linarith)]

/-- Coordinates of `b n`. -/
theorem bvec_apply (n i : ℕ) : bvec n i =
    ‖wv n‖⁻¹ * ((if i = 2 * n then 1 else 0) + (if i = 2 * n + 1 then tc n else 0)) := by
  rw [lp.coeFn_smul, Pi.smul_apply, add_bv_apply, smul_eq_mul]

/-- The vector `b n` is a sum of two nonzero disjointly supported vectors. -/
theorem bvec_split (n : ℕ) :
    bvec n = bv (2 * n) ‖wv n‖⁻¹ + bv (2 * n + 1) (‖wv n‖⁻¹ * tc n) ∧
      bv (2 * n) ‖wv n‖⁻¹ ≠ 0 ∧ bv (2 * n + 1) (‖wv n‖⁻¹ * tc n) ≠ 0 ∧
      ∀ i, bv (2 * n) ‖wv n‖⁻¹ i * bv (2 * n + 1) (‖wv n‖⁻¹ * tc n) i = 0 := by
  have hw : ‖wv n‖⁻¹ ≠ 0 := inv_ne_zero (by linarith [one_le_norm_wv n])
  have ht := (tc_pos n).ne'
  refine ⟨lp.ext (funext fun i => ?_), fun h => ?_, fun h => ?_, fun i => ?_⟩
  · rw [bvec_apply, lp.coeFn_add, Pi.add_apply, bv_apply, bv_apply]
    split_ifs <;> first | omega | ring
  · have := congrArg (fun v : E4 => v (2 * n)) h
    simp only [bv_apply] at this
    exact hw this
  · have := congrArg (fun v : E4 => v (2 * n + 1)) h
    simp only [bv_apply] at this
    exact mul_ne_zero hw ht this
  · rw [bv_apply, bv_apply]
    split_ifs <;> first | omega | ring

/-- No linear isometry maps a basis vector to some `b n`. -/
theorem map_bv_ne_bvec (T : E4 ≃ₗᵢ[ℝ] E4) (k n : ℕ) : T (bv k 1) ≠ bvec n := by
  intro hT
  obtain ⟨hsplit, hu, hv, hd⟩ := bvec_split n
  set u := bv (2 * n) ‖wv n‖⁻¹
  set v := bv (2 * n + 1) (‖wv n‖⁻¹ * tc n)
  have hsum : T.symm u + T.symm v = bv k 1 := by
    rw [← map_add, ← hsplit, ← hT, LinearIsometryEquiv.symm_apply_apply]
  have hdisj : ∀ i, T.symm u i * T.symm v i = 0 := by
    rw [← psi_eq_zero_iff, psi_map, psi_eq_zero_iff]; exact hd
  rcases eq_zero_or_eq_zero_of_add_eq_bv hsum hdisj with h | h
  · exact hu (T.symm.map_eq_zero_iff.1 h)
  · exact hv (T.symm.map_eq_zero_iff.1 h)

/-- The unit sphere of `ℓ⁴`. -/
abbrev Sph : Set E4 := {v : E4 | ‖v‖ = 1}

/-- The action of the isometry group of `ℓ⁴` on its unit sphere, through `LinIsoOp`. -/
noncomputable abbrev act (g : IsoSOT E4) (x : Sph) : Sph :=
  ⟨(IsoSOT.isoSOTHomeomorph E4 g).val x.val,
    ((IsoSOT.isoSOTHomeomorph E4 g).property.right.right.right x.val).trans x.property⟩

/-- The set `A = {e (2n)}` in the sphere. -/
abbrev setA : Set Sph := {x | ∃ n, x.val = bv (2 * n) 1}

/-- The set `B = {b n}` in the sphere. -/
abbrev setB : Set Sph := {x | ∃ n, x.val = bvec n}

/-- `A` is closed in the sphere. -/
theorem isClosed_setA : IsClosed setA := by
  have : IsClosed (Set.range fun n => bv (2 * n) 1) := by
    refine Metric.isClosed_of_pairwise_le_dist one_pos ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    have hmn : 2 * m ≠ 2 * n := fun h => hne (by simp only [h])
    simpa using norm_le_dist_single (E := ℝ) (p := 4) hmn (1 : ℝ) 1
  convert this.preimage continuous_subtypeVal using 1
  ext x
  simp [eq_comm]

/-- `B` is closed in the sphere. -/
theorem isClosed_setB : IsClosed setB := by
  have : IsClosed (Set.range bvec) := by
    refine Metric.isClosed_of_pairwise_le_dist (ε := 1 / 2) (by norm_num) ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    have hmn : m ≠ n := fun h => hne (by rw [h])
    have h := lp.norm_apply_le_norm (p := 4) (by norm_num) (bvec m - bvec n) (2 * m)
    rw [lp.coeFn_sub, Pi.sub_apply, bvec_apply, bvec_apply, ite_eq_left rfl,
      ite_eq_right (by omega : 2 * m ≠ 2 * m + 1), ite_eq_right (by omega : 2 * m ≠ 2 * n),
      ite_eq_right (by omega : 2 * m ≠ 2 * n + 1)] at h
    have hle := norm_wv_le m
    have hpos := one_le_norm_wv m
    have htc := tc_le_one m
    have hinv : 1 / 2 ≤ ‖wv m‖⁻¹ := by
      rw [one_div]; exact inv_anti₀ (by linarith) (by linarith)
    rw [dist_eq_norm]
    refine hinv.trans (le_trans ?_ h)
    rw [Real.norm_eq_abs]
    simp
  convert this.preimage continuous_subtypeVal using 1
  ext x
  simp [eq_comm]

/-- `A` and `B` are `π`-disjoint, with the whole group as neighbourhood. -/
theorem arePiDisjoint_setA_setB : ArePiDisjoint act setA setB := by
  refine ⟨Set.univ, isOpen_univ, Set.mem_univ _, Set.disjoint_left.2 ?_⟩
  rintro y ⟨g, -, a, ⟨k, hk⟩, rfl⟩ ⟨g', -, b, ⟨n, hn⟩, h⟩
  have hval : g' b.val = g a.val := congrArg Subtype.val h
  refine map_bv_ne_bvec (IsoSOT.toLIE (g'⁻¹ * g)) (2 * k) n ?_
  rw [IsoSOT.coe_toLIE, IsoSOT.mul_apply, ← hk, ← hval, IsoSOT.inv_apply_self, hn]

/-- The transposition of coordinates `2i ↔ 2j`, as a linear isometry. -/
noncomputable def swapE (i j : ℕ) : IsoSOT E4 := lpPerm (Equiv.swap (2 * i) (2 * j))

/-- The transpositions `2i ↔ 2j` tend to the identity in the strong operator topology. -/
theorem tendsto_swapE :
    Tendsto (fun ij : ℕ × ℕ => swapE ij.1 ij.2) (atTop ×ˢ atTop) (𝓝 1) := by
  have h2 : Tendsto (fun n : ℕ => 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n => show n ≤ 2 * n by omega) tendsto_id
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  exact fun x => (tendsto_lpPerm_swap (𝕜 := ℝ) (by norm_num) x).comp (h2.prodMap h2)

/-- The separation clause of `G`-normality fails for the isometry action on the sphere of
`ℓ⁴`. -/
theorem not_separated :
    ¬ ∃ f : Sph → ℝ, IsRUCGFunc act f ∧ (∀ a ∈ setA, f a = 0) ∧ (∀ b ∈ setB, f b = 1) := by
  rintro ⟨f, ⟨hfc, -, hruc⟩, hA, hB⟩
  obtain ⟨W, hWo, hW1, hW⟩ := hruc (1 / 4) (by norm_num)
  have hev := tendsto_swapE.eventually (hWo.mem_nhds hW1)
  rw [prod_atTop_atTop_eq, eventually_atTop_prod_self'] at hev
  obtain ⟨N, hN⟩ := hev
  let bS : ℕ → Sph := fun n => ⟨bvec n, norm_bvec n⟩
  let yS : ℕ → Sph := fun n => act (swapE N n) (bS n)
  have hlarge : ∀ n, N ≤ n → 3 / 4 < f (yS n) := by
    intro n hn
    have hmove := hW _ (hN N le_rfl n hn) (bS n)
    rw [hB (bS n) ⟨n, rfl⟩] at hmove
    linarith [(abs_lt.1 hmove).1]
  have hy : ∀ n, N < n →
      (yS n).val = ‖wv n‖⁻¹ • (bv (2 * N) 1 + bv (2 * n + 1) (tc n)) := by
    intro n hn
    change lpPerm (𝕜 := ℝ) (Equiv.swap (2 * N) (2 * n)) (‖wv n‖⁻¹ • wv n) = _
    rw [map_smul, map_add, lpPerm_swap_single_right,
      lpPerm_swap_single_of_ne (by omega) (by omega)]
  -- the limit
  have htc : Tendsto tc atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hnorm : Tendsto (fun n => ‖wv n‖) atTop (𝓝 1) := by
    have hup : Tendsto (fun n => 1 + tc n) atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).add htc
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hup one_le_norm_wv
      norm_wv_le
  have hsmall : Tendsto (fun n => bv (2 * n + 1) (tc n)) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine htc.congr fun n => ?_
    rw [lp.norm_single (E := fun _ : ℕ => ℝ) (by norm_num), Real.norm_eq_abs,
      abs_of_pos (tc_pos n)]
  have hlimv : Tendsto (fun n => ‖wv n‖⁻¹ • (bv (2 * N) 1 + bv (2 * n + 1) (tc n))) atTop
      (𝓝 (bv (2 * N) 1)) := by
    have := (hnorm.inv₀ one_ne_zero).smul
      ((tendsto_const_nhds (x := bv (2 * N) 1)).add hsmall)
    simpa using this
  let aS : Sph := ⟨bv (2 * N) 1, by simp [lp.norm_single]⟩
  have hlimS : Tendsto yS atTop (𝓝 aS) := by
    rw [tendsto_subtype_rng]
    exact hlimv.congr' ((eventually_gt_atTop N).mono fun n hn => (hy n hn).symm)
  have hge : 3 / 4 ≤ f aS :=
    ge_of_tendsto ((hfc.tendsto _).comp hlimS)
      ((eventually_ge_atTop N).mono fun n hn => (hlarge n hn).le)
  rw [hA aS ⟨N, rfl⟩] at hge
  norm_num at hge

/-- **Megrelishvili's Question 3.5(b) has a negative answer**: for `p = 4`, the natural action of
the linear isometry group of real `ℓ⁴(ℕ)`, with the strong operator topology, on the unit sphere
is not `G`-normal. -/
theorem disproved : ¬ MegrelishviliIsometryLpSphereEquinormal := by
  intro h
  have hG := h 4 (by norm_num) (by norm_num) (by norm_num) (IsoSOT E4)
    (IsoSOT.isoSOTHomeomorph E4) inferInstance (fun _ => rfl) (fun _ _ _ => rfl)
  exact not_separated (hG.2 setA setB isClosed_setA isClosed_setB arePiDisjoint_setA_setB)

end TopologyByExample.OpenProblems.Solutions.TbeOp4177
