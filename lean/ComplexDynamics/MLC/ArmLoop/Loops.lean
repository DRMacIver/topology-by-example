/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.NoWinding

@[expose] public section

/-! # ArmLoop, Loops

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartF

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section Loop

/-! ## 6. The loop -/

/-- `x` and `y` are joined by a path of length at most `S`; `P` is a universal covering. -/
def Near (P : ℂ → ℂ) (S : ℝ) (x y : ℂ) : Prop := ∃ u v : ℂ, ‖u‖ < 1 ∧ ‖v‖ < 1 ∧ P u = x ∧ P v = y ∧ dd u v ≤ S

lemma Near.symm {P : ℂ → ℂ} {S : ℝ} {x y : ℂ} (h : Near P S x y) : Near P S y x := by
  obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := h
  exact ⟨v, u, h2, h1, h4, h3, by rwa [dd_comm]⟩

lemma Near.at {Y : Set ℂ} {P : ℂ → ℂ} (hP : Univ Y P) {S : ℝ} {u : ℂ} (hu : ‖u‖ < 1) {y : ℂ} (h : Near P S (P u) y) :
    ∃ v : ℂ, ‖v‖ < 1 ∧ P v = y ∧ dd u v ≤ S := by
  obtain ⟨u', v', h1, h2, h3, h4, h5⟩ := h
  obtain ⟨γ, k1, k2, k3, k4, k5⟩ := transfer hP hP h1 hu h3.symm
  exact ⟨γ v', mem_ball1.1 (k2 (mem_ball1.2 h2)), by rw [k3 _ h2, h4], by rw [← k4, k5 _ _ h1 h2]; exact h5⟩

