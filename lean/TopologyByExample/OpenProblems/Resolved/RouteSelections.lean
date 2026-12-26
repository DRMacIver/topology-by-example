/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AdmissibleArcs
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# A continuous selection of paths in the hyperspace

Let `X` be a semi-Kelley continuum with a metric. We construct continuous paths `f x` of continua
which contain `x`, from `{x}` to `X`, which depend continuously on the point `x`.

A route at `x` is an increasing path of admissible continua from `{x}` to `X`. Routes exist, and
every route at `x` is approximated by routes at the points near `x`. So the continuous selection is
a limit of approximate selections, as in Michael's selection theorem. The combinations of finitely
many routes `α i` which are used here are the unions of the sets `α i (t - c i)`, where the numbers
`c i ≥ 0` are delays, one of which is `0`. If all routes `α i` are close to a function `g` with
values in the hyperspace, then so are these combinations, as the routes are increasing. This
replaces the convex combinations in the proof of D. W. Curtis, who derived the contractibility of
hyperspaces from selections of order arcs (Canad. J. Math. 37 (1985), 747–759).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SemiKelley

variable {X : Type*} [MetricSpace X]

/-- The projection onto the unit interval. -/
private noncomputable def cut (r : ℝ) : I := projIcc (0 : ℝ) 1 zero_le_one r

private theorem continuous_cut : Continuous cut := continuous_projIcc (h := zero_le_one)

private theorem monotone_cut : Monotone cut := monotone_projIcc zero_le_one

private theorem cut_of_nonpos {r : ℝ} (h : r ≤ 0) : cut r = 0 := projIcc_of_le_left _ h

private theorem cut_of_one_le {r : ℝ} (h : 1 ≤ r) : cut r = 1 := projIcc_of_right_le _ h

private theorem cut_coe (t : I) : cut t = t := projIcc_val _ t

private theorem dist_cut_le (r s : ℝ) : dist (cut r) (cut s) ≤ |r - s| :=
  abs_projIcc_sub_projIcc _

/-- An increasing path of admissible continua from a point to the whole space. -/
private structure IsRoute [CompactSpace X] [Nonempty X] (x : X) (α : I → NonemptyCompacts X) :
    Prop where
  continuous : Continuous α
  monotone : Monotone α
  adm : ∀ t, α t ∈ Adm x
  zero : α 0 = {x}
  one : α 1 = ⊤

private theorem IsRoute.mem [CompactSpace X] [Nonempty X] {x : X} {α : I → NonemptyCompacts X}
    (hα : IsRoute x α) (t : I) : x ∈ α t := by
  have h : α 0 ≤ α t := hα.monotone t.property.1
  rw [hα.zero] at h
  exact h (mem_singleton x)

