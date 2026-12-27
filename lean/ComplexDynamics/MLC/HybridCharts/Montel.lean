/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Domains

@[expose] public section

/-! # HybridCharts, Montel

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

/-! ## The inputs that concern the copies -/

/-- The point `τ(y)` of the copy `w ++ [i]`, its period, its center. -/
def pt (T : TuningData) (w : List T.P) (i : T.P) (y : M) : ℂ := (T.comp (w ++ [i]) y : M)
def per (T : TuningData) (w : List T.P) (i : T.P) : ℕ := T.wordPeriod (w ++ [i])
def cen (T : TuningData) (w : List T.P) (i : T.P) : ℂ := T.comp (w ++ [i]) ⟨0, zero_mem_M⟩

/-- **[Jas26a, Proposition 6.1]**, applied to `f_c` for `c` in a primitive copy (case (a) of [Jas26a, Section 8.1]). NEW. The
statement contains that the restriction has class `y` when `c = τ(y)` and that it is the first return of its own small
filled Julia set; that part is ACCEPTED (definition of the tuning map, [McM94, Theorem 7.1]). -/
def Prop61 (T : TuningData) (b D θ : ℝ) : Prop :=
  ∀ w i, ¬ T.satellite i → ∀ y : M, ∃ E V, Adm (per T w i) (pt T w i y) E V ∧
    Cls y ((f (pt T w i y))^[per T w i]) E ∧
    Bd b D θ ((f (pt T w i y))^[per T w i] 0) (Kf ((f (pt T w i y))^[per T w i]) E) E V

