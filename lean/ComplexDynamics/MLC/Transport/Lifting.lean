/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Cusps
public import MLC.Delay
public import MLC.FiniteOrbit
public import MLC.LoopLength

@[expose] public section

/-! # Transport, Lifting

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 1. Continuous roots of `f_c^n (y) = x` -/

section Lifting
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

lemma f_eq (c z : ℂ) : f c z = z ^ 2 + c := rfl

/-- a square root through a given point -/
lemma exists_sqrt {S : Set V} (hS : IsOpen S) (hc : Convex ℝ S) {g : V → ℂ} (hg : ContinuousOn g S) (h0 : ∀ x ∈ S, g x ≠ 0)
    {a : V} (ha : a ∈ S) {b : ℂ} (hb : b ^ 2 = g a) :
    ∃ y : V → ℂ, ContinuousOn y S ∧ y a = b ∧ ∀ x ∈ S, y x ^ 2 = g x := by
  have : ContractibleSpace S := hc.contractibleSpace ⟨a, ha⟩
  have hs : IsSimplyConnected S := by unfold IsSimplyConnected; infer_instance
  obtain ⟨L, h1, h2⟩ := Complex.exists_continuousOn_eqOn_exp_comp hs hS hg (by rintro ⟨x, hx, h⟩; exact h0 x hx h)
  refine ⟨fun x => b * exp ((L x - L a) / 2), ?_, by simp, fun x hx => ?_⟩
  · exact continuousOn_const.mul ((h1.sub continuousOn_const).div_const 2).cexp
  · have e1 : exp (L x) = g x := h2 hx
    have e2 : exp (L a) = g a := h2 ha
    rw [mul_pow, ← exp_natCast_mul, hb, show ((2 : ℕ) : ℂ) * ((L x - L a) / 2) = L x - L a by push_cast; ring, exp_sub, e1, e2,
      mul_div_cancel₀ _ (h0 a ha)]

/-- continuous roots of `f_c^n (y) = x`, as long as `x` is not a critical value of `f_c^n` -/
lemma root_cont {S : Set V} (hS : IsOpen S) (hc : Convex ℝ S) {c : V → ℂ} (hcc : ContinuousOn c S) (n : ℕ) :
    ∀ {Γ : V → ℂ}, ContinuousOn Γ S → (∀ x ∈ S, ∀ l, 1 ≤ l → l ≤ n → Γ x ≠ (f (c x))^[l] 0) → ∀ {a : V}, a ∈ S → ∀ {b : ℂ},
      (f (c a))^[n] b = Γ a → ∃ G : V → ℂ, ContinuousOn G S ∧ G a = b ∧ ∀ x ∈ S, (f (c x))^[n] (G x) = Γ x := by
  induction n with
  | zero => intro Γ hΓ _ a _ b hb; exact ⟨Γ, hΓ, hb.symm, fun _ _ => rfl⟩
  | succ n ih =>
    intro Γ hΓ hav a ha b hb
    obtain ⟨Y, hY, hYa, hYe⟩ := ih hΓ (fun x hx l h1 h2 => hav x hx l h1 (by omega)) ha
      (b := f (c a) b) (by rw [← Function.iterate_succ_apply]; exact hb)
    have h0 : ∀ x ∈ S, (Y - c) x ≠ 0 := fun x hx h => by
      refine hav x hx (n + 1) (by omega) le_rfl ?_
      rw [Function.iterate_succ_apply, f_eq, ← hYe x hx]
      congr 1
      rw [sub_eq_zero.1 h]; ring
    obtain ⟨G, hG, hGa, hGe⟩ := exists_sqrt hS hc (hY.sub hcc) h0 ha (b := b)
      (by simp only [Pi.sub_apply, hYa, f_eq]; ring)
    refine ⟨G, hG, hGa, fun x hx => ?_⟩
    rw [Function.iterate_succ_apply, f_eq, hGe x hx, Pi.sub_apply, sub_add_cancel, hYe x hx]

