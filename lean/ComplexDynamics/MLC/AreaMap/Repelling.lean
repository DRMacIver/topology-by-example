/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Basins

@[expose] public section

/-! # AreaMap, Repelling

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 4. Every cycle other than the attracting one is repelling: Lemma 5.1(c), first part -/

/-- The multiplier is the same at all points of a cycle. -/
lemma m_step {n : ℕ} {c z : ℂ} (hz : (f c)^[n] z = z) : m n c (f c z) = m n c z := by
  have e : ∀ x, m n c x = ∏ j ∈ Finset.range n, 2 * (f c)^[j] x := fun x => (Near.iter_hasDerivAt c x n).deriv
  rw [e, e]
  have h1 := Finset.prod_range_succ (fun j => 2 * (f c)^[j] z) n
  have h2 := Finset.prod_range_succ' (fun j => 2 * (f c)^[j] z) n
  rw [h1, hz] at h2
  simp only [iterate_succ_apply, iterate_zero, id] at h2
  by_cases h0 : z = 0
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · subst h0
      rw [Finset.prod_eq_zero (i := n - 1) (by simp; omega), Finset.prod_eq_zero (i := 0) (by simpa using hn) (by simp)]
      rw [← iterate_succ_apply, show (n - 1).succ = n by omega, hz, mul_zero]
  · exact (mul_right_cancel₀ (mul_ne_zero two_ne_zero h0) h2).symm

lemma iter_fix {n : ℕ} {c z : ℂ} (hz : (f c)^[n] z = z) (i : ℕ) : (f c)^[n] ((f c)^[i] z) = (f c)^[i] z := by
  rw [← iterate_add_apply, add_comm, iterate_add_apply, hz]