private theorem dist_sup'_le {ι : Type*} {u : Finset ι} (hu : u.Nonempty)
    {f f' : ι → NonemptyCompacts X} {δ : ℝ} (hδ : 0 ≤ δ) (h : ∀ i ∈ u, dist (f i) (f' i) ≤ δ) :
    dist (u.sup' hu f) (u.sup' hu f') ≤ δ := by
  refine (dist_le_iff hδ).2 ⟨fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨i, hi, hx⟩ := exists_of_mem_sup' hx
    obtain ⟨y, hy, hxy⟩ := ((dist_le_iff hδ).1 (h i hi)).1 x hx
    exact ⟨y, Finset.le_sup' f' hi hy, hxy⟩
  · obtain ⟨i, hi, hx⟩ := exists_of_mem_sup' hx
    obtain ⟨y, hy, hxy⟩ := ((dist_le_iff hδ).1 (h i hi)).2 x hx
    exact ⟨y, Finset.le_sup' f hi hy, hxy⟩

variable [CompactSpace X]

/-! ### Admissible continua -/

private theorem adm_sup {x : X} {K L : NonemptyCompacts X} (hK : K ∈ Adm x) (hL : L ∈ Adm x) :
    K ⊔ L ∈ Adm x := by
  have hne (x : X) : (At x).Nonempty := ⟨_, singleton_mem_at x⟩
  obtain ⟨A, hA, hAK⟩ := exists_tendsto_of_mem_limSet isClosed_at hne hK
  obtain ⟨B, hB, hBL⟩ := exists_tendsto_of_mem_limSet isClosed_at hne hL
  exact mem_limSet_of_tendsto (S := At) (.of_forall fun x ↦
    ⟨IsPreconnected.union x (hA x).2 (hB x).2 (hA x).1 (hB x).1, Or.inl (hA x).2⟩)
    (hAK.sup_nhds hBL)

omit [CompactSpace X] in
private theorem singleton_mem_adm (x : X) : ({x} : NonemptyCompacts X) ∈ Adm x :=
  mem_limSet_of_tendsto (S := At) (.of_forall singleton_mem_at)
    (NonemptyCompacts.continuous_singleton.tendsto x)

private theorem adm_subset (x : X) : Adm x ⊆ At x := by
  intro K hK
  have hne (x : X) : (At x).Nonempty := ⟨_, singleton_mem_at x⟩
  obtain ⟨A, hA, hAK⟩ := exists_tendsto_of_mem_limSet isClosed_at hne hK
  refine ⟨isClosed_continua.mem_of_tendsto hAK (.of_forall fun y ↦ (hA y).1), ?_⟩
  refine le_of_tendsto_of_tendsto' (NonemptyCompacts.continuous_singleton.tendsto x) hAK
    (fun y z hz ↦ ?_) (mem_singleton x)
  obtain rfl : z = y := hz
  exact (hA z).2

variable [ConnectedSpace X]

private theorem top_mem_adm (x : X) : (⊤ : NonemptyCompacts X) ∈ Adm x :=
  mem_limSet_of_tendsto (S := At) (B := fun _ ↦ ⊤)
    (.of_forall fun y ↦ ⟨isPreconnected_univ, mem_univ y⟩) tendsto_const_nhds

variable {μ : NonemptyCompacts X → ℝ}

/-- Order arcs of admissible continua. -/
private theorem exists_arc (hμ : Continuous μ) (hm : StrictMono μ) (hX : IsSemiKelley X) {x : X}
    {L : NonemptyCompacts X} (hL : L ∈ Adm x) : ∃ α : I → NonemptyCompacts X, Continuous α ∧
      Monotone α ∧ (∀ t, α t ∈ Adm x) ∧ α 0 = {x} ∧ α 1 = L := by
  obtain ⟨α, h1, h2, h3, h4, h5, -⟩ := exists_orderArc hμ hm (isClosed_limSet _ _)
    (fun A hA B hB ↦ exists_adm_between hμ hm hX hA hB) (singleton_mem_adm x) hL (fun y hy ↦ by
      obtain rfl : y = x := hy
      exact (adm_subset y hL).2)
  exact ⟨α, h1, h2, h3, h4, h5⟩

/-- Routes are approximated by routes at nearby points. -/
private theorem IsRoute.eventually (hμ : Continuous μ) (hm : StrictMono μ) (hX : IsSemiKelley X)
    {x : X} {α : I → NonemptyCompacts X} (hα : IsRoute x α) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ y in 𝓝 x, ∃ β, IsRoute y β ∧ ∀ t, dist (β t) (α t) ≤ δ := by
  obtain ⟨η, hη, hαη⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hα.continuous) (δ / 2) (half_pos hδ)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hη
  let m : ℝ := n + 1
  have hm0 : 0 < m := by positivity
  have h1 : ∀ᶠ y in 𝓝 x, ∀ i : Fin (n + 2), ∃ L ∈ Adm y, dist L (α (cut (i / m))) ≤ δ / 2 :=
    eventually_all.2 fun i ↦ exists_adm_near hμ hm hX (hα.adm _) (half_pos hδ)
  filter_upwards [h1, Metric.closedBall_mem_nhds x (half_pos hδ)] with y hy hyx
  have hyx : dist y x ≤ δ / 2 := hyx
  -- the sets at `y`, with the right end sets
  have h2 (i : Fin (n + 2)) : ∃ L ∈ Adm y, dist L (α (cut (i / m))) ≤ δ / 2 ∧
      (i = 0 → L = {y}) ∧ (i = Fin.last (n + 1) → L = ⊤) := by
    by_cases h0 : i = 0
    · subst h0
      refine ⟨{y}, singleton_mem_adm y, ?_, fun _ ↦ rfl, fun h ↦ (Fin.last_pos.ne h).elim⟩
      have h3 : cut (((0 : Fin (n + 2)) : ℕ) / m) = 0 := cut_of_nonpos (by simp)
      rw [h3, hα.zero]
      exact (Metric.hausdorffDist_singleton (x := y) (y := x)).trans_le hyx
    · by_cases h1 : i = Fin.last (n + 1)
      · subst h1
        refine ⟨⊤, top_mem_adm y, ?_, fun h ↦ (h0 h).elim, fun _ ↦ rfl⟩
        have h3 : cut (((Fin.last (n + 1) : Fin (n + 2)) : ℕ) / m) = 1 :=
          cut_of_one_le (by
            simp only [Fin.val_last, Nat.cast_add, Nat.cast_one, m]
            rw [div_self hm0.ne'])
        rw [h3, hα.one, dist_self]
        exact (half_pos hδ).le
      · obtain ⟨L, hL, hd⟩ := hy i
        exact ⟨L, hL, hd, fun h ↦ (h0 h).elim, fun h ↦ (h1 h).elim⟩
  choose L hL hLd hL0 hL1 using h2
  choose E hE hEm hEa hE0 hE1 using fun i ↦ exists_arc hμ hm hX (hL i)
  have hu : (Finset.univ : Finset (Fin (n + 2))).Nonempty := Finset.univ_nonempty
  let β (t : I) : NonemptyCompacts X :=
    Finset.univ.sup' hu fun i : Fin (n + 2) ↦ E i (cut (m * t - i + 1))
  have hyβ (i) (s) : {y} ≤ E i s := hE0 i ▸ hEm i s.property.1
  refine ⟨β, ⟨?_, fun s t hst ↦ ?_, fun t ↦ ?_, ?_, ?_⟩, fun t ↦ ?_⟩
  · exact Continuous.finset_sup'_apply _ fun i _ ↦ (hE i).comp (continuous_cut.comp (by fun_prop))
  · refine Finset.sup'_mono_fun fun i _ ↦ hEm i (monotone_cut ?_)
    have h3 : m * (s : ℝ) ≤ m * t := mul_le_mul_of_nonneg_left hst hm0.le
    linarith
  · exact Finset.sup'_induction hu _ (fun _ h _ h' ↦ adm_sup h h') fun i _ ↦ hEa i _
  · refine le_antisymm (Finset.sup'_le _ _ fun i _ ↦ ?_)
      ((hyβ 0 _).trans (Finset.le_sup' (fun i : Fin (n + 2) ↦
        E i (cut (m * (0 : I) - i + 1))) (Finset.mem_univ 0)))
    by_cases h0 : i = 0
    · exact ((hEm i (unitInterval.le_one _)).trans_eq (hE1 i)).trans_eq (hL0 i h0)
    · have h3 : (1 : ℝ) ≤ (i : ℕ) := by
        exact_mod_cast Nat.one_le_iff_ne_zero.2 fun h ↦ h0 (Fin.ext h)
      rw [cut_of_nonpos (by rw [Icc.coe_zero, mul_zero]; linarith), hE0]
  · refine top_le_iff.1 (le_trans ?_ (Finset.le_sup' (fun i : Fin (n + 2) ↦
      E i (cut (m * (1 : I) - i + 1))) (Finset.mem_univ (Fin.last (n + 1)))))
    rw [cut_of_one_le (by simp [m]), hE1, hL1 _ rfl]
  · refine (dist_le_iff hδ.le).2 ⟨fun z hz ↦ ?_, ?_⟩
    · obtain ⟨i, -, hz⟩ := exists_of_mem_sup' hz
      by_cases h3 : m * (t : ℝ) - i + 1 ≤ 0
      · rw [cut_of_nonpos h3, hE0] at hz
        obtain rfl : z = y := hz
        have h4 : x ∈ α t := hα.mem t
        exact ⟨x, h4, hyx.trans (by linarith)⟩
      · have h4 : Near (δ / 2) (E i (cut (m * t - i + 1))) (α (cut (i / m))) :=
          ((dist_le_iff (half_pos hδ).le).1 (hLd i)).1.mono
            ((hEm i (unitInterval.le_one _)).trans_eq (hE1 i)) le_rfl le_rfl
        have h5 : Near (δ / 2) (α (cut (i / m))) (α t) := by
          rcases le_total ((i : ℕ) / m) t with h6 | h6
          · exact near_of_le (half_pos hδ).le (hα.monotone (cut_coe t ▸ monotone_cut h6))
          · refine ((dist_le_iff (half_pos hδ).le).1 (hαη ?_).le).1
            refine lt_of_le_of_lt ?_ hn
            conv_lhs => rw [← cut_coe t]
            refine (dist_cut_le _ _).trans ?_
            rw [abs_of_nonneg (sub_nonneg.2 h6), sub_le_iff_le_add, div_le_iff₀ hm0]
            change ((i : ℕ) : ℝ) ≤ _
            have h7 : (1 / ((n : ℝ) + 1) + t) * m = 1 + t * m := by
              simp only [m]
              field_simp
            linarith
        exact (h4.trans h5).mono le_rfl le_rfl (by linarith) z hz
    · obtain ⟨i, hi, hi'⟩ : ∃ i : Fin (n + 2), ((i : ℕ) : ℝ) ≤ m * t ∧ m * t < (i : ℕ) + 1 := by
        have h3 : 0 ≤ m * (t : ℝ) := mul_nonneg hm0.le (unitInterval.nonneg t)
        have h4 : ⌊m * (t : ℝ)⌋₊ < n + 2 := by
          refine (Nat.floor_lt h3).2 ?_
          have h5 : m * (t : ℝ) ≤ m := mul_le_of_le_one_right hm0.le (unitInterval.le_one t)
          push_cast
          simp only [m] at h5 ⊢
          linarith
        exact ⟨⟨_, h4⟩, Nat.floor_le h3, Nat.lt_floor_add_one _⟩
      have h3 : E i (cut (m * t - i + 1)) = L i := by rw [cut_of_one_le (by linarith), hE1]
      have h4 : Near (δ / 2) (α (cut (i / m))) (β t) :=
        ((dist_le_iff (half_pos hδ).le).1 (hLd i)).2.mono le_rfl
          (h3 ▸ Finset.le_sup' (fun i : Fin (n + 2) ↦ E i (cut (m * t - i + 1)))
            (Finset.mem_univ i)) le_rfl
      have h5 : Near (δ / 2) (α t) (α (cut (i / m))) := by
        refine ((dist_le_iff (half_pos hδ).le).1 (hαη ?_).le).1
        refine lt_of_le_of_lt ?_ hn
        conv_lhs => rw [← cut_coe t]
        refine (dist_cut_le _ _).trans ?_
        have h6 : ((i : ℕ) : ℝ) / m ≤ t := (div_le_iff₀ hm0).2 (by linarith)
        rw [abs_of_nonneg (sub_nonneg.2 h6), sub_le_iff_le_add, ← add_div, le_div_iff₀ hm0]
        linarith
      exact (h5.trans h4).mono le_rfl le_rfl (by linarith)

/-! ### Approximate selections -/

/-- A function which is close to routes and whose oscillation is small. -/
private def Approx (ε : ℝ) (g : X → I → NonemptyCompacts X) : Prop :=
  (∀ x, ∃ α, IsRoute x α ∧ ∀ t, dist (g x t) (α t) ≤ ε) ∧
    ∀ x, ∀ᶠ y in 𝓝 x, ∀ t, dist (g y t) (g x t) ≤ ε

private theorem Approx.exists_next (hμ : Continuous μ) (hm : StrictMono μ) (hX : IsSemiKelley X)
    {ε ε' : ℝ} (hε' : 0 < ε') (hεε : ε' ≤ ε) {g : X → I → NonemptyCompacts X} (hg : Approx ε g) :
    ∃ g', Approx ε' g' ∧ ∀ x t, dist (g' x t) (g x t) ≤ 2 * ε := by
  classical
  have hε : 0 < ε := hε'.trans_le hεε
  let δ : ℝ := ε' / 4
  have hδ : 0 < δ := by positivity
  choose α hα hgα using hg.1
  have h1 (x : X) : ∃ r > 0, r ≤ δ ∧ ∀ y, dist y x < r → (∀ t, dist (g y t) (g x t) ≤ ε) ∧
      ∃ β, IsRoute y β ∧ ∀ t, dist (β t) (α x t) ≤ δ := by
    obtain ⟨r, hr, h⟩ := Metric.eventually_nhds_iff.1
      ((hg.2 x).and ((hα x).eventually hμ hm hX hδ))
    exact ⟨min r δ, lt_min hr hδ, min_le_right _ _, fun y hy ↦ h (hy.trans_le (min_le_left _ _))⟩
  choose r hr hrδ hrP using h1
  obtain ⟨F, -, hF⟩ := isCompact_univ.elim_nhds_subcover (fun x ↦ Metric.ball x (r x / 2))
    fun x _ ↦ Metric.ball_mem_nhds x (half_pos (hr x))
  -- the delays
  let c (x y : X) : ℝ := max 0 (2 * dist y x / r x - 1)
  have hc (x) : Continuous (c x) := by fun_prop
  have hc0 (x y) : 0 ≤ c x y := le_max_left _ _
  have hc1 {x y : X} (h : c x y < 1) : dist y x < r x := by
    have h2 := (le_max_right _ _).trans_lt h
    have h3 : 2 * dist y x / r x < 2 := by linarith
    rw [div_lt_iff₀ (hr x)] at h3
    linarith
  have hex (y : X) : ∃ x ∈ F, c x y = 0 := by
    obtain ⟨x, hx, hy⟩ := mem_iUnion₂.1 (hF (mem_univ y))
    refine ⟨x, hx, max_eq_left ?_⟩
    have hy : dist y x < r x / 2 := hy
    rw [sub_nonpos, div_le_one (hr x)]
    linarith
  let act (y : X) : Finset X := F.filter fun x ↦ c x y < 1
  have hact {x y : X} : x ∈ act y ↔ x ∈ F ∧ c x y < 1 := Finset.mem_filter
  have hne (y) : (act y).Nonempty := by
    obtain ⟨x, hx, h⟩ := hex y
    exact ⟨x, hact.2 ⟨hx, h ▸ zero_lt_one⟩⟩
  let g' (y : X) (t : I) : NonemptyCompacts X :=
    (act y).sup' (hne y) fun x ↦ α x (cut (t - c x y))
  have hcut (x y) (t : I) : cut (t - c x y) ≤ t := by
    conv_rhs => rw [← cut_coe t]
    exact monotone_cut (by linarith [hc0 x y])
  refine ⟨g', ⟨fun y ↦ ?_, fun y ↦ ?_⟩, fun y t ↦ ?_⟩
  · -- approximation by a route
    have h2 (x : X) : ∃ β, x ∈ act y → IsRoute y β ∧ ∀ t, dist (β t) (α x t) ≤ δ := by
      by_cases hx : x ∈ act y
      · obtain ⟨β, hβ⟩ := (hrP x y (hc1 (hact.1 hx).2)).2
        exact ⟨β, fun _ ↦ hβ⟩
      · exact ⟨α x, fun h ↦ (hx h).elim⟩
    choose β hβ using h2
    refine ⟨fun t ↦ (act y).sup' (hne y) fun x ↦ β x (cut (t - c x y)), ⟨?_, fun s t hst ↦ ?_,
      fun t ↦ ?_, ?_, ?_⟩, fun t ↦ ?_⟩
    · exact Continuous.finset_sup'_apply _ fun x hx ↦
        (hβ x hx).1.continuous.comp (continuous_cut.comp (by fun_prop))
    · refine Finset.sup'_mono_fun fun x hx ↦ (hβ x hx).1.monotone (monotone_cut ?_)
      have h3 : (s : ℝ) ≤ t := hst
      linarith
    · exact Finset.sup'_induction (hne y) _ (fun _ h _ h' ↦ adm_sup h h')
        fun x hx ↦ (hβ x hx).1.adm _
    · have h3 (x) (hx : x ∈ act y) : β x (cut ((0 : I) - c x y)) = {y} := by
        rw [cut_of_nonpos (by rw [Icc.coe_zero]; linarith [hc0 x y]), (hβ x hx).1.zero]
      exact (Finset.sup'_congr (hne y) rfl h3).trans (Finset.sup'_const _ _)
    · obtain ⟨x, hx, h⟩ := hex y
      have hx' : x ∈ act y := hact.2 ⟨hx, h ▸ zero_lt_one⟩
      refine top_le_iff.1 (le_trans ?_ (Finset.le_sup' (fun x ↦ β x (cut ((1 : I) - c x y))) hx'))
      rw [h, cut_of_one_le (by simp), (hβ x hx').1.one]
    · refine (dist_sup'_le (hne y) hδ.le fun x hx ↦ ?_).trans (by simp only [δ]; linarith)
      rw [dist_comm]
      exact (hβ x hx).2 _
  · -- the oscillation
    have h2 (x : X) : ∃ η > 0, ∀ s t : I, dist s t < η → dist (α x s) (α x t) ≤ δ := by
      obtain ⟨η, hη, h⟩ := Metric.uniformContinuous_iff.1
        (CompactSpace.uniformContinuous_of_continuous (hα x).continuous) δ hδ
      exact ⟨η, hη, fun s t hst ↦ (h hst).le⟩
    choose η hη hαη using h2
    have h3 : ∀ᶠ z in 𝓝 y, ∀ x ∈ F, |c x z - c x y| < η x :=
      (Filter.eventually_all_finset F).2 fun x _ ↦
        Metric.tendsto_nhds.1 ((hc x).tendsto y) (η x) (hη x)
    have key {y₁ y₂ : X} (h : ∀ x ∈ F, |c x y₁ - c x y₂| < η x) (hy : dist y₁ y₂ < δ) (t : I) :
        Near ε' (g' y₁ t) (g' y₂ t) := by
      intro z hz
      obtain ⟨x, hx, hz⟩ := exists_of_mem_sup' hz
      have hx' := hact.1 hx
      have h4 : dist (α x (cut (t - c x y₁))) (α x (cut (t - c x y₂))) ≤ δ := by
        refine hαη x _ _ ((dist_cut_le _ _).trans_lt ?_)
        rw [show (t : ℝ) - c x y₁ - (t - c x y₂) = -(c x y₁ - c x y₂) by ring, abs_neg]
        exact h x hx'.1
      obtain ⟨w, hw, hzw⟩ := ((dist_le_iff hδ.le).1 h4).1 z hz
      by_cases hx2 : x ∈ act y₂
      · exact ⟨w, Finset.le_sup' (fun x ↦ α x (cut (t - c x y₂))) hx2 hw,
          hzw.trans (by simp only [δ]; linarith)⟩
      · have h5 : 1 ≤ c x y₂ := by
          by_contra! h5
          exact hx2 (hact.2 ⟨hx'.1, h5⟩)
        rw [cut_of_nonpos (by linarith [unitInterval.le_one t]), (hα x).zero] at hw
        obtain rfl : w = x := hw
        obtain ⟨x', hx3⟩ := hne y₂
        have h6 : x' ∈ α x' (cut (t - c x' y₂)) := (hα x').mem _
        refine ⟨x', Finset.le_sup' (fun x ↦ α x (cut (t - c x y₂))) hx3 h6, ?_⟩
        have h7 := (hc1 hx'.2).trans_le (hrδ w)
        have h8 := (hc1 (hact.1 hx3).2).trans_le (hrδ x')
        have h9 := dist_triangle4 z w y₁ x'
        have h10 := dist_triangle y₁ y₂ x'
        rw [dist_comm w y₁] at h9
        have h11 : 4 * δ = ε' := by simp only [δ]; ring
        linarith
    filter_upwards [h3, Metric.ball_mem_nhds y hδ] with z hz hzy t
    refine (dist_le_iff hε'.le).2 ⟨key hz hzy t, key (fun x hx ↦ ?_) ?_ t⟩
    · rw [abs_sub_comm]
      exact hz x hx
    · rw [dist_comm]
      exact hzy
  · -- the distance to the given function
    have h2 {x : X} (hx : x ∈ act y) : dist (g y t) (α x t) ≤ 2 * ε :=
      (dist_triangle _ (g x t) _).trans
        (by linarith [(hrP x y (hc1 (hact.1 hx).2)).1 t, hgα x t])
    refine (dist_le_iff (by positivity)).2 ⟨fun z hz ↦ ?_, ?_⟩
    · obtain ⟨x, hx, hz⟩ := exists_of_mem_sup' hz
      exact ((dist_le_iff (by positivity)).1 (h2 hx)).2 z ((hα x).monotone (hcut x y t) hz)
    · obtain ⟨x, hx, h⟩ := hex y
      have hx' : x ∈ act y := hact.2 ⟨hx, h ▸ zero_lt_one⟩
      refine ((dist_le_iff (by positivity)).1 (h2 hx')).1.mono le_rfl ?_ le_rfl
      have h3 : α x (cut (t - c x y)) = α x t := by rw [h, sub_zero, cut_coe]
      exact h3 ▸ Finset.le_sup' (fun x ↦ α x (cut (t - c x y))) hx'

/-- In a semi-Kelley continuum there are paths of continua from the points to the whole space which
depend continuously on the point. -/
public theorem exists_selection (hX : IsSemiKelley X) :
    ∃ f : X × I → NonemptyCompacts X, Continuous f ∧ (∀ x t, f (x, t) ∈ At x) ∧
      (∀ x, f (x, 0) = {x}) ∧ ∀ x, f (x, 1) = ⊤ := by
  obtain ⟨μ, hμ, hm⟩ := exists_strictMono (X := X)
  let D : ℝ := Metric.diam (univ : Set (NonemptyCompacts X)) + 1
  have hD : 0 < D := by
    have := Metric.diam_nonneg (s := (univ : Set (NonemptyCompacts X)))
    positivity
  have hdD (K L : NonemptyCompacts X) : dist K L ≤ D :=
    (Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ K) (mem_univ L)).trans
      (by simp only [D]; linarith)
  have hpos (n : ℕ) : 0 < D * (1 / 2 : ℝ) ^ n := by positivity
  -- the sequence of approximate selections
  choose α hα using fun x ↦ exists_arc hμ hm hX (top_mem_adm x)
  let g₀ : {g : X → I → NonemptyCompacts X // Approx (D * (1 / 2 : ℝ) ^ 0) g} :=
    ⟨α, fun x ↦ ⟨α x, ⟨(hα x).1, (hα x).2.1, (hα x).2.2.1, (hα x).2.2.2.1, (hα x).2.2.2.2⟩,
      fun t ↦ by rw [dist_self]; exact (hpos 0).le⟩, fun x ↦ .of_forall fun y t ↦ by
        rw [pow_zero, mul_one]
        exact hdD _ _⟩
  have hstep (n : ℕ) (g : {g : X → I → NonemptyCompacts X // Approx (D * (1 / 2 : ℝ) ^ n) g}) :
      ∃ g' : {g : X → I → NonemptyCompacts X // Approx (D * (1 / 2 : ℝ) ^ (n + 1)) g},
        ∀ x t, dist (g'.val x t) (g.val x t) ≤ 2 * (D * (1 / 2 : ℝ) ^ n) := by
    obtain ⟨g', h, h'⟩ := g.property.exists_next hμ hm hX (hpos (n + 1)) (by
      rw [pow_succ]
      linarith [hpos n])
    exact ⟨⟨g', h⟩, h'⟩
  choose S hS using hstep
  let G (n : ℕ) : {g : X → I → NonemptyCompacts X // Approx (D * (1 / 2 : ℝ) ^ n) g} :=
    Nat.rec (motive := fun n ↦ {g : X → I → NonemptyCompacts X // Approx (D * (1 / 2 : ℝ) ^ n) g})
      g₀ (fun n g ↦ S n g) n
  have hG (n : ℕ) (x t) : dist ((G n).val x t) ((G (n + 1)).val x t) ≤ 2 * D * (1 / 2 : ℝ) ^ n := by
    rw [dist_comm, mul_assoc]
    exact hS n (G n) x t
  -- the limit
  have hlim (p : X × I) : ∃ K, Tendsto (fun n ↦ (G n).val p.1 p.2) atTop (𝓝 K) :=
    cauchySeq_tendsto_of_complete
      (cauchySeq_of_le_geometric (1 / 2) (2 * D) (by norm_num) fun n ↦ hG n p.1 p.2)
  choose f hf using hlim
  have hfG (n : ℕ) (x t) : dist ((G n).val x t) (f (x, t)) ≤ 4 * (D * (1 / 2 : ℝ) ^ n) := by
    refine (dist_le_of_le_geometric_of_tendsto (1 / 2) (2 * D) (by norm_num)
      (fun n ↦ hG n x t) (hf (x, t)) n).trans_eq ?_
    ring
  have hfα (n : ℕ) (x) : ∃ α, IsRoute x α ∧ ∀ t, dist (f (x, t)) (α t) ≤
      5 * (D * (1 / 2 : ℝ) ^ n) := by
    obtain ⟨α, hα, h⟩ := (G n).property.1 x
    refine ⟨α, hα, fun t ↦ (dist_triangle_left _ _ ((G n).val x t)).trans ?_⟩
    linarith [hfG n x t, h t]
  have hsmall {ε : ℝ} (hε : 0 < ε) : ∃ n, D * (1 / 2 : ℝ) ^ n < ε := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε hD) (show (1 / 2 : ℝ) < 1 by norm_num)
    exact ⟨n, by rwa [lt_div_iff₀' hD] at hn⟩
  have hend (x : X) (t : I) (K : NonemptyCompacts X) (hK : ∀ α, IsRoute x α → α t = K) :
      f (x, t) = K := by
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := hsmall (show 0 < ε / 5 by positivity)
    obtain ⟨α, hα, h⟩ := hfα n x
    rw [← hK α hα]
    linarith [h t]
  refine ⟨f, ?_, fun x t ↦ ?_, fun x ↦ hend x 0 _ fun α hα ↦ hα.zero,
    fun x ↦ hend x 1 _ fun α hα ↦ hα.one⟩
  · refine continuous_iff_continuousAt.2 fun ⟨x, t⟩ ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := hsmall (show 0 < ε / 20 by positivity)
    obtain ⟨α, hα, h⟩ := hfα n x
    have h1 := (G n).property.2 x
    have h2 := Metric.tendsto_nhds.1 (hα.continuous.tendsto t) (D * (1 / 2 : ℝ) ^ n) (hpos n)
    rw [nhds_prod_eq]
    filter_upwards [h1.prod_mk h2] with ⟨y, s⟩ ⟨hy, hs⟩
    have h3 := dist_triangle4 (f (y, s)) ((G n).val y s) ((G n).val x s) (f (x, s))
    have h4 := dist_triangle4 (f (x, s)) (α s) (α t) (f (x, t))
    have h5 := dist_triangle (f (y, s)) (f (x, s)) (f (x, t))
    have h6 := hfG n y s
    have h7 := h t
    rw [dist_comm] at h6 h7
    linarith [hy s, hfG n x s, h s]
  · refine (isClosed_at x).closure_subset (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
    obtain ⟨n, hn⟩ := hsmall (show 0 < ε / 5 by positivity)
    obtain ⟨α, hα, h⟩ := hfα n x
    exact ⟨α t, adm_subset x (hα.adm t), (h t).trans_lt (by linarith)⟩

end TopologyByExample.OpenProblems.Resolved.SemiKelley
