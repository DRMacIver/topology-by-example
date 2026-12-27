/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Descent

@[expose] public section

/-! # Collars, Portrait

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open Cyc (E)
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a b : ℝ}

/-! ## The portrait rays -/

/-- **The portrait rays** of the component, [Jas26b, Section 17.1 and 17.2]. They form one cycle of `n` rays under `f`; they are
numbered by `ℤ/n` so that `f` takes the ray `j` to the ray `j + 1` and the ray `0` lands at `α_0` (so the ray `j` lands at `α_j`).
`pt j d μ` is the point of depth `d` (potential `2^{-d}`) of the ray `j` at the parameter `ψ_H(μ)`, `μ ∈ D`. ACCEPTED: the
Böttcher coordinate at parameters of `M`, its holomorphic dependence on the parameter, the landing of the rays at the repelling
cycle and its stability on `H` (Douady-Hubbard, Milnor); `|c| ≤ 2` on `M`. -/
structure Rays (Z : Cyc C Λ) (A : Vert Z) where
  pt : ℤ → ℝ → ℂ → ℂ
  per : ∀ j, pt (j + Z.n) = pt j
  dyn : ∀ j d, ∀ s : ℂ, s.re < Λ → ‖1 + exp s‖ < 1 → f (Z.c s) (pt j d (1 + exp s)) = pt (j + 1) (d - 1) (1 + exp s)
  cont : ∀ j, ContinuousOn (fun p : ℝ × ℂ => pt j p.1 p.2) {p | ‖p.2‖ < 1}
  diff : ∀ j d, ∀ μ : ℂ, ‖μ‖ < 1 → DifferentiableAt ℂ (pt j d) μ
  green : ∀ j d, ∀ s : ℂ, s.re < Λ → ‖1 + exp s‖ < 1 → HasGreen (Z.c s) (pt j d (1 + exp s)) (2 ^ (-d))
  land : ∀ j, ∀ s : ℂ, s.re < Λ → ‖1 + exp s‖ < 1 → Tendsto (fun d => pt j d (1 + exp s)) atTop (𝓝 (A.α j s))
  c_le : ∀ s : ℂ, s.re < Λ → ‖1 + exp s‖ < 1 → ‖Z.c s‖ ≤ 2

/-- a satellite component near its root, with its vertices, portrait rays and the number `U` of Section 11 -/
structure Sat (C Λ : ℝ) where
  Z : Cyc C Λ
  A : Vert Z
  R : Rays Z A
  U : ℝ
  one_le : 1 ≤ U

/-- the point `w_ρ(tJ)`, of depth `n t J`, of the ray `j`, at `μ = e^{-1/J}` -/
noncomputable def Sat.p (X : Sat C Λ) (J t : ℝ) (j : ℤ) : ℂ := X.R.pt j (X.Z.n * t * J) (Real.exp (-1 / J))

/-- The conclusion of **Proposition 17.7 (entry)** for a class `𝓒` of components; proved in `prop_17_7` from the NEW inputs Lemma 6.5 and
Proposition 11.3(b): `C_{λ,J₀}` and `k_{λ,J₀}` are the same for all
components of the class. -/
def Entry (𝓒 : Set (Sat C Λ)) : Prop := ∀ lam : ℝ, 0 < lam → ∃ J₁ : ℝ, ∀ J₀, J₁ ≤ J₀ → ∃ (K : ℝ) (N : ℕ), ∀ X ∈ 𝓒, N ≤ X.Z.k →
  ∀ J ∈ Icc J₀ (2 * J₀), ∀ j, ∀ d : ℝ, X.Z.n * K * X.U ≤ d → X.R.pt j d (Real.exp (-1 / J)) ∈ X.Z.inside j (sJ J) lam

/-- "for `k` large and `J/U` large", uniformly in the components of the class -/
noncomputable def satLim (𝓒 : Set (Sat C Λ)) : Filter (Sat C Λ × ℝ) :=
  comap (fun x => x.1.Z.k) atTop ⊓ comap (fun x => x.2 / x.1.U) atTop ⊓ 𝓟 {x | x.1 ∈ 𝓒}