/-- uniqueness of the continuous roots -/
lemma root_uniq {X : Type*} [TopologicalSpace X] {S : Set X} (hS : IsPreconnected S) {c : X → ℂ} (hcc : ContinuousOn c S) (n : ℕ) :
    ∀ {G₁ G₂ : X → ℂ}, ContinuousOn G₁ S → ContinuousOn G₂ S → (∀ x ∈ S, (f (c x))^[n] (G₁ x) = (f (c x))^[n] (G₂ x)) →
      (∀ x ∈ S, ∀ l, 1 ≤ l → l ≤ n → (f (c x))^[n] (G₁ x) ≠ (f (c x))^[l] 0) → ∀ {a : X}, a ∈ S → G₁ a = G₂ a →
      EqOn G₁ G₂ S := by
  induction n with
  | zero => intro G₁ G₂ _ _ h _ a _ _ x hx; exact h x hx
  | succ n ih =>
    intro G₁ G₂ h1 h2 he hav a ha h0
    have k1 : ∀ {G : X → ℂ}, ContinuousOn G S → ContinuousOn (fun x => f (c x) (G x)) S := fun hG => (hG.pow 2).add hcc
    have h3 := ih (k1 h1) (k1 h2) (fun x hx => by simpa only [Function.iterate_succ_apply] using he x hx)
      (fun x hx l hl hln => by simpa only [Function.iterate_succ_apply] using hav x hx l hl (by omega)) ha (by simp only [h0])
    have h4 : EqOn (G₁ ^ 2) (G₂ ^ 2) S := fun x hx => by
      have := h3 hx
      simp only [f_eq, add_left_inj] at this; simpa using this
    have h5 : ∀ {x}, x ∈ S → G₂ x ≠ 0 := fun {x} hx h => by
      refine hav x hx (n + 1) (by omega) le_rfl ?_
      rw [he x hx, h]
    exact hS.eq_of_sq_eq h1 h2 h4 h5 ha h0

/-- A continuous solution of `q ∘ F = g` is holomorphic where `q' ≠ 0`. -/
lemma hol_of_comp {S : Set ℂ} (hS : IsOpen S) {F q g : ℂ → ℂ} (hF : ContinuousOn F S) (hg : DifferentiableOn ℂ g S)
    (hq : ∀ x ∈ S, ∃ d ≠ 0, HasDerivAt q d (F x)) (h : ∀ x ∈ S, q (F x) = g x) : DifferentiableOn ℂ F S := fun x hx => by
  obtain ⟨d, hd, hq⟩ := hq x hx
  refine (HasDerivAt.of_comp_left (hF.continuousAt (hS.mem_nhds hx)) hq
    (hg.differentiableAt (hS.mem_nhds hx)).hasDerivAt hd ?_).differentiableAt.differentiableWithinAt
  filter_upwards [hS.mem_nhds hx] with y hy using h y hy

/-- continuous roots are holomorphic in the parameter -/
lemma root_hol {S : Set ℂ} (hS : IsOpen S) {c : ℂ → ℂ} (hcd : DifferentiableOn ℂ c S) (n : ℕ) : ∀ {G Γ : ℂ → ℂ},
    ContinuousOn G S → DifferentiableOn ℂ Γ S → (∀ x ∈ S, (f (c x))^[n] (G x) = Γ x) →
    (∀ x ∈ S, ∀ l, 1 ≤ l → l ≤ n → Γ x ≠ (f (c x))^[l] 0) → DifferentiableOn ℂ G S := by
  induction n with
  | zero => intro G Γ _ hΓ h _; exact hΓ.congr h
  | succ n ih =>
    intro G Γ hG hΓ h hav
    have h1 := ih (G := fun x => f (c x) (G x)) ((hG.pow 2).add hcd.continuousOn) hΓ
      (fun x hx => by simpa only [Function.iterate_succ_apply] using h x hx) (fun x hx l hl hln => hav x hx l hl (by omega))
    refine hol_of_comp hS (q := fun z => z ^ 2) hG (h1.sub hcd) (fun x hx => ⟨2 * G x, ?_, by simpa using hasDerivAt_pow 2 (G x)⟩)
      fun x hx => by simp [f_eq]
    refine mul_ne_zero two_ne_zero fun h0 => hav x hx (n + 1) (by omega) le_rfl ?_
    rw [← h x hx, h0]

