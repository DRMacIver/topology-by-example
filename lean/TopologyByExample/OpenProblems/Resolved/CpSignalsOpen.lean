/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpAmplify
public import TopologyByExample.OpenProblems.Resolved.CpSignalRows

/-!
# A second-countable open continuous image of the pointwise space

Near a fixed function, choose a finite initial segment covering the
samples and controls in the given neighbourhood test. On this segment
one can invert the map continuously while keeping the controls fixed.
Raise the remaining controls until the discounted total is strictly
less than one. The inverse then prescribes a null sequence of row
minima. Lift it by disjoint perturbations.

The two functions constructed this way live on the same space.
A fixed continuous separator splices them together at the end.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSignals.Sites

variable {X : Type} [TopologicalSpace X] (d : Sites X)

private def T (f : CpSpace X) : cone d.z :=
  ⟨send d.z (d.row f) f, send_mem d.z (d.row_nonneg f) f⟩

private theorem cont : Continuous d.T := by
  have hb (n : ℕ) : Continuous (fun f ↦ budget (d.row f) n) := by
    induction n with
    | zero => simpa only [budget] using
        (continuous_const (X := CpSpace X) (y := (1 : ℝ)))
    | succ n ih =>
      simp only [budget]
      exact ih.div (continuous_const.add (d.row_continuous n))
        (fun f ↦ (add_pos_of_pos_of_nonneg zero_lt_one (d.row_nonneg f n)).ne')
  refine Continuous.subtype_mk (continuous_pi fun n ↦ ?_) _
  have h : Continuous (fun f : CpSpace X ↦ f.val (d.z n)) :=
    (continuous_apply _).comp continuous_subtypeVal
  exact ((hb n).sub (hb (n + 1))).mul (continuous_const.add h.abs)

private theorem test (f : CpSpace X) (U : Set (CpSpace X)) (ho : IsOpen U)
    (hf : f ∈ U) : ∃ (F : Set X) (ε : ℝ), F.Finite ∧ 0 < ε ∧
      ∀ g : CpSpace X, (∀ x ∈ F, |g.val x - f.val x| < ε) → g ∈ U := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, W, hw, hF⟩ := isOpen_pi_iff.mp hv f.val hf
  have he : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x ∈ F, Metric.ball (f.val x) ε ⊆ W x := by
    refine (eventually_all_finset F).mpr fun x hx ↦ ?_
    obtain ⟨r, hr, hr'⟩ := Metric.mem_nhds_iff.mp ((hw x hx).1.mem_nhds (hw x hx).2)
    filter_upwards [mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hr)] with ε hε
    exact (Metric.ball_subset_ball (le_of_lt hε)).trans hr'
  obtain ⟨ε, hε, hp⟩ := (he.and self_mem_nhdsWithin).exists
  refine ⟨F, ε, F.finite_toSet, hp, fun g hg ↦ hF fun x hx ↦ hε x hx ?_⟩
  exact Metric.mem_ball.mpr (by rw [Real.dist_eq]; exact hg x hx)

private theorem cutoff {F : Set X} (hf : F.Finite) :
    ∃ N : ℕ, (∀ n ≥ N, ∀ i, d.a n i ∉ F) ∧ (∀ n ≥ N, d.z n ∉ F) := by
  have hi : Injective (uncurry d.a) := fun a b h ↦ Sum.inl.inj
    (@d.inj (.inl a) (.inl b) h)
  obtain ⟨M, hm⟩ := ((hf.preimage hi.injOn).image Prod.fst).bddAbove
  obtain ⟨N, hn⟩ := (hf.preimage d.z_inj.injOn).bddAbove
  refine ⟨max M N + 1, ?_, ?_⟩
  · intro n h i ha
    have he : n ≤ M := hm ⟨(n, i), ha, rfl⟩
    omega
  · intro n h hz
    have he : n ≤ N := hn hz
    omega