lemma eventually_sat {𝓒 : Set (Sat C Λ)} {p : Sat C Λ × ℝ → Prop} : (∀ᶠ x in satLim 𝓒, p x) ↔
    ∃ (N : ℕ) (K : ℝ), ∀ X ∈ 𝓒, N ≤ X.Z.k → ∀ J, K * X.U ≤ J → p (X, J) := by
  have hU : ∀ X : Sat C Λ, 0 < X.U := fun X => by linarith [X.one_le]
  constructor
  · intro h
    rw [satLim, eventually_inf_principal, Filter.Eventually, mem_inf_iff_superset] at h
    obtain ⟨A, ⟨A', hA', hA⟩, B, ⟨B', hB', hB⟩, hAB⟩ := h
    obtain ⟨N, hN⟩ := mem_atTop_sets.1 hA'
    obtain ⟨K, hK⟩ := mem_atTop_sets.1 hB'
    exact ⟨N, K, fun X hX hk J hJ => hAB ⟨hA (hN _ hk), hB (hK _ ((le_div_iff₀ (hU X)).2 hJ))⟩ hX⟩
  · rintro ⟨N, K, h⟩
    rw [satLim, eventually_inf_principal]
    have h1 : ∀ᶠ x : Sat C Λ × ℝ in comap (fun x => x.1.Z.k) atTop ⊓ comap (fun x => x.2 / x.1.U) atTop, N ≤ x.1.Z.k :=
      (tendsto_comap.mono_left inf_le_left).eventually_ge_atTop N
    have h2 : ∀ᶠ x : Sat C Λ × ℝ in comap (fun x => x.1.Z.k) atTop ⊓ comap (fun x => x.2 / x.1.U) atTop, K ≤ x.2 / x.1.U :=
      (tendsto_comap.mono_left inf_le_right).eventually_ge_atTop K
    filter_upwards [h1, h2] with x h3 h4 h5
    exact h x.1 h5 h3 x.2 (by rwa [le_div_iff₀ (hU _)] at h4)

/-- cutoffs for `k` and `J` are cutoffs for `k` and `J/U`, as `U ≥ 1` -/
lemma sat_of_real {𝓒 : Set (Sat C Λ)} {p : Cyc C Λ → ℝ → Prop} (h : ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k →
    ∀ J, J₀ ≤ J → p Z J) : ∀ᶠ x in satLim 𝓒, p x.1.Z x.2 := by
  obtain ⟨N, J₀, h1, H⟩ := h
  refine eventually_sat.2 ⟨N, J₀, fun X _ hk J hJ => H X.Z hk J (le_trans ?_ hJ)⟩
  nlinarith [X.one_le]

lemma sat_J {𝓒 : Set (Sat C Λ)} (r : ℝ) : ∀ᶠ x in satLim 𝓒, r ≤ x.2 :=
  sat_of_real (p := fun _ J => r ≤ J) ⟨0, max 1 r, le_max_left _ _, fun _ _ _ hJ => (le_max_right _ _).trans hJ⟩

lemma sat_s {𝓒 : Set (Sat C Λ)} : ∀ᶠ x in satLim 𝓒, (sJ x.2).re < Λ := by
  obtain ⟨N, J₀, h1, H⟩ := real_cutoff (lim_s (C := C) Λ)
  exact sat_of_real (p := fun _ J => (sJ J).re < Λ) ⟨N, J₀, h1, fun Z hk J hJ => H Z hk J hJ 0⟩

namespace Rays
variable {A : Vert Z} (R : Rays Z A)