/-- the holomorphic continuation of a root over a convex open set of parameters -/
lemma root_section {S : Set ℂ} (hS : IsOpen S) (hc : Convex ℝ S) {c : ℂ → ℂ} (hcd : DifferentiableOn ℂ c S) (n : ℕ) {Γ : ℂ → ℂ}
    (hΓ : DifferentiableOn ℂ Γ S) (hav : ∀ x ∈ S, ∀ l, 1 ≤ l → l ≤ n → Γ x ≠ (f (c x))^[l] 0) {a : ℂ} (ha : a ∈ S) {b : ℂ}
    (hb : (f (c a))^[n] b = Γ a) :
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G S ∧ G a = b ∧ ∀ x ∈ S, (f (c x))^[n] (G x) = Γ x := by
  obtain ⟨G, h1, h2, h3⟩ := root_cont hS hc hcd.continuousOn n hΓ.continuousOn hav ha hb
  exact ⟨G, root_hol hS hcd n h1 hΓ h3 hav, h2, h3⟩

lemma hol_iter {S : Set ℂ} {c z : ℂ → ℂ} (hc : DifferentiableOn ℂ c S) (hz : DifferentiableOn ℂ z S) (j : ℕ) :
    DifferentiableOn ℂ (fun x => (f (c x))^[j] (z x)) S := by
  induction j with
  | zero => exact hz
  | succ j ih => simp only [Function.iterate_succ_apply']; exact (ih.pow 2).add hc

/-- `f_c^n` is locally injective at a point whose image is not a critical value of `f_c^n` -/
lemma iter_ne {c y : ℂ} {n : ℕ} (h : ∀ l, 1 ≤ l → l ≤ n → (f c)^[n] y ≠ (f c)^[l] 0) : ∃ d ≠ 0, HasDerivAt (f c)^[n] d y := by
  refine ⟨_, ?_, iter_deriv c y n⟩
  rw [Finset.prod_ne_zero_iff]
  intro i hi h0
  rw [Finset.mem_range] at hi
  have h1 : (f c)^[i] y = 0 := by simpa using h0
  refine h (n - i) (by omega) (by omega) ?_
  rw [← h1, ← Function.iterate_add_apply]; congr 1; omega

end Lifting

/-! ## 2. Capture of the sides, Definition 12.3 -/

section Capture

/-- **[Jas26b, Definition 12.3]**: the domain `U` about the vertex `α` *captures the sides at turn `j`*, with the branch `g` of
`F⁻¹`: `g` fixes `α`, maps `U` into itself and its iterates contract to `α`; `U` contains the arcs `y σ d`, `jn ≤ d ≤ (j+2)n`, of
both rays `σ`, and `g (y σ d) = y σ (d + n)` for `jn ≤ d ≤ (j+1)n`. -/
structure Captures (F : ℂ → ℂ) (n : ℕ) (α : ℂ) (y : Bool → ℝ → ℂ) (U : Set ℂ) (j : ℕ) (g : ℂ → ℂ) : Prop where
  mem : α ∈ U
  cont : ContinuousOn g U
  maps : MapsTo g U U
  inv : ∀ z ∈ U, F (g z) = z
  fix : g α = α
  contr : ∀ z ∈ U, Tendsto (fun m => g^[m] z) atTop (𝓝 α)
  arcs : ∀ σ, ∀ d ∈ Icc ((j * n : ℕ) : ℝ) ((j + 2) * n : ℕ), y σ d ∈ U
  eqn : ∀ σ, ∀ d ∈ Icc ((j * n : ℕ) : ℝ) ((j + 1) * n : ℕ), g (y σ d) = y σ (d + n)

/-- The rays at one parameter `c`, up to depth `D`: continuous arcs `y σ`, with `F (y σ (d + n)) = y σ d`, and no point of
them is a critical value of `F = f_c^n` (they are not marks). -/
structure RaysAt (c : ℂ) (n : ℕ) (y : Bool → ℝ → ℂ) (D : ℝ) : Prop where
  cont : ∀ σ, ContinuousOn (y σ) (Icc 0 D)
  back : ∀ σ, ∀ d, 0 ≤ d → d + n ≤ D → (f c)^[n] (y σ (d + n)) = y σ d
  nocrit : ∀ σ, ∀ d ∈ Icc 0 D, ∀ l, 1 ≤ l → l ≤ n → y σ d ≠ (f c)^[l] 0

variable {c : ℂ} {n : ℕ} {y : Bool → ℝ → ℂ} {D : ℝ} {α : ℂ} {U V : Set ℂ} {g : ℂ → ℂ}

lemma Captures.succ (R : RaysAt c n y D) {j : ℕ} (h : Captures (f c)^[n] n α y U j g) (hD : (((j + 3) * n : ℕ) : ℝ) ≤ D) :
    Captures (f c)^[n] n α y U (j + 1) g := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  push_cast at hD
  -- the equation on the next fundamental arc, by uniqueness of lifts
  have key : ∀ σ, ∀ d ∈ Icc (((j + 1) * n : ℕ) : ℝ) ((j + 2) * n : ℕ), g (y σ d) = y σ (d + n) := by
    intro σ
    push_cast
    have hsub : ∀ d ∈ Icc (((j : ℝ) + 1) * n) ((j + 2) * n), d ∈ Icc ((j * n : ℕ) : ℝ) ((j + 2) * n : ℕ) := fun d hd => by
      push_cast; constructor <;> nlinarith [hd.1, hd.2]
    have hc1 : ContinuousOn (fun d => g (y σ d)) (Icc (((j : ℝ) + 1) * n) ((j + 2) * n)) :=
      h.cont.comp ((R.cont σ).mono fun d hd => ⟨by nlinarith [hd.1], by nlinarith [hd.2]⟩) fun d hd => h.arcs σ d (hsub d hd)
    have hc2 : ContinuousOn (fun d => y σ (d + n)) (Icc (((j : ℝ) + 1) * n) ((j + 2) * n)) :=
      (R.cont σ).comp (continuousOn_id.add continuousOn_const) fun d hd => ⟨by nlinarith [hd.1], by nlinarith [hd.2]⟩
    refine root_uniq (c := fun _ => c) (isPreconnected_Icc) continuousOn_const n hc1 hc2 (fun d hd => ?_) (fun d hd l hl hln => ?_)
      (a := ((j : ℝ) + 1) * n) ⟨le_rfl, by nlinarith⟩ ?_
    · rw [h.inv _ (h.arcs σ d (hsub d hd)), R.back σ d (by nlinarith [hd.1]) (by nlinarith [hd.2])]
    · rw [h.inv _ (h.arcs σ d (hsub d hd))]
      exact R.nocrit σ d ⟨by nlinarith [hd.1], by nlinarith [hd.2]⟩ l hl hln
    · exact h.eqn σ _ (by push_cast; constructor <;> nlinarith)
  refine ⟨h.mem, h.cont, h.maps, h.inv, h.fix, h.contr, fun σ d hd => ?_, key⟩
  push_cast at hd
  by_cases hd2 : d ≤ ((j : ℝ) + 2) * n
  · exact h.arcs σ d (by push_cast; constructor <;> nlinarith [hd.1])
  · have h1 := key σ (d - n) (by push_cast; constructor <;> nlinarith [hd.2])
    rw [sub_add_cancel] at h1
    rw [← h1]
    exact h.maps (h.arcs σ _ (by push_cast; constructor <;> nlinarith [hd.2]))

lemma Captures.add (R : RaysAt c n y D) {j : ℕ} (h : Captures (f c)^[n] n α y U j g) :
    ∀ m : ℕ, (((j + m + 2) * n : ℕ) : ℝ) ≤ D → Captures (f c)^[n] n α y U (j + m) g := by
  intro m
  induction m with
  | zero => intro _; exact h
  | succ m ih =>
    intro hD
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    push_cast at hD
    exact (ih (by push_cast; nlinarith)).succ R (by push_cast; nlinarith)

/-- capture at turn `j` determines the lower parts of the rays: `y (d + i n) = g^i (y d)` -/
lemma Captures.shift (R : RaysAt c n y D) {j : ℕ} (h : Captures (f c)^[n] n α y U j g) {N : ℕ}
    (hD : (((N + 2) * n : ℕ) : ℝ) ≤ D) (σ : Bool) : ∀ i : ℕ, j + i ≤ N → ∀ d ∈ Icc ((j * n : ℕ) : ℝ) ((j + 2) * n : ℕ),
      y σ (d + i * n) = g^[i] (y σ d) := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  intro i
  induction i with
  | zero => intro _ d _; simp
  | succ i ih =>
    intro hi d hd
    push_cast at hd hD
    rw [Function.iterate_succ_apply', ← ih (by omega) d (by push_cast; exact hd)]
    have hjN : ((j : ℝ) + i + 1) ≤ N := by exact_mod_cast hi
    by_cases h2 : d ≤ ((j : ℝ) + 1) * n
    · have hc := h.add R i (by push_cast; nlinarith)
      rw [hc.eqn σ (d + i * n) (by push_cast; constructor <;> nlinarith [hd.1])]
      push_cast; ring_nf
    · have hc := h.add R (i + 1) (by push_cast; nlinarith)
      rw [hc.eqn σ (d + i * n) (by push_cast; constructor <;> nlinarith [hd.2])]
      push_cast; ring_nf

/-- **Shrinking the capturing domain**: if `g^m` takes `U` into an invariant `V ∋ α`, capture by `U` at turn `j` gives capture by
`V` at turn `j + m`. -/
lemma Captures.shrink (R : RaysAt c n y D) {j : ℕ} (h : Captures (f c)^[n] n α y U j g) {N : ℕ}
    (hD : (((N + 2) * n : ℕ) : ℝ) ≤ D) {m : ℕ} (hm : j + m ≤ N) (hVU : V ⊆ U) (hαV : α ∈ V) (hgV : MapsTo g V V)
    (hUV : ∀ z ∈ U, g^[m] z ∈ V) : Captures (f c)^[n] n α y V (j + m) g := by
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hc := h.add R m (by
    have : ((j + m + 2) * n : ℕ) ≤ (N + 2) * n := Nat.mul_le_mul_right _ (by omega)
    exact le_trans (by exact_mod_cast this) hD)
  refine ⟨hαV, hc.cont.mono hVU, hgV, fun z hz => hc.inv z (hVU hz), hc.fix, fun z hz => hc.contr z (hVU hz),
    fun σ d hd => ?_, hc.eqn⟩
  push_cast at hd
  have e := h.shift R hD σ m hm (d - m * n) (by push_cast; constructor <;> nlinarith [hd.1, hd.2])
  rw [sub_add_cancel] at e
  rw [e]
  exact hUV _ (h.arcs σ _ (by push_cast; constructor <;> nlinarith [hd.1, hd.2]))

end Capture

/-! ## 3. Capture persists over a parameter disk -/

section Persist

/-- **The equation for `g` persists** over a convex open set `S` of parameters [Jas26b, p. 60]. At each parameter `s` the
branch `g s` of `F_s⁻¹` fixes `α s` on `U s`, which contains no critical value of `F_s`; `Γ s` is a path in `U s` from `α s` to
`y d s`, continuous in both variables. If `g (y d) = y (d + n)` at `s₀`, then at every parameter. -/
theorem persist {S : Set ℂ} (hS : IsOpen S) (hSc : Convex ℝ S) {s₀ : ℂ} (hs₀ : s₀ ∈ S) {c α : ℂ → ℂ} (hc : ContinuousOn c S)
    (hα : ContinuousOn α S) {n : ℕ} (hαF : ∀ s ∈ S, (f (c s))^[n] (α s) = α s) {U : ℂ → Set ℂ} {g : ℂ → ℂ → ℂ}
    (hg : ∀ s ∈ S, ContinuousOn (g s) (U s)) (hgi : ∀ s ∈ S, ∀ z ∈ U s, (f (c s))^[n] (g s z) = z)
    (hgα : ∀ s ∈ S, g s (α s) = α s) (hav : ∀ s ∈ S, ∀ z ∈ U s, ∀ l, 1 ≤ l → l ≤ n → z ≠ (f (c s))^[l] 0)
    {y₁ y₂ : ℂ → ℂ} (hy₂ : ContinuousOn y₂ S) (hback : ∀ s ∈ S, (f (c s))^[n] (y₂ s) = y₁ s)
    {Γ : ℂ × ℝ → ℂ} (hΓ : ContinuousOn Γ (S ×ˢ univ)) (hΓU : ∀ s ∈ S, ∀ t, Γ (s, t) ∈ U s) (hΓ0 : ∀ s ∈ S, Γ (s, 0) = α s)
    (hΓ1 : ∀ s ∈ S, Γ (s, 1) = y₁ s) (h₀ : g s₀ (y₁ s₀) = y₂ s₀) : ∀ s ∈ S, g s (y₁ s) = y₂ s := by
  have hS' : IsOpen (S ×ˢ (univ : Set ℝ)) := hS.prod isOpen_univ
  have hSc' : Convex ℝ (S ×ˢ (univ : Set ℝ)) := hSc.prod convex_univ
  have hcc : ContinuousOn (fun p : ℂ × ℝ => c p.1) (S ×ˢ univ) := hc.comp continuousOn_fst fun p hp => hp.1
  obtain ⟨L, hL, hL0, hLe⟩ := root_cont hS' hSc' hcc n hΓ (fun p hp l hl hln => hav p.1 hp.1 _ (hΓU p.1 hp.1 p.2) l hl hln)
    (a := (s₀, 0)) ⟨hs₀, trivial⟩ (b := α s₀) (by rw [hΓ0 s₀ hs₀]; exact hαF s₀ hs₀)
  -- the slice `t = 0`
  have hsl : ∀ s ∈ S, L (s, 0) = α s := by
    refine fun s hs => root_uniq (c := c) hSc.isPreconnected hc n (G₁ := fun s => L (s, 0)) (G₂ := α)
      (hL.comp (by fun_prop) fun s hs => ⟨hs, trivial⟩) hα (fun s hs => by rw [hLe (s, 0) ⟨hs, trivial⟩, hΓ0 s hs, hαF s hs])
      (fun s hs l hl hln => by rw [hLe (s, 0) ⟨hs, trivial⟩]; exact hav s hs _ (hΓU s hs 0) l hl hln) hs₀ hL0 hs
  -- the paths
  have hpath : ∀ s ∈ S, L (s, 1) = g s (y₁ s) := fun s hs => by
    have hΓs : ContinuousOn (fun t : ℝ => Γ (s, t)) univ := hΓ.comp (by fun_prop) fun t _ => ⟨hs, trivial⟩
    have := root_uniq (c := fun _ : ℝ => c s) isPreconnected_univ continuousOn_const n (G₁ := fun t => L (s, t))
      (G₂ := fun t => g s (Γ (s, t))) (hL.comp (by fun_prop) fun t _ => ⟨hs, trivial⟩)
      ((hg s hs).comp hΓs fun t _ => hΓU s hs t)
      (fun t _ => by rw [hLe (s, t) ⟨hs, trivial⟩, hgi s hs _ (hΓU s hs t)])
      (fun t _ l hl hln => by rw [hLe (s, t) ⟨hs, trivial⟩]; exact hav s hs _ (hΓU s hs t) l hl hln) (a := 0) trivial
      (by simp only [hsl s hs, hΓ0 s hs, hgα s hs]) (mem_univ (1 : ℝ))
    simpa [hΓ1 s hs] using this
  -- the ends
  have hend : ContinuousOn (fun s => L (s, 1)) S := hL.comp (by fun_prop) fun s hs => ⟨hs, trivial⟩
  intro s hs
  rw [← hpath s hs]
  refine root_uniq (c := c) hSc.isPreconnected hc n hend hy₂ (fun s hs => ?_) (fun s hs l hl hln => ?_) hs₀
    (by rw [hpath s₀ hs₀, h₀]) hs
  · rw [hLe (s, 1) ⟨hs, trivial⟩, hΓ1 s hs, hback s hs]
  · rw [hLe (s, 1) ⟨hs, trivial⟩]; exact hav s hs _ (hΓU s hs 1) l hl hln

end Persist

end MLC.Transport
