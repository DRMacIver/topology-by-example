/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Cycles

@[expose] public section

/-! # LemmaA2, Dichotomy

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 9. Cusp charts: what is taken from Sections 2 and 3 of the nearly-neutral paper -/

/-- The spacing of `e` in the finite set `E`. -/
noncomputable def esp (E : Finset ℂ) (e : ℂ) : ℝ := infDist e ((E : Set ℂ) \ {e})

/-- **Hyperbolic geometry of the planes `ℂ \ E`**, `E` finite with at least two points (Appendix A.1;
[Jas26d, 2.1]). `χ E e` is the cusp chart at `e ∈ E` on the unit disk and `lam E` the density of the hyperbolic
metric. A structure of this kind is constructed in `cuspTheory` from `Cusp.Uniformization`. -/
structure CuspTheory where
  χ : Finset ℂ → ℂ → ℂ → ℂ
  lam : Finset ℂ → ℂ → ℝ
  /-- the cusp chart is holomorphic on the unit disk and takes the value `e` at `0` -/
  diff : ∀ E e, 2 ≤ E.card → e ∈ E → DifferentiableOn ℂ (χ E e) (ball 0 1)
  zero : ∀ E e, 2 ≤ E.card → e ∈ E → χ E e 0 = e
  /-- it maps the punctured disk into `ℂ \ E` ... -/
  omits : ∀ E e, 2 ≤ E.card → e ∈ E → ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → χ E e t ∉ E
  /-- ... and is a covering there: inverse branches exist on every disk in `ℂ \ E` (monodromy theorem) -/
  lift : ∀ (E : Finset ℂ) (e : ℂ), 2 ≤ E.card → e ∈ E → ∀ (x : ℂ) (r : ℝ), Disjoint (ball x r) (E : Set ℂ) →
    ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → χ E e t ∈ ball x r → ∃ σ : ℂ → ℂ, DifferentiableOn ℂ σ (ball x r) ∧
      MapsTo σ (ball x r) (ball 0 1) ∧ σ (χ E e t) = t ∧ ∀ y ∈ ball x r, χ E e (σ y) = y
  deriv_ne : ∀ E e, 2 ≤ E.card → e ∈ E → ∀ t ∈ ball (0 : ℂ) 1, deriv (χ E e) t ≠ 0
  /-- the inclusion of `ℂ \ E'` into `ℂ \ E` lifts, so the cusp radius decreases (Schwarz's lemma) -/
  mono : ∀ E E' e, 2 ≤ E.card → e ∈ E → E ⊆ E' → ‖deriv (χ E' e) 0‖ ≤ ‖deriv (χ E e) 0‖
  lam_nonneg : ∀ E z, 0 ≤ lam E z
  lam_cont : ∀ E, 2 ≤ E.card → ContinuousOn (lam E) (E : Set ℂ)ᶜ
  /-- the cusp chart is a local isometry from the metric `|dt| / (|t| log(1/|t|))` -/
  isometry : ∀ E e, 2 ≤ E.card → e ∈ E → ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 →
    lam E (χ E e t) * ‖deriv (χ E e) t‖ = 1 / (‖t‖ * Real.log (1 / ‖t‖))
  /-- Gauss-Bonnet: the area is `2π(#E - 1)` -/
  area : ∀ E : Finset ℂ, 2 ≤ E.card →
    ∫⁻ z in (E : Set ℂ)ᶜ, ENNReal.ofReal (lam E z ^ 2) = ENNReal.ofReal (2 * π * (E.card - 1))

namespace CuspTheory
variable (T : CuspTheory)

/-- The cusp radius `R_e^E`. -/
noncomputable def R (E : Finset ℂ) (e : ℂ) : ℝ := ‖deriv (T.χ E e) 0‖

/-- The cost `C_e(V) = log(R_e^E / R_e^{E ∪ V})`; here `E' = E ∪ V`. -/
noncomputable def cost (E E' : Finset ℂ) (e : ℂ) : ℝ := Real.log (T.R E e / T.R E' e)

variable {T}
lemma R_pos {E : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) : 0 < T.R E e :=
  norm_pos_iff.2 (T.deriv_ne E e hE he 0 (mem_ball_self one_pos))

lemma R_mono {E E' : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) (h : E ⊆ E') : T.R E' e ≤ T.R E e :=
  T.mono E E' e hE he h

lemma cost_nonneg {E E' : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) (h : E ⊆ E') : 0 ≤ T.cost E E' e :=
  Real.log_nonneg ((one_le_div (R_pos (hE.trans (Finset.card_le_card h)) (h he))).2 (R_mono hE he h))

lemma R_eq_cost {E E' : Finset ℂ} {e : ℂ} (hE : 2 ≤ E.card) (he : e ∈ E) (h : E ⊆ E') :
    T.R E e = T.R E' e * Real.exp (T.cost E E' e) := by
  have h1 : 0 < T.R E' e := R_pos (hE.trans (Finset.card_le_card h)) (h he)
  rw [cost, Real.exp_log (div_pos (R_pos hE he) h1), mul_div_cancel₀ _ h1.ne']

end CuspTheory

open Classical in
/-- The full preimage `f⁻¹(E)`. -/
noncomputable def preim (c : ℂ) (E : Finset ℂ) : Finset ℂ :=
  E.image (Quad.rt c) ∪ E.image fun z => -Quad.rt c z

lemma mem_preim {c : ℂ} {E : Finset ℂ} {z : ℂ} : z ∈ preim c E ↔ f c z ∈ E := by
  classical
  simp only [preim, Finset.mem_union, Finset.mem_image]
  constructor
  · rintro (⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩)
    · rwa [Quad.f_eq, Quad.rt_sq, sub_add_cancel]
    · rwa [Quad.f_eq, neg_sq, Quad.rt_sq, sub_add_cancel]
  · intro h
    rcases Quad.rt_cases (rfl : f c z = f c z) with h1 | h1
    · exact Or.inl ⟨_, h, h1⟩
    · exact Or.inr ⟨_, h, by rw [h1, neg_neg]⟩

section one
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p)

open Classical in
/-- The cycle as a finite set. -/
noncomputable def bfin : Finset ℂ := Finset.univ.image B.b

lemma mem_bfin {z : ℂ} : z ∈ bfin B ↔ z ∈ pts B := by simp [bfin, pts]

lemma coe_bfin : (bfin B : Set ℂ) = pts B := by ext; exact mem_bfin B

lemma card_bfin : (bfin B).card = p := by
  classical
  rw [bfin, Finset.card_image_of_injective _ B.inj, Finset.card_univ, ZMod.card]

lemma esp_bfin (m : ℕ) : esp (bfin B) (pt B m) = sp B m := by rw [esp, sp, coe_bfin]

/-- `L ≤ K`, where `L` is the ratio of the two smallest moduli of points of `B`, counted with multiplicity. -/
def RatioLe (K : ℝ) : Prop := ∃ i k, i ≠ k ∧ (∀ m, ‖B.b i‖ ≤ ‖B.b m‖) ∧ ‖B.b k‖ ≤ K * ‖B.b i‖

/-- **Transport along `B`** with constants `ρ₀`, `C` (Appendix A.1). -/
structure Transport (ρ₀ C : ℝ) : Prop where
  inj : ∀ m l, 1 ≤ l → l ≤ p → InjOn (f c)^[l] (ball (pt B m) (ρ₀ * sp B m))
  bound : ∀ m l, 1 ≤ l → l ≤ p → ∀ z ∈ ball (pt B m) (ρ₀ * sp B m),
    (f c)^[l] z ∈ ball (pt B (m + l)) (sp B (m + l) / 3) ∧
    C⁻¹ * (‖z - pt B m‖ / sp B m) ≤ ‖(f c)^[l] z - pt B (m + l)‖ / sp B (m + l) ∧
    ‖(f c)^[l] z - pt B (m + l)‖ / sp B (m + l) ≤ C * (‖z - pt B m‖ / sp B m)
  back : ∀ m l, 1 ≤ l → l ≤ p → ∃ J : ℂ → ℂ, DifferentiableOn ℂ J (ball (pt B (m + l)) (ρ₀ * sp B (m + l))) ∧
    InjOn J (ball (pt B (m + l)) (ρ₀ * sp B (m + l))) ∧ J (pt B (m + l)) = pt B m ∧
    ∀ w ∈ ball (pt B (m + l)) (ρ₀ * sp B (m + l)), (f c)^[l] (J w) = w ∧ J w ∈ ball (pt B m) (sp B m / 3) ∧
      C⁻¹ * (‖w - pt B (m + l)‖ / sp B (m + l)) ≤ ‖J w - pt B m‖ / sp B m ∧
      ‖J w - pt B m‖ / sp B m ≤ C * (‖w - pt B (m + l)‖ / sp B (m + l))

/-- Condition (A.4), with the size bound on `Y`: `Y ⊇ B`, `#Y ≤ 2p` and `f(Y) ∪ {c} ⊆ Y ∪ {v}`. -/
structure Adds (Y : Finset ℂ) (v : ℂ) : Prop where
  sub : bfin B ⊆ Y
  card : Y.card ≤ 2 * p
  inv : ∀ y ∈ Y, f c y = v ∨ f c y ∈ Y
  crit : c = v ∨ c ∈ Y

/-- `dist(b_m, Y \ B) ≥ ε s_m` for at least one `m`. -/
def Apart (Y : Finset ℂ) (ε : ℝ) : Prop := ∃ m, ∀ y ∈ Y, y ∉ pts B → ε * sp B m ≤ ‖y - pt B m‖

end one

open Classical in
/-- **The results of [Jas26d, Sections 2 and 3] that are used**, for `d = 2`, stated for the cusp charts of `T`. The
statements of 3.2 and 3.4 are given there for sequences; here they are in the equivalent form with `ε`. This is not a
hypothesis of the main theorems: it is proved in `cuspLemmas` from `MLC/Cusps.lean`. -/
structure CuspLemmas (T : CuspTheory) : Prop where
  /-- Lemma 2.1(a), (b) -/
  l21 : ∃ C₀ u : ℝ, 1 ≤ C₀ ∧ 0 < u ∧ u < 1 ∧ ∀ E e, 2 ≤ E.card → e ∈ E →
    esp E e ≤ T.R E e ∧ T.R E e ≤ C₀ * esp E e ∧ InjOn (T.χ E e) (ball 0 u) ∧
      MapsTo (T.χ E e) (ball 0 u) (ball e (esp E e / 3))
  /-- Lemma 2.2, (2.2): the cost of one point `v`; `e'` is a point of `E` nearest to `v` -/
  l22 : ∃ C₁ : ℝ, 0 ≤ C₁ ∧ ∀ (E : Finset ℂ) (v e' : ℂ), 2 ≤ E.card → v ∉ E → e' ∈ E → (∀ e ∈ E, ‖v - e'‖ ≤ ‖v - e‖) →
    ∑ e ∈ E.erase e', T.cost E (insert v E) e ≤ C₁ ∧
    T.cost E (insert v E) e' ≤ max 0 (Real.log (esp E e' / ‖v - e'‖)) + C₁
  /-- Lemma 2.3 -/
  l23 : ∀ a : ℝ, 0 < a → a < 1 → ∃ C k : ℝ, 1 ≤ C ∧ 0 < k ∧ ∀ E e, 2 ≤ E.card → e ∈ E → ∀ t : ℂ, ‖t‖ ≤ a →
    ‖T.χ E e t - e‖ ≤ C * esp E e ∧ ∀ e' ∈ E, e' ≠ e → k * ‖e - e'‖ ≤ ‖T.χ E e t - e'‖
  /-- the first identity of (2.3), at any point `z ≠ 0` with `f(z) ∈ E`, `c ∈ E` ((2.3) has it at the points of the
  cycle; the proof of Proposition 4.4 uses it along the critical orbit) -/
  cover : ∀ (c : ℂ) (E : Finset ℂ), 2 ≤ E.card → c ∈ E → ∀ z, z ≠ 0 → f c z ∈ E →
    ‖2 * z‖ * T.R (preim c E) z = T.R E (f c z)
  /-- the same at the critical point, where the local degree is `2` (proof of Proposition 4.4) -/
  cover_zero : ∀ (c : ℂ) (E : Finset ℂ), 2 ≤ E.card → c ∈ E → T.R (preim c E) 0 ^ 2 = T.R E c
  /-- Lemma 2.4(b) with (2.3): the bound (A.3) for the costs of `c` and of the full preimage, relative to `B` -/
  l24 : ∃ C₂ : ℝ, ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p) (K : ℝ), 2 ≤ p → B.mult ≠ 0 → 1 ≤ K → RatioLe B K →
    ∑ i, (T.cost (bfin B) (insert c (bfin B)) (B.b i) +
      T.cost (bfin B) (preim c (insert c (bfin B))) (B.b i)) ≤ Real.log ‖B.mult‖ + 4 * Real.log K + 2 * C₂
  /-- Lemma 2.5 with (2.4): transport along `B` -/
  l25 : ∀ K : ℝ, 1 ≤ K → ∃ ρ₀ C : ℝ, 0 < ρ₀ ∧ ρ₀ < 1 / 3 ∧ 1 ≤ C ∧ ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p),
    2 ≤ p → B.mult ≠ 0 → ‖B.mult‖ ≤ 2 → RatioLe B K → Transport B ρ₀ C
  /-- Proposition 3.2: a point that is unseen from `S` has small total cost at `S` -/
  p32 : ∀ ε : ℝ, 0 < ε → ∃ a : ℝ, 0 < a ∧ a < 1 ∧ ∀ (E S : Finset ℂ) (v : ℂ), 2 ≤ E.card → S ⊆ E → v ∉ E →
    (∀ e ∈ S, ∀ t : ℂ, ‖t‖ < a → T.χ E e t ≠ v) → ∑ e ∈ S, T.cost E (insert v E) e ≤ ε
  /-- Proposition 3.4: if the costs vanish, the iterates are close to rotations in the cusp charts -/
  p34 : ∀ h ε : ℝ, 0 < h → h < 1 → 0 < ε → ∃ τ : ℝ, 0 < τ ∧ ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p)
    (E E' : Finset ℂ), 2 ≤ p → |‖B.mult‖ - 1| < τ → bfin B ⊆ E → E ⊆ E' → c ∈ E' → (∀ e ∈ E, f c e ∈ E') →
    ∑ i, T.cost E E' (B.b i) ≤ τ → ∀ m l, 1 ≤ l → l ≤ p → ∃ (Φ : ℂ → ℂ) (ζ : ℂ), ‖ζ‖ = 1 ∧
      DifferentiableOn ℂ Φ (ball 0 h) ∧ InjOn Φ (ball 0 h) ∧ MapsTo Φ (ball 0 h) (ball 0 1) ∧
      (∀ t ∈ ball (0 : ℂ) h, (f c)^[l] (T.χ E (pt B m) t) = T.χ E (pt B (m + l)) (Φ t)) ∧
      (∀ t ∈ ball (0 : ℂ) h, ‖Φ t - ζ * t‖ + ‖deriv Φ t - ζ‖ ≤ ε) ∧
      (l = p → ζ = B.mult / ‖B.mult‖)