/-- **[Jas26a, Proposition 7.4]** with the bounds of Proposition 6.1 for the new pair. NEW. `g : S' → S` is the
quadratic-like restriction of the limit; `N` is the neighborhood `𝒩` of its filled Julia set. That the critical point of `g`
is `0` is proved in the paper from the other hypotheses; here it is part of `QL`, which makes the statement weaker. -/
def Prop74 (T : TuningData) (b D θ : ℝ) : Prop :=
  ∀ (w : ℕ → List T.P) (i : ℕ → T.P), (∀ n, ¬ T.satellite (i n)) → ∀ (c : ℕ → ℂ) (E V : ℕ → Set ℂ),
    (∀ n, ‖c n‖ < 4) → (∀ n, Adm (per T (w n) (i n)) (c n) (E n) (V n)) →
    (∀ n, Linked (per T (w n) (i n)) (c n) (V n) (cen T (w n) (i n))) →
    (∀ n, (f (c n))^[per T (w n) (i n)] 0 ≠ 0) →
    ∀ (g : ℂ → ℂ) (S' S N : Set ℂ), QL g S' S → 0 ∈ Kf g S' → IsConnected (Kf g S') → g 0 = 1 → IsOpen N → Kf g S' ⊆ N →
    (∀ n, ∀ ζ ∈ N, (f (c n))^[per T (w n) (i n)] 0 * ζ ∈ E n) →
    TendstoUniformlyOn (fun n ζ => (f (c n))^[per T (w n) (i n)] ((f (c n))^[per T (w n) (i n)] 0 * ζ) /
      (f (c n))^[per T (w n) (i n)] 0) g atTop N →
    ∀ᶠ n in atTop, ∃ E' V', Adm (per T (w n) (i n)) (c n) E' V' ∧
      Bd b D θ ((f (c n))^[per T (w n) (i n)] 0) ((fun ζ => (f (c n))^[per T (w n) (i n)] 0 * ζ) '' Kf g S') E' V' ∧
      Linked (per T (w n) (i n)) (c n) V' (cen T (w n) (i n))

/-- **[Jas26a, Lemma 7.1]**: the component of `𝒞_p` that contains the constant class at one center contains no constant class
at another parameter. NEW, PROVED (`Prim.lemma71`). -/
def Lemma71 : Prop := ∀ p, 3 ≤ p → ∀ a a' : ℂ,
  JoinedIn (Cp p) (a, ContinuousMap.const _ 0) (a', ContinuousMap.const _ 0) → a = a'

/-- **[Jas26a, Lemma 7.2]**: for `c` in a primitive copy, the class of the paths in a disk about the small filled Julia set
that misses `z_1, …, z_{p-1}` lies in the component of the constant class at the center. NEW. The disk is the target `V` of a
return `f_c^p : E → V` of an admissible pair with non-escaping critical point; its filled Julia set is the small one by
[McM94, Theorem 7.1]. -/
def Lemma72 (T : TuningData) : Prop :=
  ∀ w i, ¬ T.satellite i → ∀ (y : M) (E V : Set ℂ), Adm (per T w i) (pt T w i y) E V →
    0 ∈ Kf ((f (pt T w i y))^[per T w i]) E → Linked (per T w i) (pt T w i y) V (cen T w i)

/-- A parameter `c` with an admissible pair whose return has class `y` is the point `τ'(y)` of a primitive copy of
period `p`. PROVED where used (`Primitive.renormCopy`): [Lyu99, Sections 5.1, 5.2], [DL26, 2.2.4], [McM94, Theorem 7.1]; primitive because the small filled
Julia sets are disjoint ([Jas26a, Remark 5.2]); that part is proved in `MLC/RenormCopy.lean`. -/
def RenormCopy (T : TuningData) : Prop :=
  ∀ (p : ℕ) (c : ℂ) (E V : Set ℂ) (y : M), 3 ≤ p → Adm p c E V → Cls y ((f c)^[p]) E →
    ∃ w i, ¬ T.satellite i ∧ per T w i = p ∧ c = pt T w i y

/-- **[Lyu99, Theorem 4.11 and Lemma 5.3]**: the quadratic family is transverse to the hybrid classes and renormalization
is transversally nonsingular, at every point of a primitive copy, its root included. So the curve `c ↦ R_c` is transverse at
`x = τ(y)` to the class of `R_x`, on every sufficiently small slice: a GIVEN equation of the class, on a slice `B(U)` with
`U` close to the filled Julia set (`closure U ⊆ N₀`), has a nonzero derivative along the curve. The existence of such an equation
is not asserted; it comes from `Lyu417`. ACCEPTED. -/
def Transverse (T : TuningData) : Prop :=
  ∀ w i, ¬ T.satellite i → ∀ (y : M) (E V : Set ℂ), Adm (per T w i) (pt T w i y) E V →
    Cls y ((f (pt T w i y))^[per T w i]) E → A (per T w i) (pt T w i y) ≠ 0 →
    ∃ N₀ : Set ℂ, IsOpen N₀ ∧
      Kf (Ret (per T w i) (pt T w i y)) (pre (A (per T w i) (pt T w i y))⁻¹ E) ⊆ N₀ ∧
      ∀ (U Q Tc : Set ℂ) (W : Set (Tan U)) (Ψ : Tan U → ℂ), Eqn y U Q Tc W Ψ → hR (per T w i) U (pt T w i y) ∈ W →
        closure U ⊆ N₀ ∩ pre (A (per T w i) (pt T w i y))⁻¹ E →
        deriv (fun c => Ψ (hR (per T w i) U c)) (pt T w i y) ≠ 0

/-- The inputs of [Jas26a, Section 8] that do not come from Sections 6 and 7, in the form used inside this file. All are
ACCEPTED except `lyu417`, which is proved in `MLC.HybridLeaf`. The final form is `Lit8` there. -/
structure Lit8' (T : TuningData) : Prop where
  lyu417 : Lyu417
  lyu413 : Lyu413
  mcm511 : McM511
  renorm : RenormCopy T
  trans : Transverse T
  /-- the only center of period two is `-1`, the center of a satellite copy ([Jas26a, Section 5.1]) -/
  period : ∀ i, ¬ T.satellite i → 3 ≤ T.period i

/-- NEW inputs of [Jas26a, Section 8]: statements of Sections 6 and 7.
PROVED where used (`Primitive.new8`); the labels give the origin. -/
structure New8 (T : TuningData) (b D θ : ℝ) : Prop where
  prop61 : Prop61 T b D θ
  prop74 : Prop74 T b D θ
  lemma71 : Lemma71
  lemma72 : Lemma72 T

lemma Lit8'.three_le {T : TuningData} (A8 : Lit8' T) {w : List T.P} {i : T.P} (hi : ¬ T.satellite i) : 3 ≤ per T w i := by
  have h1 := A8.period i hi
  have h2 := T.one_le_wordPeriod w
  have h3 : per T w i = T.wordPeriod w * T.period i := by simp [per, TuningData.wordPeriod]
  rw [h3]; nlinarith

/-! ## Montel -/

lemma tendsto_fn {U : Set ℂ} {ι : Type*} {l : Filter ι} {h : ι → Tan U} {k : Tan U} (hl : Tendsto h l (𝓝 k)) {z : ℂ}
    (hz : z ∈ closure U) : Tendsto (fun n => fn (h n) z) l (𝓝 (fn k z)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero] at hl ⊢
  exact squeeze_zero (fun _ => norm_nonneg _) (fun n => fn_sub_le (h n) k hz) hl

/-- Maps bounded on a neighborhood of the closure of `U` have a subsequence that converges in the slice. -/
lemma montel {U Up : Set ℂ} (hU : IsOpen U) (hb : Bornology.IsBounded U) (h0 : (0 : ℂ) ∈ U) (hUp : IsOpen Up)
    (hUU : closure U ⊆ Up) {g : ℕ → ℂ → ℂ} {B : ℝ} (hg : ∀ n, DifferentiableOn ℂ (g n) Up) (hB : ∀ n, ∀ z ∈ Up, ‖g n z‖ ≤ B)
    {h : ℕ → Tan U} (hh : ∀ n, ∀ z ∈ closure U, fn (h n) z = g n z) :
    ∃ (k : Tan U) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (h ∘ φ) atTop (𝓝 k) := by
  have hc : IsCompact (closure U) := hb.isCompact_closure
  have : CompactSpace (closure U) := isCompact_iff_compactSpace.1 hc
  obtain ⟨R, hR⟩ := hc.isBounded.subset_closedBall 0
  have hval : ∀ n (z : closure U), (h n).1 z = g n z - (z : ℂ) ^ 2 := fun n z => by
    have := hh n z z.2; rw [fn_of (h n) z.2] at this; rw [← this, add_sub_cancel_right]
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB 0 0 (hUU (subset_closure h0)))
  have hnorm : ∀ n (z : closure U), ‖(h n).1 z‖ ≤ B + R ^ 2 := fun n z => by
    have hz : ‖(z : ℂ)‖ ≤ R := mem_closedBall_zero_iff.1 (hR z.2)
    rw [hval]
    refine (norm_sub_le _ _).trans (add_le_add (hB n _ (hUU z.2)) ?_)
    rw [norm_pow]; gcongr
  have heq : Equicontinuous ((↑) : (range fun n => (h n).1) → closure U → ℂ) := by
    intro z
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hUp _ (hUU z.2)
    rw [Metric.equicontinuousAt_iff_right]
    intro η hη
    have h1 : Tendsto (fun w : closure U => 2 * B / ε * dist (w : ℂ) z + dist ((w : ℂ) ^ 2) ((z : ℂ) ^ 2)) (𝓝 z)
        (𝓝 (2 * B / ε * dist (z : ℂ) z + dist ((z : ℂ) ^ 2) ((z : ℂ) ^ 2))) := by
      refine Continuous.tendsto ?_ z
      fun_prop
    rw [dist_self, dist_self, mul_zero, add_zero] at h1
    filter_upwards [h1.eventually_lt_const hη, continuous_subtypeVal.continuousAt.eventually_mem (ball_mem_nhds (z : ℂ) hε)]
      with w h2 h3
    rintro ⟨_, n, rfl⟩
    change dist ((h n).1 z) ((h n).1 w) < η
    have h4 := Complex.dist_le_div_mul_dist_of_mapsTo_ball (R₂ := 2 * B) ((hg n).mono hεU) (fun u hu => by
      rw [mem_closedBall, dist_eq_norm]
      refine (norm_sub_le _ _).trans ?_
      have := hB n u (hεU hu); have := hB n z (hUU z.2); linarith) h3
    rw [dist_comm, hval, hval]
    refine lt_of_le_of_lt ?_ h2
    exact (dist_sub_sub_le _ _ _ _).trans (add_le_add h4 le_rfl)
  have hcomp := BoundedContinuousFunction.arzela_ascoli (closedBall (0 : ℂ) (B + R ^ 2)) (isCompact_closedBall _ _)
    (range fun n => (h n).1) (by rintro _ z ⟨n, rfl⟩; exact mem_closedBall_zero_iff.2 (hnorm n z)) heq
  obtain ⟨k, -, φ, hφ, hk⟩ := hcomp.tendsto_subseq fun n => subset_closure (mem_range_self n)
  let F : ℂ → ℂ := fun z => open Classical in if hz : z ∈ closure U then k ⟨z, hz⟩ else 0
  have hF : ∀ z : closure U, k z = F z := fun z => by simp only [F, dite_eq_left z.2]
  let Fn : ℕ → ℂ → ℂ := fun n z => g (φ n) z - z ^ 2
  have huni : TendstoUniformlyOn Fn F atTop (closure U) := by
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.1 hk ε hε] with n hn z hz
    have h5 := (BoundedContinuousFunction.dist_coe_le_dist (f := (h (φ n)).1) (g := k) ⟨z, hz⟩).trans_lt hn
    rw [hval, hF] at h5
    rw [dist_comm]; exact h5
  have hFnd : ∀ n, DifferentiableOn ℂ (Fn n) U := fun n =>
    ((hg _).mono (subset_closure.trans hUU)).sub (differentiable_pow 2).differentiableOn
  have hFd : DifferentiableOn ℂ F U :=
    (huni.mono subset_closure).tendstoLocallyUniformlyOn.differentiableOn (Eventually.of_forall hFnd) hU
  have hFc : ContinuousOn F (closure U) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (map_continuous k).congr fun z => hF z
  obtain ⟨ρ, hρ, hρU⟩ := Metric.isOpen_iff.1 hU 0 h0
  have hO : (fun z => F z - F 0) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
    refine IsBigO.of_bound (2 * (B + R ^ 2) / ρ ^ 3) ?_
    filter_upwards [ball_mem_nhds (0 : ℂ) hρ] with z hz
    have h6 : ∀ n, ‖Fn n z - Fn n 0‖ ≤ 2 * (B + R ^ 2) / ρ ^ 3 * ‖z ^ 3‖ := by
      intro n
      have hFnv : ∀ w (hw : w ∈ closure U), Fn n w = (h (φ n)).1 ⟨w, hw⟩ := fun w hw => (hval _ ⟨w, hw⟩).symm
      have h7 : (fun w => Fn n w - Fn n 0) =O[𝓝 0] fun w : ℂ => w ^ 3 := by
        obtain ⟨F', k1, k2, k3⟩ := (h (φ n)).2
        refine EventuallyEq.trans_isBigO ?_ k3
        filter_upwards [hU.mem_nhds h0] with w hw
        rw [hFnv w (subset_closure hw), hFnv 0 (subset_closure h0), k2, k2]
      have h8 : (Fn n · - Fn n 0) =o[𝓝 0] fun w : ℂ => ‖w - 0‖ ^ 2 := by
        have := h7.trans_isLittleO (isLittleO_pow_pow (by norm_num : 2 < 3) (𝕜 := ℂ))
        simpa using this.norm_right
      have h9 := Complex.dist_le_mul_div_pow_of_mapsTo_ball_of_isLittleO (R₂ := 2 * (B + R ^ 2)) ((hFnd n).mono hρU)
        (fun w hw => by
          rw [mem_closedBall, dist_eq_norm, hFnv w (subset_closure (hρU hw)), hFnv 0 (subset_closure h0)]
          refine (norm_sub_le _ _).trans ?_
          have := hnorm (φ n) ⟨w, subset_closure (hρU hw)⟩
          have := hnorm (φ n) ⟨0, subset_closure h0⟩
          linarith) h8 hz
      rw [dist_eq_norm, dist_zero_right] at h9
      refine h9.trans (le_of_eq ?_)
      rw [norm_pow, div_pow]; ring
    have h7 := ((huni.tendsto_at (subset_closure (hρU hz))).sub (huni.tendsto_at (subset_closure h0))).norm
    exact le_of_tendsto h7 (Eventually.of_forall h6)
  refine ⟨⟨k, F, ⟨hFd, hFc⟩, hF, hO⟩, φ, hφ, ?_⟩
  exact tendsto_subtype_rng.2 hk