lemma iter (j : ℤ) (d : ℝ) (hs : s.re < Λ) (hs' : ‖1 + exp s‖ < 1) (l : ℕ) :
    (f (Z.c s))^[l] (R.pt j d (1 + exp s)) = R.pt (j + l) (d - l) (1 + exp s) := by
  induction l with
  | zero => simp
  | succ l ih => rw [Function.iterate_succ_apply', ih, R.dyn _ _ s hs hs']; push_cast; congr 1 <;> ring

lemma movseq (j : ℤ) (d : ℝ) : MovSeq Z fun m => R.pt j (d - Z.n * m) := by
  refine ⟨fun m => ⟨R.diff j _, fun s hs hs' hb => ?_⟩, fun m s hs hs' => ?_⟩
  · have := (R.green j (d - Z.n * m) s hs hs').eq_zero hb
    exact (Real.rpow_pos_of_pos two_pos _).ne' this
  · rw [F, R.iter _ _ hs hs', R.per]; congr 1; push_cast; ring

end Rays

lemma pt_congr {A : Vert Z} (R : Rays Z A) {j j' : ℤ} (h : (Z.n : ℤ) ∣ j' - j) : R.pt j' = R.pt j := by
  obtain ⟨m, hm⟩ := h
  have key : ∀ (m : ℕ) (j : ℤ), R.pt (j + Z.n * m) = R.pt j := fun m => by
    induction m with
    | zero => intro j; simp
    | succ m ih => intro j; rw [← ih j, ← R.per (j + Z.n * m)]; congr 1; push_cast; ring
  obtain ⟨m, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [show j' = j + Z.n * m by linarith]; exact key m j
  · rw [show j = j' + Z.n * m by linarith]; exact (key m j').symm

/-! ## Proposition 17.9(a): the levels -/

/-- **Proposition 17.9(a), upper bound** (the depth test) -/
lemma level_upper (hC : 0 < C) (hS : Schottky) (𝓒 : Set (Sat C Λ)) {lam η : ℝ} (hl : 0 < lam) (hη : 0 < η) :
    ∀ᶠ x in satLim 𝓒, ∀ j, ∀ t ≤ lam - η, x.1.p x.2 t j ∉ x.1.Z.inside j (sJ x.2) lam := by
  have h1 := sat_of_real (𝓒 := 𝓒) (lemma_17_2_d (C := C) (Λ := Λ) hC hS hl (half_pos hη))
  filter_upwards [h1, sat_s, sat_J 1] with x h2 hs hJ j t ht hin
  obtain ⟨X, J⟩ := x
  simp only at h2 hs hJ hin
  have hJ0 : 0 < J := by linarith
  have h3 := one_add_exp_sJ hJ0
  have h4 := X.R.green j (X.Z.n * t * J) _ hs h3.2
  rw [h3.1] at h4
  have h5 := h2 (X.R.c_le _ hs h3.2) j _ hin _ h4
  rw [Real.rpow_le_rpow_left_iff one_lt_two] at h5
  have hn : (0 : ℝ) < X.Z.n := by exact_mod_cast X.Z.n_pos
  have h6 : X.Z.n * ((lam - η / 2) * J) - X.Z.n * t * J = X.Z.n * J * (lam - η / 2 - t) := by ring
  have h7 : 0 < X.Z.n * J * (lam - η / 2 - t) := mul_pos (mul_pos hn hJ0) (by linarith)
  linarith

/-- **Proposition 17.9(a), lower bound** -/
lemma level_lower (hC : 0 < C) (hS : Schottky) {𝓒 : Set (Sat C Λ)} (hE : Entry 𝓒) {lam η : ℝ} (hl : 0 < lam) (hη : 0 < η) :
    ∀ᶠ x in satLim 𝓒, ∀ j, ∀ t ≥ lam + η, x.1.p x.2 t j ∈ x.1.Z.inside j (sJ x.2) lam := by
  set δ := min lam η / 20
  have hm : 0 < min lam η := lt_min hl hη
  have hδ : 0 < δ := by positivity
  have hδl : 20 * δ ≤ lam := by simp only [δ]; linarith [min_le_left lam η]
  have hδη : 20 * δ ≤ η := by simp only [δ]; linarith [min_le_right lam η]
  obtain ⟨N₁, J₁, h1, H1⟩ := lemma_17_8 (C := C) (Λ := Λ) hC hS (lam := lam) (δ := δ) hδ (by linarith)
  obtain ⟨J₂, H2⟩ := hE (lam + 2 * δ) (by linarith)
  obtain ⟨N₃, J₃, h3, H3⟩ := good_real (C := C) (Λ := Λ) hC hS (a := lam / 4) (c := lam / 2) (b := 2 * lam) (by linarith) (by linarith)
    (by linarith)
  set J₀ := max J₁ (max J₂ J₃)
  have hJ₀1 : J₁ ≤ J₀ := le_max_left _ _
  have hJ₀2 : J₂ ≤ J₀ := (le_max_left _ _).trans (le_max_right _ _)
  have hJ₀3 : J₃ ≤ J₀ := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨K, N₂, H2⟩ := H2 J₀ hJ₀2
  have hcol := sat_of_real (𝓒 := 𝓒) (p := fun Z J => ∀ A : Vert Z, Collars A (sJ J) (lam / 4) (lam / 2) (2 * lam))
    (collars_real (C := C) (Λ := Λ) hC hS (by linarith) (by linarith) (by linarith))
  obtain ⟨N₄, K₄, H4⟩ := eventually_sat.1 (hcol.and sat_s)
  refine eventually_sat.2 ⟨max N₁ (max N₂ (max N₃ N₄)), max J₀ (max (2 * K / η) K₄), fun X hX hk J hJ j t ht => ?_⟩
  simp only [max_le_iff] at hk
  have hU := X.one_le
  have q1 : J₀ ≤ J := by nlinarith [mul_le_mul_of_nonneg_right (le_max_left J₀ (max (2 * K / η) K₄)) (by linarith : 0 ≤ X.U)]
  have q2 : 2 * K / η * X.U ≤ J :=
    (mul_le_mul_of_nonneg_right ((le_max_left _ _).trans (le_max_right J₀ _)) (by linarith)).trans hJ
  have q3 : K₄ * X.U ≤ J := (mul_le_mul_of_nonneg_right ((le_max_right _ _).trans (le_max_right J₀ _)) (by linarith)).trans hJ
  obtain ⟨hcol, hs⟩ := H4 X hX hk.2.2.2 J q3
  have col := hcol X.A
  simp only at hs
  have hJ0 : 0 < J := by linarith
  have hn : (0 : ℝ) < X.Z.n := by exact_mod_cast X.Z.n_pos
  have hlI : lam ∈ Icc (lam / 2) (2 * lam) := ⟨by linarith, by linarith⟩
  have hsJ := one_add_exp_sJ hJ0
  -- the part of the ray from the point to the vertex
  set S := (fun t' : ℝ => X.p J t' j) '' Ici t
  have hpc : Continuous fun t' : ℝ => X.p J t' j := by
    refine ContinuousOn.comp_continuous (X.R.cont j) (f := fun t' : ℝ => ((X.Z.n * t' * J, (Real.exp (-1 / J) : ℂ)) : ℝ × ℂ))
      (by fun_prop) (fun t' => ?_)
    have := hsJ.2; rwa [hsJ.1] at this
  have hSc : IsPreconnected S := isPreconnected_Ici.image _ hpc.continuousOn
  have hαS : X.A.α j (sJ J) ∈ closure S := by
    have h5 := X.R.land j _ hs hsJ.2
    rw [hsJ.1] at h5
    have h6 : Tendsto (fun t' : ℝ => X.Z.n * t' * J) atTop atTop :=
      (tendsto_id.const_mul_atTop hn).atTop_mul_const hJ0
    refine mem_closure_of_tendsto (h5.comp h6) ?_
    filter_upwards [eventually_ge_atTop t] with t' ht' using ⟨t', ht', rfl⟩
  have hSc' : IsPreconnected (insert (X.A.α j (sJ J)) S) :=
    hSc.subset_closure (subset_insert _ _) (insert_subset hαS subset_closure)
  refine Collars.conn_inside (i := j) (lam := lam) hSc' ?_ (mem_insert _ _) ((col.α_iff j j lam hlI (by linarith)).2 (Same.refl j))
    (mem_insert_of_mem _ ⟨t, mem_Ici.2 le_rfl, rfl⟩)
  rw [Set.disjoint_left]
  rintro z (rfl | ⟨t', ht', rfl⟩) hz
  · exact col.good.fixed_off j hlI (X.A.fixed hs j) hz
  · -- the descent
    obtain ⟨ω, hω, he⟩ := hz
    have ht'' : lam + η ≤ t' := le_trans ht ht'
    obtain ⟨L', hL', m, hm, ω', h5, h6⟩ := H1 X.Z hk.1 J₀ hJ₀1 J q1 _ (X.R.movseq j (X.Z.n * t' * J)) j ω
      (by rw [hω]; constructor <;> linarith) (by simpa [Sat.p] using he)
    have h7 : X.Z.n * K * X.U ≤ X.Z.n * t' * J - X.Z.n * m := by
      have h8 : K * X.U ≤ η / 2 * J := by
        have e : 2 * K / η * X.U = 2 * (K * X.U) / η := by ring
        rw [e, div_le_iff₀ hη] at q2; linarith
      have h9 : η / 2 * J ≤ t' * J - m := by
        have : (lam + η) * J ≤ t' * J := by gcongr
        have : 5 * δ * J ≤ η / 2 * J := by gcongr; linarith
        nlinarith
      have := mul_le_mul_of_nonneg_left (h8.trans h9) hn.le
      calc _ = X.Z.n * (K * X.U) := by ring
        _ ≤ _ := this
        _ = _ := by ring
    have h8 := H2 X hX hk.2.1 L' ⟨hL'.1, hL'.2.le⟩ j _ h7
    rw [h5] at h8
    have G := H3 X.Z hk.2.2.1 L' (hJ₀3.trans hL'.1)
    exact Set.disjoint_left.1 (G.lower j (lam := lam + 2 * δ) (lam' := ω'.im) ⟨by linarith, by linarith⟩ (by linarith [h6.2])
      (by linarith [h6.1])) ⟨ω', rfl, rfl⟩ h8