private theorem near (f : CpSpace X) (N : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ y in 𝓝 (d.T f), 0 < left (charge d.z y.val f) N ∧
      ∀ i < N, |recover (charge d.z y.val f) i - d.row f i| < ε := by
  have hw (i : ℕ) : Continuous (fun y : cone d.z ↦ charge d.z y.val f i) :=
    ((continuous_apply _).comp continuous_subtypeVal).div_const _
  have hl (i : ℕ) : Continuous (fun y : cone d.z ↦ left (charge d.z y.val f) i) :=
    continuous_const.sub (continuous_finsetSum _ fun j _ ↦ hw j)
  have hp (i : ℕ) : 0 < left (charge d.z (d.T f).val f) i :=
    (left_charge d.z (d.row f) f i).symm ▸ budget_pos (d.row_nonneg f) i
  refine ((hl N).continuousAt.eventually (lt_mem_nhds (hp N))).and ?_
  change ∀ᶠ y in 𝓝 (d.T f), ∀ i ∈ Iio N, _
  refine (eventually_all_finite (finite_Iio N)).mpr fun i _ ↦ ?_
  have hr : ContinuousAt (fun y : cone d.z ↦ recover (charge d.z y.val f) i) (d.T f) :=
    (hw i).continuousAt.div (hl (i + 1)).continuousAt (hp _).ne'
  have he : recover (charge d.z (d.T f).val f) i = d.row f i :=
    recover_send d.z (d.row_nonneg f) f i
  exact (hr.sub continuousAt_const).abs.eventually
    (gt_mem_nhds (by dsimp only [Pi.sub_apply]; rw [he, sub_self, abs_zero]; exact hε))

private theorem recover_congr {z : ℕ → X} {y : ℕ → ℝ} {u f : CpSpace X}
    {N : ℕ} (h : ∀ j < N, u.val (z j) = f.val (z j)) (i : ℕ) (hi : i < N) :
    recover (charge z y u) i = recover (charge z y f) i := by
  have he (j : ℕ) (hj : j < N) : charge z y u j = charge z y f j := by rw [charge, charge, h j hj]
  have hl : left (charge z y u) (i+1) = left (charge z y f) (i+1) := by
    unfold left
    exact congrArg (1 - ·) (Finset.sum_congr rfl
      (fun j hj ↦ he j ((Finset.mem_range.mp hj).trans_le hi)))
  rw [recover, recover, he i hi, hl]

variable [T35Space X]

private theorem lift (f : CpSpace X) {F : Set X} (hf : F.Finite) (N : ℕ)
    (hN : ∀ n ≥ N, ∀ i, d.a n i ∉ F) (hz : ∀ n ≥ N, d.z n ∉ F)
    {ε : ℝ} (hε : 0 < ε) (y : cone d.z) (hl : 0 < left (charge d.z y.val f) N)
    (he : ∀ i < N, |recover (charge d.z y.val f) i - d.row f i| < ε) :
    ∃ g : CpSpace X, (∀ x ∈ F, |g.val x - f.val x| < ε) ∧ d.T g = y := by
  obtain ⟨u, hu, head, hs, hlt⟩ := amplify d.z d.z_inj f hf N hz y.property hl
  obtain ⟨hx, ht, hy⟩ := recover_good d.z y.property.1 u hs hlt
  obtain ⟨v, hv, hv', hv₀⟩ := d.lift_rows f hf N hN _ hx ht ε hε
    (fun i hi ↦ by rw [recover_congr head i hi]; exact he i hi)
  obtain ⟨c, hc, hc₀, hc₁⟩ := d.cut
  let g : CpSpace X :=
    ⟨fun x ↦ v.val x + c x * (u.val x - v.val x),
      v.property.add (hc.mul (u.property.sub v.property))⟩
  have hg {x : X} (h : c x = 0) : g.val x = v.val x := by simp [g, h]
  have ha (x : X) (h : x ∈ range (dispatch d.a d.b)) : g.val x = v.val x := by
    obtain ⟨⟨n, i⟩ | ⟨n, i⟩, rfl⟩ := h
    · exact hg (hc₀ n i).1
    · exact hg (hc₀ n i).2
  have hb : d.row g = recover (charge d.z y.val u) := by
    rw [← hv]
    exact funext fun n ↦ d.row_congr n fun i _ ↦ ⟨hg (hc₀ n i).1, hg (hc₀ n i).2⟩
  have hgz (n : ℕ) : g.val (d.z n) = u.val (d.z n) := by simp [g, hc₁ n]
  refine ⟨g, ?_, Subtype.ext ?_⟩
  · intro x h
    by_cases hr : x ∈ range (dispatch d.a d.b)
    · rw [ha x hr]; exact hv' x h
    · have hg' : g.val x = f.val x := by simp [g, hv₀ x h hr, hu h]
      rwa [hg', sub_self, abs_zero]
  · change send d.z (d.row g) g = y.val
    rw [hb]
    refine Eq.trans ?_ hy
    funext n
    rw [send, send, hgz]

public theorem onto : ∃ T : CpSpace X → cone d.z, Continuous T ∧ IsOpenMap T ∧ Surjective T := by
  refine ⟨d.T, d.cont, ?_, ?_⟩
  · intro U ho
    rw [isOpen_iff_mem_nhds]
    rintro _ ⟨f, hf, rfl⟩
    obtain ⟨F, ε, hF, hε, hU⟩ := test f U ho hf
    obtain ⟨N, hN, hz⟩ := d.cutoff hF
    filter_upwards [d.near f N hε] with y hy
    obtain ⟨g, hg, he⟩ := d.lift f hF N hN hz hε y hy.1 hy.2
    exact ⟨g, hU g hg, he⟩
  · intro y
    let f : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
    obtain ⟨g, -, he⟩ := d.lift f finite_empty 0 (by simp) (by simp) zero_lt_one y
      (by simp [left]) (by simp)
    exact ⟨g, he⟩

end TopologyByExample.OpenProblems.Resolved.CpSignals.Sites