end

section
open Set Filter Topology Metric Asymptotics Polynomial
open scoped Pointwise

lemma thick_conn {K : Set ℂ} (hK : IsPreconnected K) (ε : ℝ) : IsPreconnected (thickening ε K) := by
  have : thickening ε K = (fun q : ℂ × ℂ => q.1 + q.2) '' (K ×ˢ ball 0 ε) := by
    ext z
    rw [mem_thickening_iff]
    constructor
    · rintro ⟨k, hk, h⟩
      exact ⟨(k, z - k), ⟨hk, by rwa [mem_ball_zero_iff, ← dist_eq_norm]⟩, by simp⟩
    · rintro ⟨⟨k, v⟩, ⟨hk, hv⟩, rfl⟩
      exact ⟨k, hk, by simpa [dist_eq_norm] using hv⟩
  rw [this]
  exact (hK.prod (convex_ball _ _).isPreconnected).image _ (by fun_prop)

/-- The constants of (8.2). -/
noncomputable abbrev BoxD (b D θ : ℝ) : Set Co := Box (D ^ 2 / b ^ 2) (b ^ 2 / D ^ 2) θ

/-- `s` represents an admissible pair for `c`, in the component of the constant class at `a`. -/
def Rep (p : ℕ) (c a : ℂ) (s : Co) : Prop :=
  ∃ E V, Adm p c E V ∧ Linked p c V a ∧ A p c ≠ 0 ∧ src s = pre (A p c)⁻¹ E ∧ EqOn (G s) (Ret p c) (src s)

end

end HC
end MLC