lemma Near.trans {Y : Set ℂ} {P : ℂ → ℂ} (hP : Univ Y P) {S S' : ℝ} {x y z : ℂ} (h : Near P S x y) (h' : Near P S' y z) :
    Near P (S + S') x z := by
  obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := h
  rw [← h4] at h'
  obtain ⟨w, k1, k2, k3⟩ := h'.at hP h2
  exact ⟨u, w, h1, k1, h3, k2, (dd_tri h1 h2 k1).trans (by linarith)⟩

lemma Near.mono {P : ℂ → ℂ} {S S' : ℝ} {x y : ℂ} (h : Near P S x y) (hS : S ≤ S') : Near P S' x y := by
  obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := h
  exact ⟨u, v, h1, h2, h3, h4, h5.trans hS⟩

/-- The open ball of radius `s` about `p` in the metric of which `P` is the universal covering. -/
def Bl (P : ℂ → ℂ) (p : ℂ) (s : ℝ) : Set ℂ := {z | ∃ a b : ℂ, ‖a‖ < 1 ∧ ‖b‖ < 1 ∧ P a = p ∧ P b = z ∧ dd a b < s}

/-- the disk of hyperbolic radius `s` about `a` is connected -/
lemma dd_ball {a : ℂ} (ha : ‖a‖ < 1) {s : ℝ} (hs : 0 < s) : IsConnected {b : ℂ | ‖b‖ < 1 ∧ dd a b < s} := by
  have h0 : IsConnected (mob a '' {b : ℂ | ‖b‖ < 1 ∧ dd 0 b < s}) := by
    refine IsConnected.image ⟨⟨0, show _ ∧ _ from ⟨by simp, by rwa [dd_self]⟩⟩, ?_⟩ _ ((differentiableOn_mob ha).continuousOn.mono fun b hb => mem_ball1.2 hb.1)
    refine Convex.isPreconnected ?_
    have : {b : ℂ | ‖b‖ < 1 ∧ dd 0 b < s} = {b : ℂ | ‖b‖ < 1 ∧ ‖b‖ < (Real.exp s - 1) / (Real.exp s + 1)} := by
      ext b; refine and_congr_right fun hb => ?_
      have := Real.exp_pos s
      rw [← Real.exp_lt_exp, exp_dd_zero hb, Pick.E, div_lt_iff₀ (by linarith), lt_div_iff₀ (by linarith)]
      constructor <;> intro h <;> nlinarith
    rw [this]
    have h2 : {b : ℂ | ‖b‖ < 1 ∧ ‖b‖ < (Real.exp s - 1) / (Real.exp s + 1)} = ball 0 1 ∩ ball 0 ((Real.exp s - 1) / (Real.exp s + 1)) := by
      ext b; simp
    rw [h2]; exact (convex_ball _ _).inter (convex_ball _ _)
  convert h0 using 1
  ext b; constructor
  · rintro ⟨h1, h2⟩
    exact ⟨mob (-a) b, ⟨mob_neg_lt ha h1, by rwa [← dd_mob]⟩, mob_neg_mob ha h1⟩
  · rintro ⟨c, ⟨h1, h2⟩, rfl⟩
    refine ⟨norm_mob_lt ha h1, ?_⟩
    have := dd_mob_mob ha (x := 0) (y := c) (by simp) h1
    rw [mob_zero] at this; rwa [this]

lemma Bl_eq {Y : Set ℂ} {P : ℂ → ℂ} (hP : Univ Y P) {a : ℂ} (ha : ‖a‖ < 1) (s : ℝ) : Bl P (P a) s = P '' {b : ℂ | ‖b‖ < 1 ∧ dd a b < s} := by
  ext z; constructor
  · rintro ⟨a', b, h1, h2, h3, h4, h5⟩
    obtain ⟨γ, k1, k2, k3, k4, k5⟩ := transfer hP hP h1 ha h3.symm
    exact ⟨γ b, ⟨mem_ball1.1 (k2 (mem_ball1.2 h2)), by rw [← k4, k5 _ _ h1 h2]; exact h5⟩, by rw [k3 _ h2, h4]⟩
  · rintro ⟨b, ⟨h1, h2⟩, rfl⟩
    exact ⟨a, b, ha, h1, rfl, rfl, h2⟩

lemma Bl_conn {Y : Set ℂ} {P : ℂ → ℂ} (hP : Univ Y P) {a : ℂ} (ha : ‖a‖ < 1) {s : ℝ} (hs : 0 < s) : IsConnected (Bl P (P a) s) := by
  rw [Bl_eq hP ha]
  exact (dd_ball ha hs).image _ (hP.diff.continuousOn.mono fun b hb => mem_ball1.2 hb.1)

/-- A piecewise smooth path on `[0, 1]`: between the finitely many points of `T` it is continuously differentiable up to the ends, with
nonvanishing derivative. -/
def PwSmooth (J : ℝ → ℂ) : Prop := ContinuousOn J (Icc 0 1) ∧ ∃ T : Finset ℝ, ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → Disjoint (Ioo a b) (T : Set ℝ) →
  ContDiffOn ℝ 1 J (Icc a b) ∧ ∀ t ∈ Icc a b, derivWithin J (Icc a b) t ≠ 0

/-- The hyperbolic length of `J` in `X`. -/
noncomputable def len (X : Set ℂ) (J : ℝ → ℂ) : ℝ≥0∞ := ∫⁻ t in Icc (0 : ℝ) 1, ENNReal.ofReal (lam X (J t) * ‖deriv J t‖)

/-- The unbounded component of the complement of the closure of `V`. -/
def outer (V : Set ℂ) : Set ℂ := {z | z ∈ (closure V)ᶜ ∧ ¬ Bornology.IsBounded (connectedComponentIn (closure V)ᶜ z)}

/-- **The outer boundary of a finite union of balls.** NEW, PROVED (`OuterB.outerBoundary`; an argument of the proof of [Jas26b, Proposition 11.6], p. 57: "We choose the
radii generically, so that all intersections, also self-intersections, are transverse and no three arcs pass through a point. … So the
outer boundary of `V` is a piecewise smooth Jordan curve"). It is a statement of elementary plane topology without dynamics:
`E` is any finite set with two points, `N` any finite set in `Y = ℂ \ E`, the balls are those of the hyperbolic metric of `Y`, and a circle of
radius `s` in the universal covering has length `2 π sinh s`. -/
def OuterBoundary : Prop := ∀ (E : Set ℂ), E.Finite → E.Nontrivial → ∀ P : ℂ → ℂ, Univ Eᶜ P → ∀ (N : Finset ℂ), (N : Set ℂ) ⊆ Eᶜ → ∀ R : ℝ, 0 < R →
  IsConnected (⋃ p ∈ N, Bl P p R) → ∃ s : ℂ → ℝ, (∀ p ∈ N, R ≤ s p ∧ s p ≤ R + 1) ∧ ∃ J : ℝ → ℂ, PwSmooth J ∧ J 0 = J 1 ∧ InjOn J (Ico 0 1) ∧
    (∀ t ∈ Icc (0 : ℝ) 1, (∃ p ∈ N, ∃ a b : ℂ, ‖a‖ < 1 ∧ ‖b‖ < 1 ∧ P a = p ∧ P b = J t ∧ dd a b = s p) ∧
      J t ∉ ⋃ p ∈ N, Bl P p (s p) ∧ J t ∈ closure (outer (⋃ p ∈ N, Bl P p (s p)))) ∧
    (∀ z ∈ ⋃ p ∈ N, Bl P p (s p), wind J z = 1 ∨ wind J z = -1) ∧
    len Eᶜ J ≤ ENNReal.ofReal (N.card * (2 * π * Real.sinh (R + 1)))

lemma sub_of_frontier {S O : Set ℂ} (hS : IsPreconnected S) (hO : IsOpen O) (hm : (S ∩ O).Nonempty) (hd : ∀ z ∈ S, z ∉ frontier O) : S ⊆ O :=
  hS.subset_left_of_subset_union hO isClosed_closure.isOpen_compl (disjoint_left.2 fun _ hz hz' => hz' (subset_closure hz))
    (fun z hz => by
      by_cases h : z ∈ O
      · exact Or.inl h
      · exact Or.inr fun hc => hd z hz ⟨hc, by rwa [hO.interior_eq]⟩) hm

/-- the outer region does not meet a bounded open set whose boundary lies in `V` -/
lemma outer_disjoint {V O : Set ℂ} (hO : IsOpen O) (hOb : Bornology.IsBounded O) (hf : frontier O ⊆ V) : Disjoint (closure (outer V)) O := by
  rw [disjoint_comm, disjoint_left]
  intro z hz hzc
  obtain ⟨x, hx, hxo⟩ := mem_closure_iff.1 hzc O hO hz
  refine hxo.2 (hOb.subset ?_)
  exact sub_of_frontier isPreconnected_connectedComponentIn hO ⟨x, mem_connectedComponentIn hxo.1, hx⟩ fun v hv hvf =>
    connectedComponentIn_subset _ _ hv (subset_closure (hf hvf))

lemma lam_unit' {l l' d e : ℝ} (h1 : l * (d * (e * (1 / 4))) ≤ 2) (h2 : l' * d = 2 / e) (hd : 0 < d) (he : 0 < e) : l ≤ 4 * l' := by
  rw [eq_div_iff he.ne'] at h2
  refine le_of_mul_le_mul_right ?_ (mul_pos hd he)
  calc _ = 4 * (l * (d * (e * (1 / 4)))) := by ring
    _ ≤ 4 * 2 := by gcongr
    _ = _ := by rw [← h2]; ring

/-- the density increases at most by a constant factor (`coth (1/2)` in the paper, here `4`) from `Y` to a set that contains the unit ball
of `Y` -/
lemma lam_unit {Y Ω : Set ℂ} {P : ℂ → ℂ} (hP : Univ Y P) (hY : IsOpen Y) {u : ℂ} (hu : ‖u‖ < 1) (hsub : Bl P (P u) 1 ⊆ Ω) :
    lam Ω (P u) ≤ 4 * lam Y (P u) := by
  -- the unit ball has radius `tanh (1/2) ≥ 1/4`
  have hq : ∀ z : ℂ, ‖z‖ < 1 → ‖mob u (1 / 4 * z)‖ < 1 ∧ P (mob u (1 / 4 * z)) ∈ Ω := fun z hz => by
    have h1 : ‖1 / 4 * z‖ < 1 / 4 := by rw [norm_mul]; norm_num; linarith
    have h2 := norm_mob_lt hu (h1.trans (by norm_num))
    refine ⟨h2, hsub ⟨u, _, hu, h2, rfl, rfl, ?_⟩⟩
    have h3 := dd_mob_mob hu (x := 0) (y := 1 / 4 * z) (by simp) (by linarith)
    rw [mob_zero] at h3
    rw [h3, ← Real.exp_lt_exp, exp_dd_zero (by linarith)]
    have := Real.exp_one_gt_d9
    refine lt_trans ?_ this
    rw [Pick.E, div_lt_iff₀ (by linarith)]; linarith
  have hd : HasDerivAt (fun z : ℂ => P (mob u (1 / 4 * z))) (deriv P u * (((1 - ‖u‖ ^ 2 : ℝ) : ℂ) * (1 / 4))) 0 := by
    have h1 : HasDerivAt (fun z : ℂ => 1 / 4 * z) (1 / 4) 0 := by
      have := (hasDerivAt_id' (0 : ℂ)).const_mul (1 / 4 : ℂ); rwa [mul_one] at this
    have h0 : (1 / 4 : ℂ) * 0 = 0 := mul_zero _
    have h2 : HasDerivAt (fun z : ℂ => mob u (1 / 4 * z)) (((1 - ‖u‖ ^ 2 : ℝ) : ℂ) * (1 / 4)) 0 :=
      HasDerivAt.comp_of_eq (h₂ := mob u) (h := fun z : ℂ => 1 / 4 * z) 0 (hasDerivAt_mob u) h1 h0.symm
    have h3 : HasDerivAt P (deriv P u) u := (hP.diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball1.2 hu))).hasDerivAt
    exact HasDerivAt.comp_of_eq (h₂ := P) (h := fun z : ℂ => mob u (1 / 4 * z)) 0 h3 h2 (by simp only [h0, mob_zero])
  have hm : MapsTo (fun z : ℂ => 1 / 4 * z) (ball 0 1) (ball 0 1) := fun z hz => by
    rw [mem_ball1] at hz ⊢; rw [norm_mul]; norm_num; linarith
  have hdiff : DifferentiableOn ℂ (fun z : ℂ => P (mob u (1 / 4 * z))) (ball 0 1) :=
    hP.diff.comp (g := P) (f := fun z : ℂ => mob u (1 / 4 * z)) ((differentiableOn_mob hu).comp (g := mob u) (f := fun z : ℂ => 1 / 4 * z)
      (by fun_prop) hm) fun z hz => mem_ball1.2 (hq z (mem_ball1.1 hz)).1
  have h1 := lam_mul_le hdiff (X := Ω) (fun z hz => (hq z (mem_ball1.1 hz)).2) (t := 0) (by simp)
  have h2 := hP.lam_mul hY (mem_ball1.2 hu)
  rw [hd.deriv] at h1
  have hp := Pick.pos hu
  have hn : ‖deriv P u * (((1 - ‖u‖ ^ 2 : ℝ) : ℂ) * (1 / 4))‖ = ‖deriv P u‖ * ((1 - ‖u‖ ^ 2) * (1 / 4)) := by
    rw [norm_mul, norm_mul, norm_real, Real.norm_of_nonneg hp.le]; norm_num
  rw [hn, mul_zero, mob_zero, norm_zero] at h1
  exact lam_unit' (h1.trans (by norm_num)) h2 (norm_pos_iff.2 (hP.deriv_ne u (mem_ball1.2 hu))) hp

end Loop
end MLC.ArmLoop

end PartF

section PartG

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section LoopThm

lemma isConnected_Sh {M : ℕ} (hM : 0 < M) : IsConnected (Sh M) := by
  obtain ⟨ρ, hρ0, hρ⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ρ ^ M = 1 / 2 := by
    refine ⟨(1 / 2 : ℝ) ^ ((M : ℝ)⁻¹), by positivity, Real.rpow_inv_natCast_pow (by norm_num) hM.ne'⟩
  have hcirc : sphere (0 : ℂ) ρ ⊆ Sh M := fun b hb => by
    left; rw [norm_pow, mem_sphere_zero_iff_norm.1 hb, hρ]
  have hsc : IsConnected (sphere (0 : ℂ) ρ) := by
    refine ⟨NormedSpace.sphere_nonempty.2 hρ0.le, (isPreconnected_sphere ?_ 0 ρ)⟩
    rw [rank_real_complex]; norm_num
  obtain ⟨b₀, hb₀⟩ := hsc.1
  refine ⟨⟨b₀, hcirc hb₀⟩, isPreconnected_of_forall b₀ fun b hb => ?_⟩
  rcases id hb with h | ⟨t, ht, h⟩
  · refine ⟨_, hcirc, hb₀, mem_sphere_zero_iff_norm.2 ?_, hsc.2⟩
    rw [norm_pow] at h
    exact (pow_left_inj₀ (norm_nonneg _) hρ0.le hM.ne').1 (h.trans hρ.symm)
  · have hb0 := (Sh_norm hM hb).2
    have hbn := norm_pos_iff.2 hb0
    have hbt : ‖b‖ ^ M = t := by rw [← norm_pow, h, norm_real, Real.norm_of_nonneg (by linarith [ht.1])]
    have hle : ρ ≤ ‖b‖ := (pow_le_pow_iff_left₀ hρ0.le hbn.le hM.ne').1 (by rw [hρ, hbt]; exact ht.1)
    set f : ℝ → ℂ := fun x => (x : ℂ) * b with hf
    have hfc : Continuous f := by fun_prop
    have hseg : f '' Icc (ρ / ‖b‖) 1 ⊆ Sh M := by
      rintro _ ⟨x, hx, rfl⟩
      have hx0 : 0 ≤ x := le_trans (by positivity) hx.1
      right
      refine ⟨x ^ M * t, ⟨?_, ?_⟩, by simp only [hf]; rw [mul_pow, h]; push_cast; ring⟩
      · have : ρ ≤ x * ‖b‖ := (div_le_iff₀ hbn).1 hx.1
        rw [← hbt, ← mul_pow, ← hρ]; gcongr
      · have := pow_le_one₀ (n := M) hx0 hx.2
        nlinarith [ht.1, ht.2]
    have hone : ρ / ‖b‖ ≤ 1 := (div_le_one hbn).2 hle
    have he : f (ρ / ‖b‖) ∈ sphere (0 : ℂ) ρ := by
      rw [mem_sphere_zero_iff_norm]; simp only [hf]
      rw [norm_mul, norm_real, Real.norm_of_nonneg (by positivity)]; field_simp
    refine ⟨sphere 0 ρ ∪ f '' Icc (ρ / ‖b‖) 1, union_subset hcirc hseg, Or.inl hb₀, Or.inr ⟨1, ⟨hone, le_rfl⟩, by simp [hf]⟩, ?_⟩
    exact hsc.2.union _ he ⟨_, ⟨le_rfl, hone⟩, rfl⟩ (isPreconnected_Icc.image _ hfc.continuousOn)

/-- a branch of `log (g - w)` on the closed disk -/
lemma exists_log_disk {g : ℂ → ℂ} (hg : ContinuousOn g (closedBall 0 1)) {w : ℂ} (hw : ∀ b : ℂ, ‖b‖ ≤ 1 → g b ≠ w) :
    ∃ ℓ : ℂ → ℂ, ContinuousOn ℓ (closedBall 0 1) ∧ ∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = g b - w := by
  -- the radial retraction
  set ret : ℂ → ℂ := fun z => (((max 1 ‖z‖)⁻¹ : ℝ) : ℂ) * z with hret
  have hpos : ∀ z : ℂ, 0 < max 1 ‖z‖ := fun z => lt_max_of_lt_left one_pos
  have hrc : Continuous ret := (continuous_ofReal.comp (Continuous.inv₀ (by fun_prop) fun z => (hpos z).ne')).mul continuous_id
  have hrn : ∀ z, ‖ret z‖ ≤ 1 := fun z => by
    simp only [hret]; rw [norm_mul, norm_real, Real.norm_of_nonneg (inv_nonneg.2 (hpos z).le), inv_mul_le_iff₀ (hpos z), mul_one]
    exact le_max_right _ _
  have hre : ∀ z : ℂ, ‖z‖ ≤ 1 → ret z = z := fun z hz => by simp [hret, max_eq_left hz]
  have hgc : Continuous fun z => g (ret z) := hg.comp_continuous hrc fun z => mem_closedBall_zero_iff.2 (hrn z)
  have hsc : IsSimplyConnected (univ : Set ℂ) := by
    have : ContractibleSpace (univ : Set ℂ) := convex_univ.contractibleSpace univ_nonempty
    unfold IsSimplyConnected; infer_instance
  obtain ⟨L, h1, h2⟩ := Complex.exists_continuousOn_eqOn_exp_comp (X := ℂ) (U := univ) hsc isOpen_univ
    (g := fun z => g (ret z) - w) (hgc.sub continuous_const).continuousOn (by rintro ⟨z, -, hz⟩; exact hw _ (hrn z) (sub_eq_zero.1 hz))
  exact ⟨L, h1.mono (subset_univ _), fun b hb => by have := h2 (mem_univ b); simp only [Function.comp, hre b hb] at this; exact this⟩

/-- **[Jas26b, Proposition 11.6], the construction of the curve.** Given the net, the distances and the bound for winding numbers. -/
theorem loop_of_net (hO : OuterBoundary) {E : Set ℂ} (hE : E.Finite) (hE' : E.Nontrivial) {P : ℂ → ℂ} (hP : Univ Eᶜ P)
    {g : ℂ → ℂ} {M : ℕ} (hM : 0 < M) (hg : ContinuousOn g (closedBall 0 1)) (hgY : ∀ b ∈ Sh M, g b ∈ Eᶜ) {ρ : ℝ} (hρ : 0 ≤ ρ)
    {N : Finset ℂ} (hN : (N : Set ℂ) ⊆ Sh M) (hnet : ∀ b ∈ Sh M, ∃ b' ∈ N, Near P 1 (g b) (g b'))
    {Pl : Set ℂ} (hPo : IsOpen Pl) (hPb : Bornology.IsBounded Pl) (hPc : IsConnected Pl) (hΓ : ∀ z ∈ frontier Pl, ∃ b ∈ Sh M, Near P ρ z (g b))
    {ι : Type*} {w : ι → ℂ} {Δ : ι → Set ℂ} (hwE : ∀ i, w i ∈ E) (hgw : ∀ i, ∀ b : ℂ, ‖b‖ ≤ 1 → g b ≠ w i)
    (hΔ : ∀ i, IsPreconnected (Δ i)) (hΔw : ∀ i, w i ∈ Δ i) (hsep : ∀ i, ∀ z ∈ Δ i, ∀ b ∈ Sh M, ¬ Near P (ρ + 5) z (g b))
    (hnw : ∀ i, ∀ Φ ℓ : ℂ → ℂ, ContinuousOn Φ (ball 0 1) → (∀ z : ℂ, ‖z‖ < 1 → exp (Φ z) = P z - w i) → ContinuousOn ℓ (closedBall 0 1) →
      (∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = g b - w i) → ∀ u v b b' : ℂ, ‖u‖ < 1 → ‖v‖ < 1 → b ∈ Sh M → b' ∈ Sh M → P u = g b → P v = g b' →
        dd u v ≤ 2 * ρ + 7 → Φ v - Φ u = ℓ b' - ℓ b) :
    ∃ J : ℝ → ℂ, PwSmooth J ∧ J 0 = J 1 ∧ InjOn J (Ico 0 1) ∧ (∀ t ∈ Icc (0 : ℝ) 1, J t ∈ (closure Pl ∪ ⋃ i, Δ i)ᶜ) ∧
      (∀ z ∈ closure Pl, wind J z = 1 ∨ wind J z = -1) ∧ (∀ i, ∀ z ∈ Δ i, wind J z = 0) ∧
      len (closure Pl ∪ ⋃ i, Δ i)ᶜ J ≤ 4 * ENNReal.ofReal (N.card * (2 * π * Real.sinh (ρ + 3))) := by
  classical
  have hYo : IsOpen Eᶜ := hE.isClosed.isOpen_compl
  have hYc : IsPreconnected Eᶜ := (isPathConnected_compl hE).isConnected.isPreconnected
  have hsub : Sh M ⊆ closedBall 0 1 := fun b hb => mem_closedBall_zero_iff.2 (Sh_norm hM hb).1
  have hsurj := hP.surj hYo hYc
  -- the net in the plane
  set N' : Finset ℂ := N.image g with hN'
  have hN'Y : (N' : Set ℂ) ⊆ Eᶜ := fun z hz => by
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hz; exact hgY b (hN hb)
  have hcover : ∀ b ∈ Sh M, ∃ b' ∈ N, g b' ∈ N' ∧ Near P 1 (g b') (g b) := fun b hb => by
    obtain ⟨b', h1, h2⟩ := hnet b hb; exact ⟨b', h1, Finset.mem_image_of_mem _ h1, h2.symm⟩
  have hballc : ∀ p ∈ N', IsConnected (Bl P p (ρ + 2)) := fun p hp => by
    obtain ⟨a, ha, rfl⟩ := hsurj p (hN'Y hp); exact Bl_conn hP (mem_ball1.1 ha) (by linarith)
  have hself : ∀ p ∈ N', p ∈ Bl P p (ρ + 2) := fun p hp => by
    obtain ⟨a, ha, rfl⟩ := hsurj p (hN'Y hp)
    exact ⟨a, a, mem_ball1.1 ha, mem_ball1.1 ha, rfl, rfl, by rw [dd_self]; linarith⟩
  have hconn : IsConnected (⋃ p ∈ N', Bl P p (ρ + 2)) := by
    have hS : IsConnected (g '' Sh M) := (isConnected_Sh hM).image _ (hg.mono hsub)
    have hSV : g '' Sh M ⊆ ⋃ p ∈ N', Bl P p (ρ + 2) := by
      rintro _ ⟨b, hb, rfl⟩
      obtain ⟨b', -, h1, u, v, h2, h3, h4, h5, h6⟩ := hcover b hb
      exact mem_biUnion h1 ⟨u, v, h2, h3, h4, h5, by linarith⟩
    obtain ⟨x₀, hx₀⟩ := hS.1
    refine ⟨⟨x₀, hSV hx₀⟩, isPreconnected_of_forall x₀ fun z hz => ?_⟩
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hz
    have hpS : p ∈ g '' Sh M := by obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hp; exact ⟨b, hN hb, rfl⟩
    exact ⟨g '' Sh M ∪ Bl P p (ρ + 2), union_subset hSV (subset_biUnion_of_mem (u := fun p => Bl P p (ρ + 2)) hp), Or.inl hx₀, Or.inr hzp,
      hS.2.union p hpS (hself p hp) (hballc p hp).2⟩
  obtain ⟨s, hs, J, hJs, h01, hinj, hJ, hJw, hJl⟩ := hO E hE hE' P hP N' hN'Y (ρ + 2) (by linarith) hconn
  set V := ⋃ p ∈ N', Bl P p (s p) with hV
  have hJc := hJs.1
  have hinV : ∀ {z b : ℂ}, b ∈ Sh M → Near P (ρ + 0) z (g b) → z ∈ V := fun {z b} hb hz => by
    obtain ⟨b', -, h1, h2⟩ := hcover b hb
    obtain ⟨u, v, h3, h4, h5, h6, h7⟩ := Near.trans hP h2 hz.symm
    exact mem_biUnion h1 ⟨u, v, h3, h4, h5, h6, by linarith [(hs _ h1).1]⟩
  have hfV : frontier Pl ⊆ V := fun z hz => by
    obtain ⟨b, hb, h⟩ := hΓ z hz; exact hinV hb (by rwa [add_zero])
  -- a net point near each point of the curve
  have hnear : ∀ t ∈ Icc (0 : ℝ) 1, ∃ b ∈ Sh M, Near P (ρ + 3) (J t) (g b) := fun t ht => by
    obtain ⟨⟨p, hp, a, b, h1, h2, h3, h4, h5⟩, -, -⟩ := hJ t ht
    have hp' := (hs p hp).2
    obtain ⟨b₀, hb₀, rfl⟩ := Finset.mem_image.1 hp
    exact ⟨b₀, hN hb₀, b, a, h2, h1, h4, h3, by rw [dd_comm, h5]; linarith⟩
  -- the unit ball about a point of the curve
  have hunit : ∀ t ∈ Icc (0 : ℝ) 1, Bl P (J t) 1 ⊆ (closure Pl ∪ ⋃ i, Δ i)ᶜ := fun t ht => by
    obtain ⟨⟨p, hp, a, b, -, h2, -, h4, -⟩, hJV, hJo⟩ := hJ t ht
    have hfr : ∀ z ∈ Bl P (J t) 1, z ∉ frontier Pl := fun z hz hf => by
      obtain ⟨b₀, hb₀, h⟩ := hΓ z hf
      obtain ⟨b', -, k1, k2⟩ := hcover b₀ hb₀
      have k3 := Near.trans hP k2 h.symm
      obtain ⟨u, v, m1, m2, m3, m4, m5⟩ := k3
      obtain ⟨x, y, l1, l2, l3, l4, l5⟩ := hz
      obtain ⟨y', n1, n2, n3⟩ := Near.at hP m2 (S := dd y x) (y := J t) ⟨y, x, l2, l1, by rw [l4, m4], l3, le_rfl⟩
      refine hJV (mem_biUnion k1 ⟨u, y', m1, n1, m3, n2, ?_⟩)
      have := dd_tri m1 m2 n1
      rw [dd_comm] at l5
      linarith [(hs _ k1).1]
    have hout : Bl P (J t) 1 ⊆ (closure Pl)ᶜ := by
      have hbc : IsConnected (Bl P (J t) 1) := by rw [← h4]; exact Bl_conn hP h2 one_pos
      have hJb : J t ∈ Bl P (J t) 1 := ⟨b, b, h2, h2, h4, h4, by rw [dd_self]; exact one_pos⟩
      have hJP : J t ∉ Pl := disjoint_left.1 (outer_disjoint hPo hPb hfV) hJo
      intro z hz hzc
      have hzP : z ∈ Pl := by
        by_contra h; exact hfr z hz ⟨hzc, by rwa [hPo.interior_eq]⟩
      exact hJP (sub_of_frontier hbc.2 hPo ⟨z, hz, hzP⟩ hfr hJb)
    intro z hz hz'
    rcases hz' with h | h
    · exact hout hz h
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h
      obtain ⟨b₀, hb₀, k⟩ := hnear t ht
      obtain ⟨x, y, l1, l2, l3, l4, l5⟩ := hz
      exact hsep i z hi b₀ hb₀ ((Near.trans hP (S := 1) ⟨y, x, l2, l1, l4, l3, by rw [dd_comm]; exact l5.le⟩ k).mono (by linarith))
  have hJY : ∀ t ∈ Icc (0 : ℝ) 1, ∃ u : ℂ, ‖u‖ < 1 ∧ P u = J t := fun t ht => by
    obtain ⟨⟨p, hp, a, b, -, h2, -, h4, -⟩, -, -⟩ := hJ t ht; exact ⟨b, h2, h4⟩
  have hJΩ : ∀ t ∈ Icc (0 : ℝ) 1, J t ∈ (closure Pl ∪ ⋃ i, Δ i)ᶜ := fun t ht => by
    obtain ⟨u, h1, h2⟩ := hJY t ht
    exact hunit t ht ⟨u, u, h1, h1, h2, h2, by rw [dd_self]; exact one_pos⟩
  refine ⟨J, hJs, h01, hinj, hJΩ, fun z hz => ?_, fun i z hz => ?_, ?_⟩
  · -- the piece is inside
    have hne : (frontier Pl).Nonempty := by
      rw [nonempty_frontier_iff]
      refine ⟨hPc.1, fun h => ?_⟩
      rw [h] at hPb
      exact NormedSpace.unbounded_univ ℝ ℂ hPb
    obtain ⟨y, hy⟩ := hne
    rw [wind_const hJc h01 hPc.closure.2 (fun q hq t ht h => hJΩ t ht (Or.inl (h ▸ hq))) hz hy.1]
    exact hJw y (hfV hy)
  · -- the disks are outside
    rw [wind_const hJc h01 (hΔ i) (fun q hq t ht h => hJΩ t ht (Or.inr (mem_iUnion.2 ⟨i, h ▸ hq⟩))) hz (hΔw i)]
    obtain ⟨Φ, hΦd, hΦe⟩ := exists_logP hP (w := w i) fun h => h (hwE i)
    have hΦ : ContinuousOn Φ (ball 0 1) := fun z hz => (hΦd z (mem_ball1.1 hz)).continuousAt.continuousWithinAt
    obtain ⟨ℓ, hℓ, hℓe⟩ := exists_log_disk hg (hgw i)
    -- lift the curve
    have hJc' : Continuous fun t : unitInterval => J t := hJc.comp_continuous continuous_subtypeVal fun t => t.2
    obtain ⟨u₀, hu₀, hu₀'⟩ := hJY 0 ⟨le_rfl, zero_le_one⟩
    obtain ⟨δ, hδc, hδ1, hδP, hδ0⟩ := hP.path_lift hYo hJc' (fun t => by
      obtain ⟨u, h1, h2⟩ := hJY t t.2; rw [← h2]; exact hP.maps (mem_ball1.2 h1)) hu₀ hu₀'
    choose b hb hbn using fun t : unitInterval => hnear t t.2
    have : ∀ t : unitInterval, ∃ a : ℂ, ‖a‖ < 1 ∧ P a = g (b t) ∧ dd (δ t) a ≤ ρ + 3 := fun t =>
      Near.at hP (hδ1 t) (by rw [hδP t]; exact hbn t)
    choose a ha haP had using this
    have hcomp : ∀ t t' : unitInterval, ∀ x : ℂ, ‖x‖ < 1 → P x = g (b t) → dd (δ t') x ≤ ρ + 3 + 1 → Φ x - ℓ (b t) = Φ (a t') - ℓ (b t') :=
      fun t t' x hx hxP hd => by
        have h1 := dd_tri (ha t') (hδ1 t') hx
        rw [dd_comm (a t') (δ t')] at h1
        have := hnw i Φ ℓ hΦ hΦe hℓ hℓe (a t') x (b t') (b t) (ha t') hx (hb t') (hb t) (haP t') hxP (by linarith [had t'])
        linear_combination this
    have hlc : IsLocallyConstant fun t : unitInterval => Φ (a t) - ℓ (b t) := by
      rw [IsLocallyConstant.iff_eventually_eq]
      intro t
      have hc : ContinuousAt (fun t' : unitInterval => dd (δ t) (δ t')) t := by
        have h1 := dd_continuousOn.comp_continuous (f := fun t' : unitInterval => (δ t, δ t')) (by fun_prop)
          fun t' => ⟨mem_ball1.2 (hδ1 _), mem_ball1.2 (hδ1 _)⟩
        exact h1.continuousAt
      have h0 : dd (δ t) (δ t) < 1 := by rw [dd_self]; exact one_pos
      filter_upwards [hc.eventually_lt_const h0] with t' ht'
      exact hcomp t' t (a t') (ha t') (haP t') (by have := dd_tri (hδ1 t) (hδ1 t') (ha t'); linarith [had t'])
    have hconst : Φ (a 1) - ℓ (b 1) = Φ (a 0) - ℓ (b 0) := hlc.apply_eq_of_preconnectedSpace 1 0
    -- the deck transformation from the start to the end
    obtain ⟨γ, k1, k2, k3, k4, k5⟩ := transfer hP hP (hδ1 0) (hδ1 1) (by rw [hδP, hδP]; exact h01.symm)
    have h2 := hcomp 0 1 (γ (a 0)) (mem_ball1.1 (k2 (mem_ball1.2 (ha 0)))) (by rw [k3 _ (ha 0), haP])
      (by rw [← k4, k5 _ _ (hδ1 0) (ha 0)]; linarith [had 0])
    have h3 : Φ (γ (δ 0)) - Φ (γ (a 0)) = Φ (δ 0) - Φ (a 0) :=
      log_unique (S := ball (0 : ℂ) 1) (convex_ball _ _).isPreconnected (L₁ := fun z => Φ (γ z)) (hΦ.comp k1.continuousOn k2) hΦ
        (fun z hz => by rw [hΦe _ (mem_ball1.1 (k2 hz)), hΦe _ (mem_ball1.1 hz), k3 z (mem_ball1.1 hz)])
        (mem_ball1.2 (ha 0)) (mem_ball1.2 (hδ1 0))
    rw [k4] at h3
    have h4 : Φ (δ 1) = Φ (δ 0) := by linear_combination h3 + h2 + hconst
    have h5 := wind_eq (J := J) (q := w i) (L := fun t => Φ (δ (projIcc 0 1 zero_le_one t)))
      ((hΦ.comp_continuous hδc fun t => mem_ball1.2 (hδ1 t)).comp continuous_projIcc).continuousOn
      (fun t ht => by rw [hΦe _ (hδ1 _), hδP, projIcc_of_mem _ ht])
    have e1 : projIcc (0 : ℝ) 1 zero_le_one 1 = 1 := projIcc_right zero_le_one
    have e0 : projIcc (0 : ℝ) 1 zero_le_one 0 = 0 := projIcc_left zero_le_one
    simp only [e1, e0, h4, sub_self] at h5
    exact (mul_eq_zero.1 h5.symm).resolve_left two_pi_I_ne_zero
  · -- the length
    have hJl' : len Eᶜ J ≤ ENNReal.ofReal (N.card * (2 * π * Real.sinh (ρ + 3))) := by
      refine hJl.trans (ENNReal.ofReal_le_ofReal ?_)
      rw [show ρ + 2 + 1 = ρ + 3 by ring]
      have h1 : (N'.card : ℝ) ≤ N.card := by exact_mod_cast Finset.card_image_le
      have h2 : 0 ≤ Real.sinh (ρ + 3) := Real.sinh_nonneg_iff.2 (by linarith)
      have := Real.pi_pos
      exact mul_le_mul_of_nonneg_right h1 (by positivity)
    refine le_trans ?_ (mul_le_mul_right hJl' 4)
    rw [len, len, ← lintegral_const_mul' (4 : ℝ≥0∞) _ (by norm_num)]
    refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
    obtain ⟨u, h1, h2⟩ := hJY t ht
    have h3 := lam_unit (Ω := (closure Pl ∪ ⋃ i, Δ i)ᶜ) hP hYo h1 (by rw [h2]; exact hunit t ht)
    rw [h2] at h3
    rw [show (4 : ℝ≥0∞) = ENNReal.ofReal 4 by norm_num, ← ENNReal.ofReal_mul (by norm_num)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right h3 (norm_nonneg _)

end LoopThm
end MLC.ArmLoop

end PartG