/-! ## 10. The two cases -/

/-- The conclusion of the first case for one member. -/
def FirstAt (T : CuspTheory) {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (ε ε' : ℝ) : Prop :=
  ∀ (Y : Finset ℂ) (v : ℂ), Adds B Y v → Apart B Y ε → v ∉ Y ∧ ∃ m, ∃ t : ℂ, ‖t‖ ≤ 1 - ε' ∧ T.χ Y (pt B m) t = v

section seq
variable {ι : Type*} {l : Filter ι} {c : ι → ℂ} {p : ι → ℕ} [∀ n, NeZero (p n)]

/-- **First case.** -/
def FirstCase (T : CuspTheory) (l : Filter ι) (B : ∀ n, Cycle (c n) (p n)) : Prop :=
  ∀ ε > 0, ∃ ε' > 0, ε' < 1 ∧ ∀ᶠ n in l, FirstAt T (B n) ε ε'

/-- **Second case.** -/
def SecondCase (T : CuspTheory) (l : Filter ι) (B : ∀ n, Cycle (c n) (p n)) : Prop :=
  ∃ ε > 0, ∃ (Y : ι → Finset ℂ) (v : ι → ℂ), (∀ᶠ n in l, Adds (B n) (Y n) (v n) ∧ Apart (B n) (Y n) ε) ∧
    ((∀ᶠ n in l, v n ∈ Y n) ∨ (∀ᶠ n in l, v n ∉ Y n) ∧
      ∀ a < 1, ∀ᶠ n in l, ∀ m, ∀ t : ℂ, ‖t‖ < a → T.χ (Y n) (pt (B n) m) t ≠ v n)

end seq

/-- **The case distinction, with the diagonal choice.** Along every ultrafilter on `ℕ` that contains the tails, one
of the two cases holds. -/
theorem first_or_second (T : CuspTheory) {𝒰 : Ultrafilter ℕ} (h𝒰 : (𝒰 : Filter ℕ) ≤ atTop) {c : ℕ → ℂ} {p : ℕ → ℕ}
    [∀ n, NeZero (p n)] (B : ∀ n, Cycle (c n) (p n)) : FirstCase T 𝒰 B ∨ SecondCase T 𝒰 B := by
  classical
  by_contra hcon
  push Not at hcon
  obtain ⟨h1, h2⟩ := hcon
  unfold FirstCase at h1
  push Not at h1
  obtain ⟨ε, hε, h1⟩ := h1
  -- the members for which the conclusion fails with `ε' = 1/(q+2)`
  let bad : ℕ → ℕ → Finset ℂ → ℂ → Prop := fun q n Y v => Adds (B n) Y v ∧ Apart (B n) Y ε ∧
    (v ∈ Y ∨ ∀ m, ∀ t : ℂ, ‖t‖ ≤ 1 - 1 / ((q : ℝ) + 2) → T.χ Y (pt (B n) m) t ≠ v)
  have hA : ∀ q : ℕ, ∀ᶠ n in 𝒰, ∃ Y v, bad q n Y v := fun q => by
    have hq : (0 : ℝ) < 1 / ((q : ℝ) + 2) := by positivity
    have hq1 : 1 / ((q : ℝ) + 2) < 1 := by
      rw [div_lt_one (by positivity)]; linarith [(Nat.cast_nonneg q : (0 : ℝ) ≤ q)]
    have h3 := h1 _ hq hq1
    filter_upwards [h3] with n hn
    unfold FirstAt at hn
    push Not at hn
    obtain ⟨Y, v, h4, h5, h6⟩ := hn
    refine ⟨Y, v, h4, h5, ?_⟩
    by_cases hv : v ∈ Y
    · exact Or.inl hv
    · exact Or.inr (h6 hv)
  have hanti : ∀ q q' n Y v, q ≤ q' → bad q' n Y v → bad q n Y v := fun q q' n Y v hq ⟨h3, h4, h5⟩ => by
    refine ⟨h3, h4, h5.imp_right fun h6 m t ht => h6 m t (ht.trans ?_)⟩
    have : (q : ℝ) ≤ q' := by exact_mod_cast hq
    gcongr
  -- the diagonal choice
  let Q : ℕ → ℕ := fun n => Nat.findGreatest (fun q => ∃ Y v, bad q n Y v) n
  have hQ : ∀ q : ℕ, ∀ᶠ n in 𝒰, q ≤ Q n ∧ ∃ Y v, bad (Q n) n Y v := fun q => by
    filter_upwards [hA q, h𝒰 (eventually_ge_atTop q)] with n h3 h4
    exact ⟨Nat.le_findGreatest h4 h3, Nat.findGreatest_spec (P := fun q => ∃ Y v, bad q n Y v) h4 h3⟩
  have h3 : ∀ᶠ n in 𝒰, ∃ Yv : Finset ℂ × ℂ, bad (Q n) n Yv.1 Yv.2 := (hQ 0).mono fun n ⟨_, Y, v, h⟩ => ⟨(Y, v), h⟩
  obtain ⟨Yv, hYv⟩ := h3.choice
  refine h2 ⟨ε, hε, fun n => (Yv n).1, fun n => (Yv n).2, hYv.mono fun n h => ⟨h.1, h.2.1⟩, ?_⟩
  rcases 𝒰.em fun n => (Yv n).2 ∈ (Yv n).1 with h4 | h4
  · exact Or.inl h4
  · refine Or.inr ⟨h4, fun a ha => ?_⟩
    obtain ⟨q, hq⟩ := exists_nat_gt (1 / (1 - a))
    filter_upwards [hYv, h4, hQ q] with n h5 h6 h7 m t ht
    refine (h5.2.2.resolve_left h6) m t (ht.le.trans ?_)
    have h8 : (q : ℝ) ≤ Q n := by exact_mod_cast h7.1
    have h9 : 0 < 1 - a := by linarith
    have : 1 / ((Q n : ℝ) + 2) ≤ 1 - a := by
      rw [div_le_iff₀ (by positivity)]
      rw [div_lt_iff₀ h9] at hq
      nlinarith
    linarith

end MLC.Ident