lemma m_iter {n : ℕ} {c z : ℂ} (hz : (f c)^[n] z = z) (i : ℕ) : m n c ((f c)^[i] z) = m n c z := by
  induction i with
  | zero => rfl
  | succ i ih => rw [iterate_succ_apply', m_step (iter_fix hz i), ih]

/-- Inverse branches of the iterates on a convex open set without critical values. -/
lemma inverse_branch' (c : ℂ) {U : Set ℂ} (hU : IsOpen U) (hUc : Convex ℝ U) (j : ℕ) :
    ∀ w : ℂ, (∀ i, 1 ≤ i → i ≤ j → (f c)^[i] 0 ∉ U) → (f c)^[j] w ∈ U →
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G U ∧ (∀ z ∈ U, (f c)^[j] (G z) = z) ∧ G ((f c)^[j] w) = w := by
  have hfe : ∀ z, f c z = z ^ 2 + c := fun _ => rfl
  induction j with
  | zero => exact fun w _ _ => ⟨id, differentiableOn_id, fun z _ => rfl, rfl⟩
  | succ j ih =>
    intro w hj hw
    rw [iterate_succ_apply] at hw
    obtain ⟨G, hG, hGr, hGw⟩ := ih (f c w) (fun i h1 h2 => hj i h1 (by omega)) hw
    have h0 : ∀ z ∈ U, G z - c ≠ 0 := fun z hz h => by
      apply hj (j + 1) (by omega) le_rfl
      have e : f c 0 = G z := by rw [hfe]; linear_combination -h
      rw [iterate_succ_apply, e, hGr z hz]; exact hz
    obtain ⟨l, hl, hl2⟩ := Lin.exists_log hU hUc ⟨_, hw⟩ (hG.sub_const c) h0
    set s : ℂ → ℂ := fun z => exp (l z / 2)
    have hs : DifferentiableOn ℂ s U := (hl.div_const 2).cexp
    have hs2 : ∀ z ∈ U, s z ^ 2 = G z - c := fun z hz => by
      simp only [s]; rw [← exp_natCast_mul, ← hl2 z hz]; congr 1; push_cast; ring
    have hsw : s ((f c)^[j] (f c w)) ^ 2 = w ^ 2 := by rw [hs2 _ hw, hGw, hfe]; ring
    have hstep : ∀ z ∈ U, ∀ y, y ^ 2 = s z ^ 2 → (f c)^[j + 1] y = z := fun z hz y hy => by
      rw [iterate_succ_apply, hfe, hy, hs2 z hz, sub_add_cancel, hGr z hz]
    rw [iterate_succ_apply]
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 hsw with h | h
    · exact ⟨s, hs, fun z hz => hstep z hz _ rfl, h⟩
    · exact ⟨fun z => -s z, hs.neg, fun z hz => hstep z hz _ (neg_sq _), by simp only [h, neg_neg]⟩

/-- The closure of the critical orbit, if it converges to a cycle. -/
lemma closure_orbitP {c w : ℂ} {n : ℕ} (hn : 0 < n) (_hw : (f c)^[n] w = w) (h : ∃ j, Tendsto (fun s : ℕ => (f c)^[n * s + j] 0) atTop (𝓝 w)) :
    closure (range fun i : ℕ => (f c)^[i] 0) ⊆ (range fun i : ℕ => (f c)^[i] 0) ∪ range fun i : ℕ => (f c)^[i] w := by
  obtain ⟨j, hj⟩ := h
  have hcont : ∀ r, Continuous (f c)^[r] := fun r => Continuous.iterate (by unfold f; fun_prop) r
  intro x hx
  have hne : (comap (fun i : ℕ => (f c)^[i] 0) (𝓝 x)).NeBot := comap_neBot_iff.2 fun t ht => by
    obtain ⟨_, h1, ⟨i, rfl⟩⟩ := mem_closure_iff_nhds.1 hx t ht; exact ⟨i, h1⟩
  set 𝒱 := Ultrafilter.of (comap (fun i : ℕ => (f c)^[i] 0) (𝓝 x))
  have h𝒱' : Tendsto (fun i : ℕ => (f c)^[i] 0) 𝒱 (𝓝 x) := tendsto_comap.mono_left (Ultrafilter.of_le _)
  rcases 𝒱.le_cofinite_or_eq_pure with h1 | ⟨a, ha⟩
  · right
    rw [Nat.cofinite_eq_atTop] at h1
    have h2 : ∀ᶠ i in (𝒱 : Filter ℕ), ∃ r ∈ (Finset.range n : Set ℕ), (i - j) % n = r :=
      Eventually.of_forall fun i => ⟨_, by simpa using Nat.mod_lt _ hn, rfl⟩
    obtain ⟨r, -, hr⟩ := (Ultrafilter.eventually_exists_mem_iff (Finset.finite_toSet _)).1 h2
    refine ⟨r, tendsto_nhds_unique (f := fun i : ℕ => (f c)^[i] 0) (l := 𝒱) ?_ h𝒱'⟩
    have h3 : Tendsto (fun i : ℕ => (i - j) / n) 𝒱 atTop :=
      ((Nat.tendsto_div_const_atTop hn.ne').comp (tendsto_sub_atTop_nat j)).mono_left h1
    refine (((hcont r).tendsto w).comp (hj.comp h3)).congr' ?_
    filter_upwards [hr, h1 (eventually_ge_atTop j)] with i h4 h5
    simp only [comp_apply]
    rw [← iterate_add_apply]
    congr 1
    have := Nat.div_add_mod (i - j) n
    omega
  · left
    have h2 : Tendsto (fun i : ℕ => (f c)^[i] 0) 𝒱 (𝓝 ((f c)^[a] 0)) := by
      rw [ha]; exact tendsto_pure_nhds _ _
    exact ⟨a, tendsto_nhds_unique h2 h𝒱'⟩

/-- **[Fatou]**: if the critical orbit converges to a cycle, every other cycle is repelling. Proved here: inverse
branches on a neighborhood of a segment that joins the periodic point to the basin of `∞` form a normal family. -/
theorem repellingP {c w z : ℂ} {n p : ℕ} (hn : 0 < n) (hp : 0 < p) (hw : (f c)^[n] w = w) (h : ∃ j, Tendsto (fun s : ℕ => (f c)^[n * s + j] 0) atTop (𝓝 w))
    (hz : (f c)^[p] z = z) (hne : ∀ i : ℕ, (f c)^[i] w ≠ z) : 1 < ‖m p c z‖ := by
  by_contra! hle
  set P := closure (range fun i : ℕ => (f c)^[i] 0)
  have hPs := closure_orbitP hn hw h
  have hcont : ∀ r, Continuous (f c)^[r] := fun r => Continuous.iterate (by unfold f; fun_prop) r
  -- `z` is not in `P`
  have hzP : z ∉ P := by
    intro hz1
    rcases hPs hz1 with ⟨i, hi⟩ | ⟨i, hi⟩
    · simp only at hi
      obtain ⟨j, hj⟩ := h
      have h1 : Tendsto (fun s : ℕ => (f c)^[n * (p * s) + j] 0) atTop (𝓝 w) := hj.comp (tendsto_id.const_mul_atTop' hp)
      have h2 := ((hcont i).tendsto w).comp h1
      have h3 : ∀ s : ℕ, (f c)^[i] ((f c)^[n * (p * s) + j] 0) = (f c)^[j] z := fun s => by
        rw [← iterate_add_apply, show i + (n * (p * s) + j) = j + (p * (n * s) + i) by ring, iterate_add_apply, iterate_add_apply,
          hi, iterate_mul, iterate_fixed hz]
      have h4 : (f c)^[i] w = (f c)^[j] z := tendsto_nhds_unique (h2.congr h3) tendsto_const_nhds
      apply hne (p * j - j + i)
      rw [iterate_add_apply, h4, ← iterate_add_apply, Nat.sub_add_cancel (Nat.le_mul_of_pos_left _ hp), iterate_mul,
        iterate_fixed hz]
    · exact hne i hi
  -- a direction in which the ray from `z` avoids `P`
  have hPc : P.Countable := ((countable_range _).union (countable_range _)).mono hPs
  obtain ⟨θ, hθ, hθP⟩ : ∃ θ ∈ Ioo (-π) π, θ ∉ (fun q => arg (q - z)) '' P := by
    have h1 : ¬ (Ioo (-π) π).Countable := fun h => by
      have := Cardinal.mk_Ioo_real (neg_lt_self Real.pi_pos)
      have h2 := (Cardinal.le_aleph0_iff_set_countable.2 h)
      rw [this] at h2
      exact absurd h2 (not_le.2 Cardinal.aleph0_lt_continuum)
    by_contra! hcon
    exact h1 ((hPc.image _).mono hcon)
  set u : ℂ := exp (θ * I)
  have hun : ‖u‖ = 1 := norm_exp_ofReal_mul_I θ
  set T : ℝ := 3 + ‖c‖ + ‖z‖
  have hT : 0 < T := by positivity
  set S := segment ℝ z (z + T * u)
  have hSP : Disjoint S P := by
    rw [Set.disjoint_left]
    rintro x hx hxP
    simp only [S, segment_eq_image'] at hx
    obtain ⟨t, ht, rfl⟩ := hx
    rcases ht.1.eq_or_lt with h0 | h0
    · subst h0; simp at hxP; exact hzP hxP
    · refine hθP ⟨_, hxP, ?_⟩
      have : z + t • (z + ↑T * u - z) - z = ((t * T : ℝ) : ℂ) * u := by simp; ring
      simp only
      rw [this, arg_ofReal_mul (by positivity)]
      simp only [u]
      rw [arg_exp_mul_I, toIocMod_eq_self]
      constructor
      · exact hθ.1
      · have := hθ.2; linarith
  have hScomp : IsCompact S := by
    simp only [S]; rw [segment_eq_image']; exact isCompact_Icc.image (by fun_prop)
  obtain ⟨δ, hδ, hδP⟩ := hScomp.exists_thickening_subset_open (isClosed_closure (s := range fun i : ℕ => (f c)^[i] 0)).isOpen_compl
    (disjoint_left.1 hSP)
  set U := thickening δ S
  have hUo : IsOpen U := isOpen_thickening
  have hUc : Convex ℝ U := (convex_segment _ _).thickening δ
  have hUS : S ⊆ U := self_subset_thickening hδ S
  have hzU : z ∈ U := hUS (left_mem_segment _ _ _)
  set q := z + T * u
  have hqU : q ∈ U := hUS (right_mem_segment _ _ _)
  have hqn : 2 + ‖c‖ < ‖q‖ := by
    have h1 := norm_sub_norm_le (T * u) (-z)
    rw [norm_neg, sub_neg_eq_add, norm_mul, hun, mul_one, Complex.norm_real, Real.norm_of_nonneg hT.le, add_comm] at h1
    have : ‖q‖ = ‖z + T * u‖ := rfl
    rw [this]; simp only [T] at h1 ⊢; linarith
  obtain ⟨R, hR⟩ := (hScomp.isBounded.thickening (δ := δ)).exists_norm_le
  set R' := max R (2 + ‖c‖)
  -- the inverse branches
  have hbr : ∀ j : ℕ, ∃ G : ℂ → ℂ, DifferentiableOn ℂ G U ∧ (∀ x ∈ U, (f c)^[p * j] (G x) = x) ∧ G z = z := fun j => by
    have e : (f c)^[p * j] z = z := by rw [iterate_mul, iterate_fixed hz]
    obtain ⟨G, g1, g2, g3⟩ := inverse_branch' c hUo hUc (p * j) z
      (fun i _ _ hi => hδP hi (subset_closure ⟨i, rfl⟩)) (by rw [e]; exact hzU)
    rw [e] at g3
    exact ⟨G, g1, g2, g3⟩
  choose G g1 g2 g3 using hbr
  have hback : ∀ (N : ℕ) (y : ℂ), ‖(f c)^[N] y‖ ≤ R' → ‖y‖ ≤ R' := fun N y hy => by
    by_contra! hc
    exact absurd (hy.trans_lt hc) (not_lt.2 (Vertex.escape ((le_max_right _ _).trans hc.le) N))
  have horb : ∀ j N : ℕ, N ≤ p * j → ∀ x ∈ U, ‖(f c)^[N] (G j x)‖ ≤ R' := fun j N hN x hx => by
    refine hback (p * j - N) _ ?_
    rw [← iterate_add_apply, Nat.sub_add_cancel hN, g2 j x hx]
    exact (hR x hx).trans (le_max_left _ _)
  set 𝒰 := Ultrafilter.of (atTop : Filter ℕ)
  have hU : (𝒰 : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  obtain ⟨g, hg, hgT⟩ := Ident.montel (𝒰 := 𝒰) hUo (F := G) fun x hx => by
    obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hUo x hx
    exact ⟨r, hr, R', Eventually.of_forall fun j => ⟨(g1 j).mono hrU, fun w hw => horb j 0 (Nat.zero_le _) w (hrU hw)⟩⟩
  -- the orbits of the points of `g(U)` are bounded
  have hgorb : ∀ x ∈ U, ∀ N, ‖(f c)^[N] (g x)‖ ≤ R' := fun x hx N => by
    refine le_of_tendsto (((hcont N).tendsto _).comp (hgT.tendsto_at hx)).norm (hU ?_)
    filter_upwards [eventually_ge_atTop N] with j hj
    exact horb j N (hj.trans (Nat.le_mul_of_pos_left _ hp)) x hx
  -- `g` is open
  have hdG : ∀ j, 1 ≤ ‖deriv (G j) z‖ := fun j => by
    have d1 := ((g1 j).differentiableAt (hUo.mem_nhds hzU)).hasDerivAt
    have hF : HasDerivAt (f c)^[p] (m p c z) z := (hasDerivAt_iter p c z).differentiableAt.hasDerivAt
    have d2 : HasDerivAt (f c)^[p * j] (m p c z ^ j) (G j z) := by
      rw [g3, iterate_mul]; exact HasDerivAt.iterate z hF hz j
    have d3 : HasDerivAt (fun x => (f c)^[p * j] (G j x)) (m p c z ^ j * deriv (G j) z) z :=
      HasDerivAt.comp (h₂ := (f c)^[p * j]) (h := G j) z d2 d1
    have e := d3.unique ((hasDerivAt_id' z).congr_of_eventuallyEq (by
      filter_upwards [hUo.mem_nhds hzU] with x hx using g2 j x hx))
    have e' := congrArg norm e
    rw [norm_mul, norm_pow, norm_one] at e'
    have h1 : ‖m p c z‖ ^ j ≤ 1 := pow_le_one₀ (norm_nonneg _) hle
    calc 1 = ‖m p c z‖ ^ j * ‖deriv (G j) z‖ := e'.symm
      _ ≤ 1 * ‖deriv (G j) z‖ := by gcongr
      _ = _ := one_mul _
  have hdg : 1 ≤ ‖deriv g z‖ :=
    ge_of_tendsto ((hgT.deriv (Eventually.of_forall g1) hUo).tendsto_at hzU).norm (Eventually.of_forall hdG)
  have hopen : IsOpen (g '' U) := by
    rcases (hg.analyticOnNhd hUo).is_constant_or_isOpen hUc.isPreconnected with ⟨a, ha⟩ | h1
    · exfalso
      have : g =ᶠ[𝓝 z] fun _ => a := Filter.eventually_of_mem (hUo.mem_nhds hzU) ha
      rw [this.deriv_eq] at hdg
      simp at hdg; linarith
    · exact h1 U subset_rfl hUo
  have h1 := (hgT.tendsto_at hqU).eventually (hopen.mem_nhds ⟨q, hqU, rfl⟩)
  obtain ⟨j, ⟨x, hx, hxe⟩⟩ := h1.exists
  have h2 : ‖q‖ ≤ 2 + ‖c‖ := isBounded_of_iter (n := 1) one_pos (R := R') fun N => by
    rw [iterate_one, ← g2 j q hqU, ← iterate_add_apply, ← hxe]
    exact hgorb x hx _
  linarith

/-- **Lemma 5.1(c), first part** (Fatou): if `z² + c` has an attracting cycle, every other cycle is repelling. -/
theorem repelling {c w z : ℂ} {n p : ℕ} (hn : 0 < n) (hp : 0 < p) (hw : (f c)^[n] w = w) (h : ‖m n c w‖ < 1)
    (hz : (f c)^[p] z = z) (hne : ∀ i : ℕ, (f c)^[i] w ≠ z) : 1 < ‖m p c z‖ :=
  repellingP hn hp hw (attracts hw h) hz hne

/-! ## 5. The landing point -/

lemma finite_fix {n : ℕ} (hn : 0 < n) (c : ℂ) : {z | (f c)^[n] z = z}.Finite := by
  set P := Near.Q c 0 n - Polynomial.X
  have hP : P ≠ 0 := fun h => by
    have h1 : ∀ z, (f c)^[n] z = z := fun z => by
      have := congrArg (Polynomial.eval z) h
      simp only [P, Polynomial.eval_sub, Near.Q_eval, zero_add, Polynomial.eval_X, Polynomial.eval_zero] at this
      exact sub_eq_zero.1 this
    have h2 := periodic_le hn (h1 ((‖c‖ + 4 : ℝ) : ℂ)) (B := ‖c‖ + 3) (by linarith [norm_nonneg c]) (by linarith)
    rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)] at h2
    linarith
  refine (P.roots.toFinset.finite_toSet).subset fun z hz => ?_
  simp only [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hP, Polynomial.IsRoot, P, Polynomial.eval_sub, Near.Q_eval,
    zero_add, Polynomial.eval_X]
  exact sub_eq_zero.2 hz

namespace CB
variable {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ}

/-- If the argument tends to the circle, the value tends to the boundary of the basin. -/
lemma lim_frontier (h : CB c n μ φ) {ι : Type*} {l : Filter ι} [l.NeBot] {b : ι → ℂ} {b₀ x : ℂ} (hb : Tendsto b l (𝓝 b₀))
    (hbm : ∀ᶠ i in l, b i ∈ ball (0 : ℂ) 1) (hb₀ : 1 ≤ ‖b₀‖) (hx : Tendsto (fun i => φ (b i)) l (𝓝 x)) :
    x ∈ frontier (φ '' ball 0 1) := by
  rw [h.isOpen_image.frontier_eq]
  refine ⟨mem_closure_of_tendsto hx (hbm.mono fun i hi => ⟨_, hi, rfl⟩), ?_⟩
  rintro ⟨b', hb', rfl⟩
  have h4 : ContinuousAt (invFunOn φ (ball 0 1)) (φ b') :=
    (Chart.hasDerivAt_invFunOn isOpen_ball h.diff h.inj hb' (h.deriv_ne hb')).continuousAt
  have hleft : ∀ z ∈ ball (0 : ℂ) 1, invFunOn φ (ball 0 1) (φ z) = z := fun z hz => h.inj.leftInvOn_invFunOn hz
  have h5 := h4.tendsto.comp hx
  rw [hleft b' hb'] at h5
  have h6 := tendsto_nhds_unique hb (h5.congr' (hbm.mono fun i hi => hleft _ hi))
  rw [mem_ball_zero_iff, ← h6] at hb'
  linarith

/-- the point `1 + i ε w` of the disk -/
noncomputable def pt (ε : ℝ) (w : ℂ) : ℂ := 1 + I * ε * w

lemma pt_mem {ε : ℝ} {w : ℂ} (hε : 0 < ε) (h : ε * ‖w‖ ^ 2 < 2 * w.im) : pt ε w ∈ ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff, ← sq_lt_one_iff₀ (norm_nonneg _), Complex.sq_norm, normSq_apply]
  rw [Complex.sq_norm, normSq_apply] at h
  simp only [pt, add_re, one_re, mul_re, I_re, ofReal_re, zero_mul, I_im, ofReal_im, mul_zero, sub_zero, mul_im, one_mul, zero_add,
    add_im, one_im, zero_sub]
  nlinarith

lemma pt_ev {w₀ : ℂ} (h : 0 < w₀.im) : ∃ r > 0, ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ w ∈ ball w₀ r, pt ε w ∈ ball (0 : ℂ) 1 := by
  refine ⟨w₀.im / 2, by positivity, ?_⟩
  set M := ‖w₀‖ + w₀.im
  have hM : 0 < M := by positivity
  have h1 : ∀ᶠ ε : ℝ in 𝓝[>] 0, ε < w₀.im / M ^ 2 := nhdsWithin_le_nhds (gt_mem_nhds (by positivity))
  filter_upwards [h1, self_mem_nhdsWithin] with ε h2 h3 w hw
  rw [mem_ball_iff_norm] at hw
  refine pt_mem h3 ?_
  have h4 : ‖w‖ ≤ M := by
    have := norm_add_le (w - w₀) w₀
    rw [sub_add_cancel] at this; simp only [M]; linarith
  have h5 := (abs_le.1 ((abs_im_le_norm _).trans hw.le)).1
  rw [sub_im] at h5
  have h6 : ε * ‖w‖ ^ 2 ≤ ε * M ^ 2 := by have : (0 : ℝ) < ε := h3; gcongr
  rw [lt_div_iff₀ (by positivity)] at h2
  linarith

/-- Limits at the boundary point `1` along an ultrafilter. -/
lemma land_ultra (h : CB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {ι : Type*} {𝒰 : Ultrafilter ι} {ε : ι → ℝ}
    (hε : Tendsto ε 𝒰 (𝓝[>] 0)) : ∃ y, (f c)^[n] y = y ∧ y ∈ frontier (φ '' ball 0 1) ∧
      ∀ (w : ι → ℂ) (w₀ : ℂ), 0 < w₀.im → Tendsto w 𝒰 (𝓝 w₀) → Tendsto (fun i => φ (pt (ε i) (w i))) 𝒰 (𝓝 y) := by
  have hε0 : Tendsto ε 𝒰 (𝓝 0) := hε.mono_right nhdsWithin_le_nhds
  have hεp : ∀ᶠ i in 𝒰, 0 < ε i := hε.eventually self_mem_nhdsWithin
  have hUo := Lin.isOpen_uhp
  have hUc : IsPreconnected Lin.uhp := (convex_halfSpace_im_gt 0).isPreconnected
  obtain ⟨g, hg, hT⟩ := Ident.montel (𝒰 := 𝒰) hUo (F := fun i w => φ (pt (ε i) w)) fun x hx => by
    obtain ⟨r, hr, hr'⟩ := pt_ev hx
    refine ⟨r, hr, 2 + ‖c‖, (hε.eventually hr').mono fun i hi => ⟨?_, fun w hw => h.norm_le hn hμ (hi w hw)⟩⟩
    exact h.diff.comp (by unfold pt; fun_prop) hi
  have hpt : ∀ (w : ι → ℂ) (w₀ : ℂ), Tendsto w 𝒰 (𝓝 w₀) → Tendsto (fun i => pt (ε i) (w i)) 𝒰 (𝓝 1) := fun w w₀ hw => by
    have h1 : Tendsto (fun i => ((ε i : ℝ) : ℂ)) 𝒰 (𝓝 0) := by
      have := (continuous_ofReal.tendsto (0 : ℝ)).comp hε0; rwa [ofReal_zero] at this
    have := ((h1.const_mul I).mul hw).const_add 1
    simpa [pt] using this
  have hmem : ∀ (w : ι → ℂ) (w₀ : ℂ), 0 < w₀.im → Tendsto w 𝒰 (𝓝 w₀) → ∀ᶠ i in 𝒰, pt (ε i) (w i) ∈ ball (0 : ℂ) 1 :=
    fun w w₀ h0 hw => by
      obtain ⟨r, hr, hr'⟩ := pt_ev h0
      filter_upwards [hε.eventually hr', hw.eventually (ball_mem_nhds _ hr)] with i h1 h2 using h1 _ h2
  have hfr : ∀ w ∈ Lin.uhp, g w ∈ frontier (φ '' ball 0 1) := fun w hw =>
    h.lim_frontier (hpt _ w tendsto_const_nhds) (hmem _ w hw tendsto_const_nhds) (by simp)
      (tendsto_eval hUo hT hg hw tendsto_const_nhds)
  have hIm : I ∈ Lin.uhp := by change 0 < I.im; simp
  obtain ⟨y, hy⟩ : ∃ y, ∀ w ∈ Lin.uhp, g w = y := by
    rcases (hg.analyticOnNhd hUo).is_constant_or_isOpen hUc with h1 | h1
    · exact h1
    · exfalso
      have h2 : g '' Lin.uhp ⊆ interior (frontier (φ '' ball 0 1)) :=
        interior_maximal (by rintro _ ⟨w, hw, rfl⟩; exact hfr w hw) (h1 _ subset_rfl hUo)
      rw [← frontier_compl, interior_frontier h.isOpen_image.isClosed_compl] at h2
      exact h2 ⟨I, hIm, rfl⟩
  have hlim : ∀ (w : ι → ℂ) (w₀ : ℂ), 0 < w₀.im → Tendsto w 𝒰 (𝓝 w₀) →
      Tendsto (fun i => φ (pt (ε i) (w i))) 𝒰 (𝓝 y) := fun w w₀ h0 hw => by
    have := tendsto_eval hUo hT hg h0 hw
    rwa [hy w₀ h0] at this
  refine ⟨y, ?_, hy I hIm ▸ hfr I hIm, hlim⟩
  -- the limit is fixed
  have hβ : 0 < bet μ := one_pos.trans (beta_gt hμ)
  set w' : ι → ℂ := fun i => (Bl μ (pt (ε i) I) - 1) / (I * ε i)
  have h1 : Tendsto w' 𝒰 (𝓝 (bet μ * I)) := by
    have h2 := hasDerivAt_iff_tendsto_slope.1 (hasDerivAt_Bl_one hμ)
    have h3 : Tendsto (fun i => pt (ε i) I) 𝒰 (𝓝[≠] 1) := by
      refine tendsto_nhdsWithin_iff.2 ⟨hpt _ I tendsto_const_nhds, hεp.mono fun i hi h4 => ?_⟩
      have : I * ε i * I = 0 := by have h5 : pt (ε i) I = 1 := h4; unfold pt at h5; linear_combination h5
      simp [hi.ne'] at this
    refine ((h2.comp h3).mul_const I).congr' (hεp.mono fun i hi => ?_)
    have hi0 : ((ε i : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 hi.ne'
    simp only [comp_apply, slope_def_field, Bl_one hμ, w', pt]
    have : (1 : ℂ) + I * ε i * I - 1 = I * ε i * I := by ring
    rw [this]; field_simp
  have h2 := hlim w' _ (by simpa using hβ) h1
  have hFc : Continuous (f c)^[n] := Continuous.iterate (by unfold f; fun_prop) n
  have h3 := (hFc.tendsto y).comp (hlim (fun _ => I) I hIm tendsto_const_nhds)
  refine tendsto_nhds_unique h3 (h2.congr' ?_)
  filter_upwards [hεp, hmem (fun _ => I) I hIm tendsto_const_nhds] with i hi h5
  have hi0 : ((ε i : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 hi.ne'
  simp only [comp_apply]
  rw [h.eqn _ h5]
  congr 1
  simp only [w', pt]
  rw [mul_div_cancel₀ _ (mul_ne_zero I_ne_zero hi0)]; ring

/-- **The internal ray of angle `0` lands**, at a fixed point of the return on the boundary of the basin: `b_0⁻¹(b) → y` as `b → 1` in
sectors. No extension of `b_0⁻¹` to the closed disk is assumed. -/
theorem exists_land (h : CB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) : ∃ y, (f c)^[n] y = y ∧ y ∈ frontier (φ '' ball 0 1) ∧
    ∀ w₀ : ℂ, 0 < w₀.im → Tendsto (fun p : ℝ × ℂ => φ (pt p.1 p.2)) (𝓝[>] 0 ×ˢ 𝓝 w₀) (𝓝 y) := by
  have hexp : Tendsto (fun s : ℂ => Real.exp s.re) Near.left (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.2 ⟨Real.tendsto_exp_atBot.comp tendsto_comap, Eventually.of_forall fun s => Real.exp_pos _⟩
  have hptI : ∀ ε : ℝ, pt ε I = ((1 - ε : ℝ) : ℂ) := fun ε => by
    simp only [pt]; push_cast; linear_combination (ε : ℂ) * I_mul_I
  obtain ⟨y, hyf, hy⟩ := Near.exists_limit (g := fun s => φ (pt (Real.exp s.re) I)) (Λ := 0) (R := 2 + ‖c‖) (fun s hs => by
      have h1 : pt (Real.exp s.re) I ∈ ball (0 : ℂ) 1 := by
        have h2 := Real.exp_lt_one_iff.2 hs
        have h3 := Real.exp_pos s.re
        rw [hptI, mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg (by linarith)]; linarith
      exact ContinuousAt.comp (g := φ) (h.da h1).continuousAt (by unfold pt; fun_prop)) (by
      filter_upwards [Near.left_lt 0] with s hs
      refine h.norm_le hn hμ ?_
      have h2 := Real.exp_lt_one_iff.2 hs
      have h3 := Real.exp_pos s.re
      rw [hptI, mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg (by linarith)]; linarith)
    (finite_fix hn c) (fun U z hU hz => by
      obtain ⟨y, h1, -, h3⟩ := h.land_ultra hn hμ (hexp.mono_left hU)
      have := h3 (fun _ => I) I (by simp) tendsto_const_nhds
      rw [tendsto_nhds_unique hz this]; exact h1)
  -- along the radius
  have hrad : Tendsto (fun ε : ℝ => φ (pt ε I)) (𝓝[>] 0) (𝓝 y) := by
    have h1 : Tendsto (fun ε : ℝ => ((Real.log ε : ℝ) : ℂ)) (𝓝[>] 0) Near.left := by
      rw [Near.left, tendsto_comap_iff]
      refine Real.tendsto_log_nhdsGT_zero.congr fun x => by simp
    refine (hy.comp h1).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    simp [Real.exp_log hε]
  have key : ∀ w₀ : ℂ, 0 < w₀.im → Tendsto (fun p : ℝ × ℂ => φ (pt p.1 p.2)) (𝓝[>] 0 ×ˢ 𝓝 w₀) (𝓝 y) := fun w₀ hw₀ => by
    rw [tendsto_iff_ultrafilter]
    intro 𝒰 h𝒰
    have h1 : Tendsto (fun p : ℝ × ℂ => p.1) 𝒰 (𝓝[>] 0) := tendsto_fst.mono_left h𝒰
    have h2 : Tendsto (fun p : ℝ × ℂ => p.2) 𝒰 (𝓝 w₀) := tendsto_snd.mono_left h𝒰
    obtain ⟨y', -, -, h5⟩ := h.land_ultra hn hμ h1
    have h6 := h5 (fun _ => I) I (by simp) tendsto_const_nhds
    rw [tendsto_nhds_unique (hrad.comp h1) h6]
    exact h5 _ w₀ hw₀ h2
  refine ⟨y, hyf, ?_, key⟩
  set 𝒰 := Ultrafilter.of (𝓝[>] (0 : ℝ))
  obtain ⟨y', -, h4, h5⟩ := h.land_ultra hn hμ (𝒰 := 𝒰) (ε := fun x => x) (Ultrafilter.of_le _)
  have h6 := h5 (fun _ => I) I (by simp) tendsto_const_nhds
  rwa [tendsto_nhds_unique (hrad.mono_left (Ultrafilter.of_le _)) h6]

/-- The landing point is repelling. -/
theorem land_rep (h : CB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {y : ℂ} (hy : (f c)^[n] y = y)
    (hyf : y ∈ frontier (φ '' ball 0 1)) : 1 < ‖m n c y‖ := by
  by_contra! hle
  have hmu := h.mult hμ
  have h1 : ∃ i : ℕ, (f c)^[i] (φ 0) = y := by
    by_contra! hcon
    exact absurd (repelling hn hn h.fix (by rwa [hmu]) hy hcon) (not_lt.2 hle)
  obtain ⟨i, hi⟩ := h1
  have h2 : m n c y = μ := by rw [← hi, m_iter h.fix, hmu]
  have h3 := h.fix_attr hμ (frontier_subset_closure hyf) hy (by rwa [h2])
  rw [h.isOpen_image.frontier_eq] at hyf
  exact hyf.2 (h3 ▸ ⟨0, zmem, rfl⟩)

end CB

end MLC.AMap
