/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
public import Mathlib.Combinatorics.SimpleGraph.Metric

/-!
# Houston Problem 25: prescribed distances in point fibres (TBE-OP-4203)

Let `X` be a metric continuum of width at least `b`, let `0 < a < b`, and let `f` be a continuous
map from `X` to a chainable continuum.  Then `f` identifies two points at distance exactly `a`.

The proof composes `f` with a fine map onto an interval, giving a real function `u` separating all
pairs at distance `a`.  The complex numbers `(a - dist z x) + (u z - u x) * I` then never vanish
and have a continuous argument on `X × X` vanishing on the diagonal.  Following this argument
along a chain of small open sets, which stays far from a suitable point, gives a contradiction.

Tree-likeness of `X` is only used through the fact that `X` is a metric continuum.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology Metric
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.HoustonAndNadlerContinua
open scoped Real

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4203

/-- The nonvanishing complex function whose argument is followed. -/
noncomputable def w {X : Type} [MetricSpace X] (a : ℝ) (u : X → ℝ) (z x : X) : ℂ :=
  ((a - dist z x : ℝ) : ℂ) + ((u z - u x : ℝ) : ℂ) * Complex.I

lemma w_re {X : Type} [MetricSpace X] (a : ℝ) (u : X → ℝ) (z x : X) :
    (w a u z x).re = a - dist z x := by
  simp [w]

lemma w_im {X : Type} [MetricSpace X] (a : ℝ) (u : X → ℝ) (z x : X) :
    (w a u z x).im = u z - u x := by
  simp [w]

lemma w_self {X : Type} [MetricSpace X] (a : ℝ) (u : X → ℝ) (z : X) :
    w a u z z = (a : ℂ) := by
  simp [w]

lemma continuous_w {X : Type} [MetricSpace X] (a : ℝ) {u : X → ℝ} (hu : Continuous u) :
    Continuous fun p : X × X => w a u p.1 p.2 := by
  unfold w
  fun_prop

/-- `t` is an argument of the slice `w a u z`. -/
def IsArgOf {X : Type} [MetricSpace X] (a : ℝ) (u : X → ℝ) (z : X) (t : X → ℝ) : Prop :=
  ∀ x, (‖w a u z x‖ : ℂ) * Complex.exp (t x * Complex.I) = w a u z x

lemma transfer {r s : ℂ} {t : ℝ} (hs : s ≠ 0)
    (h : (‖s‖ : ℂ) * Complex.exp (t * Complex.I) = s) :
    (‖r‖ : ℂ) * Complex.exp (((t + Complex.arg (r / s) : ℝ) : ℂ) * Complex.I) = r := by
  have h1 := Complex.norm_mul_exp_arg_mul_I (r / s)
  have h2 : (‖r‖ : ℂ) = (‖r / s‖ : ℂ) * (‖s‖ : ℂ) := by
    rw [← Complex.ofReal_mul, ← norm_mul, div_mul_cancel₀ r hs]
  rw [h2, Complex.ofReal_add, add_mul, Complex.exp_add]
  calc (‖r / s‖ : ℂ) * (‖s‖ : ℂ)
        * (Complex.exp (t * Complex.I) * Complex.exp (Complex.arg (r / s) * Complex.I))
      = ((‖r / s‖ : ℂ) * Complex.exp (Complex.arg (r / s) * Complex.I))
        * ((‖s‖ : ℂ) * Complex.exp (t * Complex.I)) := by ring
    _ = r / s * s := by rw [h1, h]
    _ = r := div_mul_cancel₀ r hs