/-- **Proposition 17.9(a), the level**: `w_ρ(tJ)` has level `t + o(1)`, uniformly for `t` in a compact interval. -/
lemma level_close (hC : 0 < C) (hS : Schottky) {𝓒 : Set (Sat C Λ)} (hE : Entry 𝓒) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∀ᶠ x in satLim 𝓒, ∀ t ∈ Icc a b, ∀ j, ∃ ω : ℂ, |ω.im - t| ≤ ε ∧ x.1.p x.2 t j = x.1.Z.par j (sJ x.2) ω := by
  rcases lt_or_ge b a with hba | hab
  · exact Eventually.of_forall fun x t ht => absurd (ht.1.trans ht.2) (not_le.2 hba)
  set η := min ε (a / 4) / 2
  have hη : 0 < η := by positivity
  have hη1 : 2 * η ≤ ε := by simp only [η]; linarith [min_le_left ε (a / 4)]
  have hη2 : 2 * η ≤ a / 4 := by simp only [η]; linarith [min_le_right ε (a / 4)]
  obtain ⟨M, hM⟩ := exists_nat_gt ((b + 2 * η) / η + 1)
  have hgrid : ∀ᶠ x in satLim 𝓒, ∀ r ∈ Finset.range M, 0 < r →
      (∀ j, ∀ t ≤ r * η - η, x.1.p x.2 t j ∉ x.1.Z.inside j (sJ x.2) (r * η)) ∧
      ∀ j, ∀ t ≥ r * η + η, x.1.p x.2 t j ∈ x.1.Z.inside j (sJ x.2) (r * η) := by
    refine (Filter.eventually_all_finset _).2 fun r _ => ?_
    by_cases hr : 0 < r
    · have hr' : (0 : ℝ) < r := by exact_mod_cast hr
      filter_upwards [level_upper hC hS 𝓒 (lam := r * η) (by positivity) hη, level_lower hC hS hE (lam := r * η) (by positivity) hη]
        with x h1 h2 _ using ⟨h1, h2⟩
    · exact Eventually.of_forall fun _ h => absurd h hr
  have hgood := sat_of_real (𝓒 := 𝓒) (good_real (C := C) (Λ := Λ) hC hS (a := a / 4) (c := a / 2) (b := b + a) (by linarith) (by linarith)
    (by linarith))
  filter_upwards [hgrid, hgood] with x h1 G t ht j
  have r1 : ((⌊(t - η) / η⌋₊ : ℕ) : ℝ) * η ≤ t - η := by
    have := Nat.floor_le (show 0 ≤ (t - η) / η from div_nonneg (by linarith [ht.1]) hη.le)
    rwa [le_div_iff₀ hη] at this
  have r2 : t - η < (((⌊(t - η) / η⌋₊ : ℕ) : ℝ) + 1) * η := by
    have := Nat.lt_floor_add_one ((t - η) / η); rwa [div_lt_iff₀ hη] at this
  have r3 : t + η ≤ ((⌈(t + η) / η⌉₊ : ℕ) : ℝ) * η := by
    have := Nat.le_ceil ((t + η) / η); rwa [div_le_iff₀ hη] at this
  have r4 : ((⌈(t + η) / η⌉₊ : ℕ) : ℝ) < (t + η) / η + 1 := Nat.ceil_lt_add_one (div_nonneg (by linarith [ht.1]) hη.le)
  have r4' : ((⌈(t + η) / η⌉₊ : ℕ) : ℝ) * η < t + 2 * η := by
    have := mul_lt_mul_of_pos_right r4 hη
    rw [add_mul, div_mul_cancel₀ _ hη.ne'] at this; linarith
  set r := ⌊(t - η) / η⌋₊
  set r' := ⌈(t + η) / η⌉₊
  have hr'M : r' < M := by
    have : (r' : ℝ) < M := by
      refine r4.trans (lt_trans ?_ hM)
      have : (t + η) / η < (b + 2 * η) / η := div_lt_div_of_pos_right (by linarith [ht.2]) hη
      linarith
    exact_mod_cast this
  have hrr : r < r' := by
    have : (r : ℝ) * η < r' * η := by linarith
    exact_mod_cast lt_of_mul_lt_mul_right this hη.le
  have hr0 : 0 < r := by
    have : (0 : ℝ) < r := by
      by_contra h; push Not at h
      nlinarith [ht.1]
    exact_mod_cast this
  have h2 := (h1 r (Finset.mem_range.2 (hrr.trans hr'M)) hr0).2 j t (by linarith)
  have h3 := (h1 r' (Finset.mem_range.2 hr'M) (hr0.trans hrr)).1 j t (by linarith)
  obtain ⟨lam, hl, ω, hω, he⟩ := G.between j (l₁ := r * η) (l₂ := r' * η) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    (by linarith) (by linarith [ht.2]) h2 h3
  exact ⟨ω, by rw [hω, abs_le]; constructor <;> linarith [hl.1, hl.2], he⟩

/-- **Proposition 17.9(a), the position**: `w_ρ(tJ)` is near the middle at level `t` of an edge at `α`. -/
lemma position (hC : 0 < C) (hS : Schottky) {𝓒 : Set (Sat C Λ)} (hE : Entry 𝓒) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∀ᶠ x in satLim 𝓒, ∀ t ∈ Icc a b, ∀ j, ∃ i, x.1.Z.Same j i ∧ ∃ ω : ℂ, ‖ω - (π + t * I)‖ ≤ ε ∧
      x.1.p x.2 t j = x.1.Z.par i (sJ x.2) ω := by
  set η := min (ε / 2) (a / 2)
  have hη : 0 < η := by positivity
  have hη1 : η ≤ ε / 2 := min_le_left _ _
  have hη2 : η ≤ a / 2 := min_le_right _ _
  have h1 := sat_of_real (𝓒 := 𝓒) (lemma_17_3 (C := C) (Λ := Λ) hC hS (a := a / 2) (b := b + a) (ε := ε / 2) (by linarith) (by positivity))
  filter_upwards [h1, level_close hC hS hE (b := b) ha hη] with x h1 h2 t ht j
  obtain ⟨ω, h3, h4⟩ := h2 t ht j
  obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
  rw [par_shift] at h4
  rw [← him] at h3
  have h3' := abs_le.1 h3
  have hmov : Mov x.1.Z (x.1.R.pt j (x.1.Z.n * t * x.2)) := by simpa using (x.1.R.movseq j (x.1.Z.n * t * x.2)).mov 0
  have h5 := (h1 _ hmov (j + m * x.1.Z.h) ω₁.re hre ω₁.im ⟨by linarith [ht.1], by linarith [ht.2]⟩
    (by rw [re_add_im]; exact h4)).1.1
  refine ⟨j + m * x.1.Z.h, Same.shift j m, ω₁, ?_, h4⟩
  refine (norm_le_abs_re_add_abs_im _).trans ?_
  have e1 : (ω₁ - (π + t * I)).re = ω₁.re - π := by simp
  have e2 : (ω₁ - (π + t * I)).im = ω₁.im - t := by simp
  rw [e1, e2]; linarith

end Cyc
end MLC.Near