/-- Two continuous arguments of the same nonvanishing function which agree at one point are
equal. -/
lemma arg_unique {X : Type} [TopologicalSpace X] [PreconnectedSpace X] {v : X → ℂ}
    (hv : ∀ x, v x ≠ 0) {t t' : X → ℝ} (ht : Continuous t) (ht' : Continuous t')
    (h : ∀ x, (‖v x‖ : ℂ) * Complex.exp (t x * Complex.I) = v x)
    (h' : ∀ x, (‖v x‖ : ℂ) * Complex.exp (t' x * Complex.I) = v x)
    (x₀ : X) (h₀ : t x₀ = t' x₀) : t = t' := by
  refine Circle.isCoveringMap_exp.eq_of_comp_eq ht ht' ?_ x₀ h₀
  funext x
  apply Circle.ext
  have hn : (‖v x‖ : ℂ) ≠ 0 := by simpa using hv x
  simpa [Circle.coe_exp] using mul_left_cancel₀ hn ((h x).trans (h' x).symm)

/-- Chains of small sets cannot change the branch of an argument with negative cosine. -/
lemma floor_eq_of_cos_neg {s t : ℝ} (hs : Real.cos s < 0) (ht : Real.cos t < 0)
    (hst : |s - t| < π) : ⌊s / (2 * π)⌋ = ⌊t / (2 * π)⌋ := by
  have hπ := Real.pi_pos
  have h2π : (0 : ℝ) < 2 * π := by positivity
  set m := ⌊s / (2 * π)⌋ with hm
  have h1 : (m : ℝ) * (2 * π) ≤ s := (le_div_iff₀ h2π).mp (Int.floor_le _)
  have h2 : s < ((m : ℝ) + 1) * (2 * π) := (div_lt_iff₀ h2π).mp (Int.lt_floor_add_one _)
  have hcs : Real.cos (s - m * (2 * π)) < 0 := by rwa [Real.cos_sub_int_mul_two_pi]
  have hct : Real.cos (t - m * (2 * π)) < 0 := by rwa [Real.cos_sub_int_mul_two_pi]
  have hlo : π / 2 < s - m * (2 * π) := by
    by_contra hc
    exact absurd hcs (not_lt.mpr
      (Real.cos_nonneg_of_mem_Icc ⟨by linarith, not_lt.mp hc⟩))
  have hhi : s - m * (2 * π) < 3 * π / 2 := by
    by_contra hc
    have : 0 ≤ Real.cos (s - m * (2 * π) - 2 * π) :=
      Real.cos_nonneg_of_mem_Icc ⟨by linarith [not_lt.mp hc], by linarith⟩
    rw [Real.cos_sub_two_pi] at this
    linarith
  obtain ⟨h3, h4⟩ := abs_lt.mp hst
  have tlo : π / 2 < t - m * (2 * π) := by
    by_contra hc
    exact absurd hct (not_lt.mpr
      (Real.cos_nonneg_of_mem_Icc ⟨by linarith, not_lt.mp hc⟩))
  have thi : t - m * (2 * π) < 3 * π / 2 := by
    by_contra hc
    have : 0 ≤ Real.cos (t - m * (2 * π) - 2 * π) :=
      Real.cos_nonneg_of_mem_Icc ⟨by linarith [not_lt.mp hc], by linarith⟩
    rw [Real.cos_sub_two_pi] at this
    linarith
  symm
  rw [Int.floor_eq_iff, le_div_iff₀ h2π, div_lt_iff₀ h2π]
  exact ⟨by linarith, by linarith⟩

/-- A connected space covered by nonempty open sets has a chain of them joining any two. -/
lemma exists_chain {X : Type} [TopologicalSpace X] [PreconnectedSpace X] {k : ℕ}
    (U : Fin k → Set X) (hU : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) (hcov : ⋃ i, U i = univ)
    (i j : Fin k) :
    ∃ (n : ℕ) (c : Fin (n + 1) → Fin k), c 0 = i ∧ c (Fin.last n) = j ∧
      ∀ r s : Fin (n + 1), (U (c r) ∩ U (c s)).Nonempty ↔
        (r.val ≤ s.val + 1 ∧ s.val ≤ r.val + 1) := by
  classical
  let G : SimpleGraph (Fin k) := SimpleGraph.fromRel fun a b => (U a ∩ U b).Nonempty
  have hadj : ∀ a b, G.Adj a b ↔ a ≠ b ∧ (U a ∩ U b).Nonempty := by
    intro a b
    simp only [G, SimpleGraph.fromRel_adj, inter_comm (U b), or_self]
  have hreach : G.Reachable i j := by
    by_contra hij
    have hA : IsOpen (⋃ l ∈ {l | G.Reachable i l}, U l) :=
      isOpen_biUnion fun l _ => (hU l).1
    have hB : IsOpen (⋃ l ∈ {l | ¬ G.Reachable i l}, U l) :=
      isOpen_biUnion fun l _ => (hU l).1
    obtain ⟨x, -, hx⟩ := isPreconnected_univ (α := X) _ _ hA hB (by
        intro x _
        obtain ⟨l, hl⟩ := mem_iUnion.mp (hcov ▸ mem_univ x)
        by_cases h : G.Reachable i l
        · exact Or.inl (mem_biUnion h hl)
        · exact Or.inr (mem_biUnion h hl))
      (by
        obtain ⟨x, hx⟩ := (hU i).2
        exact ⟨x, mem_univ x, mem_biUnion (SimpleGraph.Reachable.refl i) hx⟩)
      (by
        obtain ⟨x, hx⟩ := (hU j).2
        exact ⟨x, mem_univ x, mem_biUnion hij hx⟩)
    obtain ⟨hx1, hx2⟩ := hx
    obtain ⟨l, hl, hxl⟩ := mem_iUnion₂.mp hx1
    obtain ⟨l', hl', hxl'⟩ := mem_iUnion₂.mp hx2
    by_cases h : l = l'
    · exact hl' (h ▸ hl)
    · exact hl' (hl.trans ((hadj l l').mpr ⟨h, x, hxl, hxl'⟩).reachable)
  obtain ⟨p, hp⟩ := hreach.exists_walk_length_eq_dist
  refine ⟨p.length, fun r => p.getVert r.val, p.getVert_zero, p.getVert_length, ?_⟩
  have key : ∀ r s : ℕ, r ≤ p.length → s ≤ p.length → r + 1 < s →
      ¬ (U (p.getVert r) ∩ U (p.getVert s)).Nonempty := by
    intro r s hr hs hrs hne
    by_cases h : p.getVert r = p.getVert s
    · have := SimpleGraph.dist_le ((p.take r).append ((p.drop s).copy h.symm rfl))
      rw [SimpleGraph.Walk.length_append, SimpleGraph.Walk.length_copy,
        SimpleGraph.Walk.take_length, SimpleGraph.Walk.drop_length] at this
      omega
    · have := SimpleGraph.dist_le
        ((p.take r).append (SimpleGraph.Walk.cons ((hadj _ _).mpr ⟨h, hne⟩) (p.drop s)))
      rw [SimpleGraph.Walk.length_append, SimpleGraph.Walk.length_cons,
        SimpleGraph.Walk.take_length, SimpleGraph.Walk.drop_length] at this
      omega
  have step : ∀ r : ℕ, r < p.length → (U (p.getVert r) ∩ U (p.getVert (r + 1))).Nonempty :=
    fun r hr => ((hadj _ _).mp (p.adj_getVert_succ hr)).2
  intro r s
  have hr := r.is_le
  have hs := s.is_le
  constructor
  · intro hne
    constructor
    · by_contra hc
      exact key s.val r.val hs hr (by omega) (by rwa [inter_comm])
    · by_contra hc
      exact key r.val s.val hr hs (by omega) hne
  · rintro ⟨h1, h2⟩
    change (U (p.getVert r.val) ∩ U (p.getVert s.val)).Nonempty
    rcases (by omega : r.val = s.val ∨ r.val + 1 = s.val ∨ s.val + 1 = r.val) with h | h | h
    · rw [h, inter_self]
      exact (hU _).2
    · rw [← h]
      exact step _ (by omega)
    · rw [← h, inter_comm]
      exact step _ (by omega)

/-- The argument of a nonzero number in the closed upper half plane. -/
lemma norm_mul_exp_arccos {v : ℂ} (hv : v ≠ 0) (him : 0 ≤ v.im) :
    (‖v‖ : ℂ) * Complex.exp ((Real.arccos (v.re / ‖v‖) : ℂ) * Complex.I) = v := by
  rw [← Complex.arg_of_im_nonneg_of_ne_zero him hv]
  exact Complex.norm_mul_exp_arg_mul_I v

/-- The argument of a nonzero number in the closed lower half plane. -/
lemma norm_mul_exp_neg_arccos {v : ℂ} (hv : v ≠ 0) (him : v.im ≤ 0) :
    (‖v‖ : ℂ) * Complex.exp (((-Real.arccos (v.re / ‖v‖) : ℝ) : ℂ) * Complex.I) = v := by
  have h := congrArg (starRingEnd ℂ) (norm_mul_exp_arccos (v := starRingEnd ℂ v)
    ((map_ne_zero _).mpr hv) (by simpa using him))
  simpa [← Complex.exp_conj] using h

/-- There is a jointly continuous argument of `w a u` which vanishes on the diagonal. -/
lemma exists_continuous_arg {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    {a : ℝ} (ha : 0 < a) {u : X → ℝ} (hu : Continuous u) (hwne : ∀ z x : X, w a u z x ≠ 0)
    (p : X) (hp' : ∀ x, u p ≤ u x) :
    ∃ θ : X → X → ℝ, (Continuous fun q : X × X => θ q.1 q.2) ∧
      (∀ z, IsArgOf a u z (θ z)) ∧ ∀ z, θ z z = 0 := by
  have hwc := continuous_w a hu
  have hslice : ∀ z, Continuous fun x => w a u z x := fun z =>
    hwc.comp (Continuous.prodMk_right z)
  -- every slice has a continuous argument
  have htrans : ∀ z z' : X, (∀ x, w a u z' x / w a u z x ∈ Complex.slitPlane) →
      ∀ t : X → ℝ, Continuous t → IsArgOf a u z t →
      Continuous (fun x => t x + Complex.arg (w a u z' x / w a u z x)) ∧
        IsArgOf a u z' (fun x => t x + Complex.arg (w a u z' x / w a u z x)) := by
    intro z z' h t ht harg
    refine ⟨ht.add ?_, fun x => transfer (hwne z x) (harg x)⟩
    rw [continuous_iff_continuousAt]
    intro x
    have hq : ContinuousAt (fun y => w a u z' y / w a u z y) x :=
      (hslice z').continuousAt.div (hslice z).continuousAt (hwne z x)
    exact ContinuousAt.comp (g := Complex.arg) (f := fun y => w a u z' y / w a u z y)
      (Complex.continuousAt_arg (h x)) hq
  have hnear : ∀ z : X, ∀ᶠ z' in 𝓝 z, (∀ x, w a u z' x / w a u z x ∈ Complex.slitPlane) ∧
      (∀ x, w a u z x / w a u z' x ∈ Complex.slitPlane) := by
    intro z
    have h0 : Continuous fun p : X × X => w a u z p.2 := (hslice z).comp continuous_snd
    have h1 : Continuous fun p : X × X => w a u p.1 p.2 / w a u z p.2 :=
      hwc.div h0 fun p => hwne _ _
    have h2 : Continuous fun p : X × X => w a u z p.2 / w a u p.1 p.2 :=
      h0.div hwc fun p => hwne _ _
    have key : ∀ᶠ z' in 𝓝 z, ∀ x ∈ (univ : Set X),
        w a u z' x / w a u z x ∈ Complex.slitPlane ∧
          w a u z x / w a u z' x ∈ Complex.slitPlane := by
      refine isCompact_univ.eventually_forall_of_forall_eventually fun x _ => ?_
      have m1 : (fun p : X × X => w a u p.1 p.2 / w a u z p.2) (z, x) ∈ Complex.slitPlane := by
        simp only [div_self (hwne z x), Complex.one_mem_slitPlane]
      have m2 : (fun p : X × X => w a u z p.2 / w a u p.1 p.2) (z, x) ∈ Complex.slitPlane := by
        simp only [div_self (hwne z x), Complex.one_mem_slitPlane]
      exact (h1.continuousAt.eventually_mem (Complex.isOpen_slitPlane.mem_nhds m1)).and
        (h2.continuousAt.eventually_mem (Complex.isOpen_slitPlane.mem_nhds m2))
    filter_upwards [key] with z' hz'
    exact ⟨fun x => (hz' x (mem_univ x)).1, fun x => (hz' x (mem_univ x)).2⟩
  have hex : ∀ z : X, ∃ t : X → ℝ, Continuous t ∧ IsArgOf a u z t := by
    set A : Set X := {z | ∃ t : X → ℝ, Continuous t ∧ IsArgOf a u z t} with hA
    have hopen : IsOpen A := by
      rw [isOpen_iff_eventually]
      rintro z ⟨t, ht, harg⟩
      filter_upwards [hnear z] with z' hz'
      exact ⟨_, htrans z z' hz'.1 t ht harg⟩
    have hclosed : IsClosed A := by
      refine isClosed_of_closure_subset fun z hz => ?_
      obtain ⟨z', hz', t, ht, harg⟩ :=
        ((mem_closure_iff_frequently.mp hz).and_eventually (hnear z)).exists.imp
          fun z' h => (⟨h.2, h.1⟩ : _ ∧ z' ∈ A)
      exact ⟨_, htrans z' z hz'.2 t ht harg⟩
    have hpA : p ∈ A := by
      refine ⟨fun x => -Real.arccos ((w a u p x).re / ‖w a u p x‖), ?_, fun x => ?_⟩
      · exact (Real.continuous_arccos.comp ((Complex.continuous_re.comp (hslice p)).div
          (hslice p).norm fun x => norm_ne_zero_iff.mpr (hwne p x))).neg
      · exact norm_mul_exp_neg_arccos (hwne p x) (by rw [w_im]; linarith [hp' x])
    have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨p, hpA⟩
    intro z
    have : z ∈ A := huniv ▸ mem_univ z
    exact this
  -- normalise on the diagonal
  have hdiag : ∀ (z : X) (s : ℝ), (‖w a u z z‖ : ℂ) * Complex.exp (s * Complex.I) = w a u z z →
      ∃ n : ℤ, s = n * (2 * π) := by
    intro z s h
    rw [w_self, Complex.norm_of_nonneg ha.le] at h
    have : Circle.exp s = 1 := by
      apply Circle.ext
      rw [Circle.coe_exp, Circle.coe_one]
      exact mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr ha.ne') (h.trans (mul_one _).symm)
    exact Circle.exp_eq_one.mp this
  have hex' : ∀ z : X, ∃ t : X → ℝ, Continuous t ∧ IsArgOf a u z t ∧ t z = 0 := by
    intro z
    obtain ⟨t, ht, harg⟩ := hex z
    obtain ⟨n, hn⟩ := hdiag z (t z) (harg z)
    refine ⟨fun x => t x - t z, ht.sub continuous_const, fun x => ?_, sub_self _⟩
    have h1 : Complex.exp (((t x - t z : ℝ) : ℂ) * Complex.I)
        = Complex.exp (t x * Complex.I) := by
      rw [show (((t x - t z : ℝ) : ℂ) * Complex.I)
        = t x * Complex.I - n * (2 * π * Complex.I) by rw [hn]; push_cast; ring,
        Complex.exp_sub, Complex.exp_int_mul_two_pi_mul_I, div_one]
    rw [h1]
    exact harg x
  choose θ hθc hθa hθ0 using hex'
  -- local formula and joint continuity
  have hloc : ∀ z₀ : X, ∀ᶠ z in 𝓝 z₀, (∀ x, w a u z x / w a u z₀ x ∈ Complex.slitPlane) ∧
      θ z = fun x => θ z₀ x + Complex.arg (w a u z x / w a u z₀ x) := by
    intro z₀
    set G : X → ℝ := fun z => θ z₀ z + Complex.arg (w a u z z / w a u z₀ z) with hG
    have hG0 : G z₀ = 0 := by
      simp only [hG, hθ0, div_self (hwne z₀ z₀), Complex.arg_one, add_zero]
    have hGc : ContinuousAt G z₀ := by
      have h1 : ContinuousAt (fun z => w a u z z / w a u z₀ z) z₀ := by
        refine ContinuousAt.div ?_ (hslice z₀).continuousAt (hwne _ _)
        exact (hwc.comp (continuous_id.prodMk continuous_id)).continuousAt
      have h2 : ContinuousAt Complex.arg (w a u z₀ z₀ / w a u z₀ z₀) := by
        rw [div_self (hwne z₀ z₀)]
        exact Complex.continuousAt_arg Complex.one_mem_slitPlane
      exact (hθc z₀).continuousAt.add
        (ContinuousAt.comp (g := Complex.arg) (f := fun z => w a u z z / w a u z₀ z) h2 h1)
    have hsmall : ∀ᶠ z in 𝓝 z₀, |G z| < 2 * π := by
      have := hGc.tendsto.abs
      rw [hG0, abs_zero] at this
      exact this.eventually_lt_const (by positivity)
    filter_upwards [hnear z₀, hsmall] with z hz hzs
    refine ⟨hz.1, ?_⟩
    obtain ⟨hc, harg⟩ := htrans z₀ z hz.1 (θ z₀) (hθc z₀) (hθa z₀)
    have hGz : G z = 0 := by
      obtain ⟨n, hn⟩ := hdiag z (G z) (harg z)
      have h2π : (0 : ℝ) < 2 * π := by positivity
      rw [hn, abs_mul, abs_of_pos h2π] at hzs
      have : |(n : ℝ)| < 1 := by
        by_contra hcon
        exact absurd hzs (not_lt.mpr (le_mul_of_one_le_left h2π.le (not_lt.mp hcon)))
      have hn0 : n = 0 := Int.abs_lt_one_iff.mp (by exact_mod_cast this)
      rw [hn, hn0, Int.cast_zero, zero_mul]
    exact arg_unique (hwne z) (hθc z) hc (hθa z) harg z ((hθ0 z).trans hGz.symm)
  have hθ : Continuous fun p : X × X => θ p.1 p.2 := by
    rw [continuous_iff_continuousAt]
    rintro ⟨z₀, x₀⟩
    have hg : ContinuousAt
        (fun p : X × X => θ z₀ p.2 + Complex.arg (w a u p.1 p.2 / w a u z₀ p.2)) (z₀, x₀) := by
      have h1 : ContinuousAt (fun p : X × X => w a u p.1 p.2 / w a u z₀ p.2) (z₀, x₀) :=
        hwc.continuousAt.div ((hslice z₀).comp continuous_snd).continuousAt (hwne _ _)
      have h2 : ContinuousAt Complex.arg (w a u z₀ x₀ / w a u z₀ x₀) := by
        rw [div_self (hwne z₀ x₀)]
        exact Complex.continuousAt_arg Complex.one_mem_slitPlane
      exact ((hθc z₀).comp continuous_snd).continuousAt.add
        (ContinuousAt.comp (g := Complex.arg)
          (f := fun p : X × X => w a u p.1 p.2 / w a u z₀ p.2) h2 h1)
    refine hg.congr ?_
    filter_upwards [continuous_fst.continuousAt.eventually (hloc z₀)] with y hy
    rw [hy.2]
  exact ⟨θ, hθ, hθa, hθ0⟩

/-- The main statement for a compact connected metric space and a real function separating all
pairs at distance `a`. -/
lemma false_of_separating {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    {a b : ℝ} (ha : 0 < a) (hab : a < b) (hw : HasWidthGe X b) (u : X → ℝ) (hu : Continuous u)
    (hsep : ∀ x y : X, dist x y = a → u x ≠ u y) : False := by
  have hπ := Real.pi_pos
  have hwne : ∀ z x : X, w a u z x ≠ 0 := by
    intro z x h
    have h1 := congrArg Complex.re h
    have h2 := congrArg Complex.im h
    rw [w_re, Complex.zero_re] at h1
    rw [w_im, Complex.zero_im] at h2
    exact hsep z x (by linarith) (by linarith)
  have hwc := continuous_w a hu
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_isMinOn univ_nonempty hu.continuousOn
  obtain ⟨q, -, hq⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hu.continuousOn
  have hp' : ∀ x, u p ≤ u x := fun x => hp (mem_univ x)
  have hq' : ∀ x, u x ≤ u q := fun x => hq (mem_univ x)
  -- the two explicit arguments
  set αp : X → ℝ := fun x => Real.arccos ((w a u x p).re / ‖w a u x p‖) with hαp
  set αq : X → ℝ := fun x => Real.arccos ((w a u x q).re / ‖w a u x q‖) with hαq
  have harccos : ∀ y : X, Continuous fun x => Real.arccos ((w a u x y).re / ‖w a u x y‖) := by
    intro y
    have h : Continuous fun x => w a u x y := hwc.comp (Continuous.prodMk_left y)
    exact Real.continuous_arccos.comp ((Complex.continuous_re.comp h).div h.norm
      fun x => norm_ne_zero_iff.mpr (hwne x y))
  have hself : ∀ z, Real.arccos ((w a u z z).re / ‖w a u z z‖) = 0 := by
    intro z
    rw [w_self, Complex.ofReal_re, Complex.norm_of_nonneg ha.le, div_self ha.ne', Real.arccos_one]
  obtain ⟨θ, hθ, hθa, hθ0⟩ := exists_continuous_arg ha hu hwne p hp'
  -- the two special slices
  have hθp : (fun z => θ z p) = αp := by
    refine arg_unique (v := fun z => w a u z p) (fun z => hwne z p)
      (hθ.comp (Continuous.prodMk_left p)) (harccos p) (fun z => hθa z p)
      (fun z => norm_mul_exp_arccos (hwne z p) (by rw [w_im]; linarith [hp' z])) p ?_
    rw [hθ0, hαp]
    exact (hself p).symm
  have hθq : (fun z => θ z q) = fun z => -αq z := by
    refine arg_unique (v := fun z => w a u z q) (fun z => hwne z q)
      (hθ.comp (Continuous.prodMk_left q)) (harccos q).neg (fun z => hθa z q)
      (fun z => norm_mul_exp_neg_arccos (hwne z q) (by rw [w_im]; linarith [hq' z])) q ?_
    simp only [hθ0, hαq, hself, neg_zero]
  -- the chain obstruction
  have huc := CompactSpace.uniformContinuous_of_continuous hθ
  obtain ⟨δ, hδ, hmod⟩ := Metric.uniformContinuous_iff.mp huc π hπ
  obtain ⟨k, U, hU, hcov, hfar⟩ := hw δ hδ
  obtain ⟨ip, hip⟩ := mem_iUnion.mp (hcov ▸ mem_univ p)
  obtain ⟨iq, hiq⟩ := mem_iUnion.mp (hcov ▸ mem_univ q)
  obtain ⟨n, c, hc0, hcn, hc⟩ :=
    exists_chain U (fun i => ⟨(hU i).1, (hU i).2.1⟩) hcov ip iq
  obtain ⟨i, hi⟩ := hfar (n + 1) c hc
  obtain ⟨z, hz⟩ := (hU i).2.1
  have hcos : ∀ r, ∀ y ∈ U (c r), Real.cos (θ z y) < 0 := by
    intro r y hy
    have hd := hi z hz r y hy
    have h := congrArg Complex.re (hθa z y)
    rw [Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re, w_re] at h
    by_contra hcon
    have := mul_nonneg (norm_nonneg (w a u z y)) (not_lt.mp hcon)
    linarith
  have hsame : ∀ r, ∀ y ∈ U (c r), ∀ y' ∈ U (c r),
      ⌊θ z y / (2 * π)⌋ = ⌊θ z y' / (2 * π)⌋ := by
    intro r y hy y' hy'
    refine floor_eq_of_cos_neg (hcos r y hy) (hcos r y' hy') ?_
    have hd : dist y y' < δ :=
      lt_of_le_of_lt (dist_le_diam_of_mem isBounded_of_compactSpace hy hy') (hU (c r)).2.2
    have := hmod (a := (z, y)) (b := (z, y')) (by
      rw [Prod.dist_eq, dist_self]
      exact max_lt hδ hd)
    rwa [Real.dist_eq] at this
  have hp0 : p ∈ U (c 0) := by rw [hc0]; exact hip
  have hqn : q ∈ U (c (Fin.last n)) := by rw [hcn]; exact hiq
  have hchain : ∀ r : Fin (n + 1), ∀ y ∈ U (c r),
      ⌊θ z y / (2 * π)⌋ = ⌊θ z p / (2 * π)⌋ := by
    intro r
    induction r using Fin.induction with
    | zero => exact fun y hy => hsame 0 y hy p hp0
    | succ r ih =>
      intro y hy
      obtain ⟨m, hm1, hm2⟩ := (hc r.castSucc r.succ).mpr (by simp [add_assoc])
      exact (hsame _ y hy m hm2).trans (ih m hm1)
  have hend := hchain (Fin.last n) q hqn
  have h2π : (0 : ℝ) < 2 * π := by positivity
  have hzp : θ z p = αp z := congrFun hθp z
  have hzq : θ z q = -αq z := congrFun hθq z
  have hfp : ⌊θ z p / (2 * π)⌋ = 0 := by
    rw [Int.floor_eq_zero_iff, hzp]
    refine ⟨div_nonneg (Real.arccos_nonneg _) h2π.le, (div_lt_one h2π).mpr ?_⟩
    exact lt_of_le_of_lt (Real.arccos_le_pi _) (by linarith)
  have hneg : θ z q < 0 := by
    refine lt_of_le_of_ne (hzq ▸ neg_nonpos.mpr (Real.arccos_nonneg _)) fun h => ?_
    have := hcos _ q hqn
    rw [h, Real.cos_zero] at this
    linarith
  rw [hfp, Int.floor_eq_zero_iff] at hend
  exact absurd hend.1 (not_le.mpr (div_neg_of_neg_of_pos hneg h2π))

/-- Houston Problem 25 has a positive answer. -/
theorem proved : LelekTreeLikePositiveWidthPrescribedDistanceFiber := by
  intro X Y _ _ f hX hY hf a ha hex
  obtain ⟨b, hab, hw⟩ := hex
  obtain ⟨⟨_, hXc, hXconn, -⟩, -⟩ := hX.1
  by_contra hcon
  push Not at hcon
  -- some pair of points is at distance `a`
  have hne : ∃ x y : X, dist x y = a := by
    obtain ⟨k, U, hU, hcov, hfar⟩ := hw 1 one_pos
    obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
    obtain ⟨i₀, -⟩ := mem_iUnion.mp (hcov ▸ mem_univ x₀)
    obtain ⟨i, hi⟩ := hfar 1 (fun _ => i₀) (fun r s => by
      rw [inter_self]
      exact ⟨fun _ => by omega, fun _ => (hU i₀).2.1⟩)
    obtain ⟨x, hx⟩ := (hU i).2.1
    obtain ⟨y, hy⟩ := (hU i₀).2.1
    have hxy : b ≤ dist x y := hi x hx 0 y hy
    have hmem : a ∈ Icc (dist x x) (dist x y) := by
      rw [dist_self]
      exact ⟨ha.le, hab.le.trans hxy⟩
    obtain ⟨z, hz⟩ := intermediate_value_univ x y
      (continuous_const.dist continuous_id : Continuous fun z => dist x z) hmem
    exact ⟨x, z, hz⟩
  set S : Set (X × X) := {p | dist p.1 p.2 = a} with hS
  have hSc : IsCompact S := (isClosed_eq continuous_dist continuous_const).isCompact
  have hSne : S.Nonempty := by
    obtain ⟨x, y, h⟩ := hne
    exact ⟨(x, y), h⟩
  obtain ⟨m, hm, hmin⟩ := hSc.exists_isMinOn hSne
    (f := fun p : X × X => dist (f p.1) (f p.2))
    ((hf.comp continuous_fst).dist (hf.comp continuous_snd)).continuousOn
  have hη : 0 < dist (f m.1) (f m.2) := dist_pos.mpr (hcon m.1 m.2 hm)
  obtain ⟨g, hg, -, hfib⟩ := hY.2 _ hη
  refine false_of_separating ha hab hw (fun x => (g (f x) : ℝ))
    (continuous_subtypeVal.comp (hg.comp hf)) fun x y hxy h => ?_
  have h1 : dist (f x) (f y) < dist (f m.1) (f m.2) :=
    hfib (g (f y)) (f x) (f y) (Subtype.ext h) rfl
  have h2 : dist (f m.1) (f m.2) ≤ dist (f x) (f y) :=
    hmin (show (x, y) ∈ S from hxy)
  linarith

end TopologyByExample.OpenProblems.Resolved.TbeOp4203
