/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.Analysis.Calculus.Darboux

/-!
# The composition of two derivatives is a connectivity function

For everywhere finite derivatives `f` and `g`, the graph of `f ∘ g` over every connected set is
connected. The only properties of `f` and `g` that are used are that they are Darboux functions of
Baire class one.

The composite itself need not be of Baire class one. The idea is to keep the intermediate value
as a coordinate. The graph `E = {(x, m x)}` of the inner function over a compact interval is a
`Gδ` in the plane, and on `E` the function `(x, m x) ↦ f (m x)` is of Baire class one. So if the
graph `{(x, m x, f (m x))}` had a separation while `E` is connected, the set of points of `E` in
both colour closures would have a point of relative continuity of `f ∘ snd`. A suitable closed
box around that point, together with the Darboux property, then yields a nonempty proper clopen
subset of `E`. Applying this step with `m = id` and then with `m = g` gives the result.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4510

/-- The intermediate value property. -/
private def Darb (H : ℝ → ℝ) : Prop :=
  ∀ a b : ℝ, uIcc (H a) (H b) ⊆ H '' uIcc a b

private theorem Darb.comp {H K : ℝ → ℝ} (hH : Darb H) (hK : Darb K) : Darb (H ∘ K) := by
  intro a b c hc
  obtain ⟨d, hd, rfl⟩ := hH (K a) (K b) hc
  obtain ⟨e, he, rfl⟩ := hK a b hd
  exact ⟨e, he, rfl⟩

/-- A point where a Darboux function is close to `z` is approached from both sides by such
points. -/
private theorem two_sided {H : ℝ → ℝ} (hH : Darb H) {t z r δ : ℝ} (hr : 0 < r) (hδ : 0 < δ)
    (ht : |H t - z| < r / 2) :
    (∃ a ∈ Ioo (t - δ) t, |H a - z| < r) ∧ (∃ b ∈ Ioo t (t + δ), |H b - z| < r) := by
  have key : ∀ s : ℝ, s ≠ t → |s - t| < δ → ∃ c ∈ uIcc s t, c ≠ t ∧ |H c - z| < r := by
    intro s hst hs
    by_cases h : |H s - z| < r
    · exact ⟨s, left_mem_uIcc, hst, h⟩
    have h1 := abs_lt.1 ht
    have : ∃ w ∈ uIcc (H s) (H t), |w - z| = 3 * r / 4 := by
      rcases le_abs.1 (not_lt.1 h) with h2 | h2
      · refine ⟨z + 3 * r / 4, mem_uIcc.2 (Or.inr ⟨by linarith, by linarith⟩), ?_⟩
        rw [add_sub_cancel_left, abs_of_pos (by positivity)]
      · refine ⟨z - 3 * r / 4, mem_uIcc.2 (Or.inl ⟨by linarith, by linarith⟩), ?_⟩
        rw [sub_sub_cancel_left, abs_neg, abs_of_pos (by positivity)]
    obtain ⟨w, hw, hwz⟩ := this
    obtain ⟨c, hc, rfl⟩ := hH s t hw
    refine ⟨c, hc, ?_, by linarith⟩
    rintro rfl
    linarith
  constructor
  · obtain ⟨c, hc, hct, hcz⟩ := key (t - δ / 2) (by linarith) (by
      rw [sub_sub_cancel_left, abs_neg, abs_of_pos (by positivity)]; linarith)
    rw [uIcc_of_le (by linarith)] at hc
    exact ⟨c, ⟨by linarith [hc.1], lt_of_le_of_ne hc.2 hct⟩, hcz⟩
  · obtain ⟨c, hc, hct, hcz⟩ := key (t + δ / 2) (by linarith) (by
      rw [add_sub_cancel_left, abs_of_pos (by positivity)]; linarith)
    rw [uIcc_of_ge (by linarith)] at hc
    exact ⟨c, ⟨lt_of_le_of_ne hc.1 hct.symm, by linarith [hc.2]⟩, hcz⟩

/-- A pointwise limit of continuous functions on a Baire space has a point of continuity. -/
private theorem exists_continuousAt {X : Type*} [TopologicalSpace X] [BaireSpace X] [Nonempty X]
    (w : ℕ → X → ℝ) (h : X → ℝ) (hw : ∀ n, Continuous (w n))
    (hlim : ∀ x, Tendsto (fun n ↦ w n x) atTop (𝓝 (h x))) : ∃ p, ContinuousAt h p := by
  let O : ℝ → Set X := fun ε ↦ ⋃₀ {U | IsOpen U ∧ ∀ x ∈ U, ∀ y ∈ U, dist (h x) (h y) ≤ ε}
  have hO : ∀ ε, IsOpen (O ε) := fun ε ↦ isOpen_sUnion fun U hU ↦ hU.1
  have hd : ∀ ε > 0, Dense (O ε) := by
    intro ε hε
    let F : ℕ → Set X := fun N ↦
      ⋂ n, ⋂ (_ : N ≤ n), ⋂ k, ⋂ (_ : N ≤ k), {x | dist (w n x) (w k x) ≤ ε / 3}
    have hF : ∀ N, IsClosed (F N) := fun N ↦ isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
        isClosed_le ((hw n).dist (hw k)) continuous_const
    have hcover : ⋃ N, F N = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.1 (hlim x).cauchySeq (ε / 3) (by positivity)
      refine mem_iUnion.2 ⟨N, ?_⟩
      simp only [F, mem_iInter, mem_ofPred_eq]
      exact fun n hn k hk ↦ (hN n hn k hk).le
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨x0, hx0V, hx0⟩ :=
      (dense_iUnion_interior_of_closed hF hcover).inter_open_nonempty V hV hVne
    obtain ⟨N, hN⟩ := mem_iUnion.1 hx0
    let U := V ∩ interior (F N) ∩ {x | dist (w N x) (w N x0) < ε / 6}
    have hU : IsOpen U :=
      (hV.inter isOpen_interior).inter (isOpen_lt ((hw N).dist continuous_const) continuous_const)
    have hx0U : x0 ∈ U := ⟨⟨hx0V, hN⟩, by
      simp only [mem_ofPred_eq, dist_self]; positivity⟩
    refine ⟨x0, hx0V, U, ⟨hU, ?_⟩, hx0U⟩
    have happ : ∀ x ∈ U, dist (w N x) (h x) ≤ ε / 3 := by
      intro x hx
      have hxF := interior_subset hx.1.2
      simp only [F, mem_iInter, mem_ofPred_eq] at hxF
      refine le_of_tendsto ((tendsto_const_nhds (x := w N x)).dist (hlim x)) ?_
      filter_upwards [eventually_ge_atTop N] with k hk
      exact hxF N le_rfl k hk
    intro x hx y hy
    have h1 := happ x hx
    have h2 := happ y hy
    have h3 : dist (w N x) (w N x0) < ε / 6 := hx.2
    have h4 : dist (w N y) (w N x0) < ε / 6 := hy.2
    have h5 := dist_triangle4 (h x) (w N x) (w N y) (h y)
    have h6 := dist_triangle_right (w N x) (w N y) (w N x0)
    rw [dist_comm (h x) (w N x)] at h5
    linarith
  have hG : Dense (⋂ n : ℕ, O (1 / (n + 1))) :=
    dense_iInter_of_isOpen (fun n ↦ hO _) fun n ↦ hd _ (by positivity)
  obtain ⟨p, hp⟩ := hG.nonempty
  refine ⟨p, Metric.continuousAt_iff'.2 fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨U, hU, hpU⟩ := mem_iInter.1 hp n
  filter_upwards [hU.1.mem_nhds hpU] with x hx
  exact (hU.2 x hx p hpU).trans_lt hn

/-- The key step: at a point of relative continuity no separation is possible. -/
private theorem step {m f : ℝ → ℝ} (hm : Darb m) (hf : Darb f) {α β : ℝ}
    (hE : IsPreconnected ((fun x ↦ (x, m x)) '' Icc α β))
    {U V : Set ((ℝ × ℝ) × ℝ)} (hU : IsOpen U)
    (hcover : ∀ x ∈ Icc α β, ((x, m x), f (m x)) ∈ U ∨ ((x, m x), f (m x)) ∈ V)
    (hdisj : ∀ x ∈ Icc α β, ((x, m x), f (m x)) ∈ U → ((x, m x), f (m x)) ∉ V)
    {p : ℝ} (hp : p ∈ Icc α β) (hpU : ((p, m p), f (m p)) ∈ U)
    (hpV : (p, m p) ∈ closure ((fun x ↦ (x, m x)) ''
      {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ V}))
    (hcont : ∀ ε > 0, ∃ δ > 0, ∀ s ∈ Icc α β,
      (s, m s) ∈ closure ((fun x ↦ (x, m x)) ''
        {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ U}) →
      (s, m s) ∈ closure ((fun x ↦ (x, m x)) ''
        {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ V}) →
      dist (s, m s) (p, m p) < δ → |f (m s) - f (m p)| < ε) : False := by
  set P : ℝ → ℝ × ℝ := fun x ↦ (x, m x) with hPdef
  set R : Set ℝ := {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ U} with hRdef
  set Bl : Set ℝ := {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ V} with hBldef
  set z := f (m p) with hz
  have hPinj : Injective P := fun a b h ↦ (Prod.ext_iff.1 h).1
  -- openness of the red colour
  obtain ⟨r, hr, hred⟩ := Metric.isOpen_iff.1 hU _ hpU
  obtain ⟨δ₁, hδ₁, hM⟩ := hcont (r / 2) (by positivity)
  set δ := min r δ₁ with hδdef
  have hδ : 0 < δ := lt_min hr hδ₁
  have hred' : ∀ x ∈ Icc α β, |x - p| < δ → |m x - m p| < δ → |f (m x) - z| < r → x ∈ R := by
    intro x hx h1 h2 h3
    refine ⟨hx, hred ?_⟩
    rw [Metric.mem_ball, Prod.dist_eq, Prod.dist_eq]
    exact max_lt (max_lt (h1.trans_le (min_le_left _ _)) (h2.trans_le (min_le_left _ _))) h3
  have hz0 : |f (m p) - z| < r / 2 := by
    rw [hz, sub_self, abs_zero]; positivity
  -- the closed box
  obtain ⟨⟨a, ha, haz⟩, ⟨b, hb, hbz⟩⟩ := two_sided hf hr hδ hz0
  obtain ⟨⟨a0, ha0, ha0z⟩, ⟨b0, hb0, hb0z⟩⟩ :=
    two_sided (hf.comp hm) (t := p) (z := z) hr hδ hz0
  have hbox : ∀ x y : ℝ, x ∈ Icc a0 b0 → y ∈ Icc a b → |x - p| < δ ∧ |y - m p| < δ := by
    intro x y hx hy
    constructor <;> rw [abs_lt]
    · constructor <;> linarith [hx.1, hx.2, ha0.1, hb0.2]
    · constructor <;> linarith [hy.1, hy.2, ha.1, hb.2]
  have hopen : IsOpen (Ioo a0 b0 ×ˢ Ioo a b) := isOpen_Ioo.prod isOpen_Ioo
  have hPp : P p ∈ Ioo a0 b0 ×ˢ Ioo a b := ⟨⟨ha0.2, hb0.1⟩, ⟨ha.2, hb.1⟩⟩
  obtain ⟨_, hqbox, q, hq, rfl⟩ := mem_closure_iff.1 hpV _ hopen hPp
  -- a blue point of the box has a bad value
  have hbad : ∀ x ∈ Bl, x ∈ Icc a0 b0 → m x ∈ Icc a b → r ≤ |f (m x) - z| := by
    intro x hx h1 h2
    by_contra h
    have hb' := hbox x (m x) h1 h2
    have hxR := hred' x hx.1 hb'.1 hb'.2 (not_le.1 h)
    exact hdisj x hx.1 hxR.2 hx.2
  -- the maximal interval
  set D : Set ℝ := {t | |f t - z| < r} with hD
  have hqD : m q ∈ Dᶜ := fun h ↦
    (hbad q hq (Ioo_subset_Icc_self hqbox.1) (Ioo_subset_Icc_self hqbox.2)).not_gt h
  set L := connectedComponentIn Dᶜ (m q) with hL
  have hqL : m q ∈ L := mem_connectedComponentIn hqD
  have hLD : L ⊆ Dᶜ := connectedComponentIn_subset _ _
  have hLc : L.OrdConnected := isPreconnected_connectedComponentIn.ordConnected
  have haD : a ∈ D := haz
  have hbD : b ∈ D := hbz
  have hLab : L ⊆ Ioo a b := by
    intro t ht
    constructor
    · by_contra h
      exact hLD (hLc.out ht hqL ⟨not_lt.1 h, hqbox.2.1.le⟩) haD
    · by_contra h
      exact hLD (hLc.out hqL ht ⟨hqbox.2.2.le, not_lt.1 h⟩) hbD
  have hLcl : ∀ t ∈ closure L, r / 2 ≤ |f t - z| := by
    intro t ht
    by_contra h
    have h' : |f t - z| < r / 2 := not_le.1 h
    have htD : t ∈ D := show |f t - z| < r by linarith
    have htq : m q ≠ t := fun he ↦ hqD (he ▸ htD)
    rcases lt_or_gt_of_ne htq with hlt | hgt
    · obtain ⟨⟨c, hc, hcz⟩, -⟩ := two_sided hf hr (sub_pos.2 hlt) h'
      rw [sub_sub_cancel] at hc
      obtain ⟨l, hlc, hlL⟩ := mem_closure_iff.1 ht (Ioi c) isOpen_Ioi hc.2
      exact hLD (hLc.out hqL hlL ⟨hc.1.le, le_of_lt hlc⟩) hcz
    · obtain ⟨-, ⟨c, hc, hcz⟩⟩ := two_sided hf hr (sub_pos.2 hgt) h'
      rw [add_sub_cancel] at hc
      obtain ⟨l, hlc, hlL⟩ := mem_closure_iff.1 ht (Iio c) isOpen_Iio hc.1
      exact hLD (hLc.out hlL hqL ⟨le_of_lt hlc, hc.2.le⟩) hcz
  -- the clopen set
  set S : Set ℝ := {x | x ∈ Bl ∧ x ∈ Icc a0 b0 ∧ m x ∈ L} with hS
  set O : Set (ℝ × ℝ) := ⋃₀ {N | IsOpen N ∧ N ∩ P '' Icc α β ⊆ P '' S} with hOdef
  have hOopen : IsOpen O := isOpen_sUnion fun N hN ↦ hN.1
  have hOS : ∀ w ∈ O, w ∈ P '' Icc α β → w ∈ P '' S := by
    rintro w ⟨N, hN, hwN⟩ hwE
    exact hN.2 ⟨hwN, hwE⟩
  have hclO : ∀ w ∈ P '' Icc α β, w ∈ closure (P '' S) → w ∈ O := by
    rintro _ ⟨s, hs, rfl⟩ hcl
    have hbc : P s ∈ Icc a0 b0 ×ˢ closure L := by
      refine closure_minimal ?_ (isClosed_Icc.prod isClosed_closure) hcl
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨hx.2.1, subset_closure hx.2.2⟩
    have hsa : s ∈ Icc a0 b0 := hbc.1
    have hsL : m s ∈ closure L := hbc.2
    have hsab : m s ∈ Icc a b :=
      closure_minimal (hLab.trans Ioo_subset_Icc_self) isClosed_Icc hsL
    have hsW := hbox s (m s) hsa hsab
    have hsV : P s ∈ closure (P '' Bl) :=
      closure_mono (image_mono (show S ⊆ Bl from fun _ hx ↦ hx.1)) hcl
    have hsU : P s ∉ closure (P '' R) := by
      intro h
      have hdist : dist (P s) (P p) < δ₁ := by
        rw [Prod.dist_eq]
        exact max_lt (hsW.1.trans_le (min_le_right _ _)) (hsW.2.trans_le (min_le_right _ _))
      exact (hM s hs h hsV hdist).not_ge (hLcl _ hsL)
    have hsR : s ∉ R := fun h ↦ hsU (subset_closure ⟨s, h, rfl⟩)
    have hsfar : ¬|f (m s) - z| < r := fun h ↦ hsR (hred' s hs hsW.1 hsW.2 h)
    have hsin : P s ∈ Ioo a0 b0 ×ˢ Ioo a b := by
      refine ⟨⟨lt_of_le_of_ne hsa.1 ?_, lt_of_le_of_ne hsa.2 ?_⟩,
        ⟨lt_of_le_of_ne hsab.1 ?_, lt_of_le_of_ne hsab.2 ?_⟩⟩
      · intro h
        exact hsfar (show |f (m (P s).1) - z| < r by rw [show (P s).1 = a0 from h.symm]; exact ha0z)
      · intro h
        exact hsfar (show |f (m (P s).1) - z| < r by rw [show (P s).1 = b0 from h]; exact hb0z)
      · intro h
        exact hsfar (show |f (P s).2 - z| < r by rw [show (P s).2 = a from h.symm]; exact haz)
      · intro h
        exact hsfar (show |f (P s).2 - z| < r by rw [show (P s).2 = b from h]; exact hbz)
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1
      (hopen.inter isClosed_closure.isOpen_compl) (P s) ⟨hsin, hsU⟩
    have hmem : ∀ x : ℝ, |x - s| < ε → |m x - m s| < ε → P x ∈ Metric.ball (P s) ε := by
      intro x h1 h2
      rw [Metric.mem_ball, Prod.dist_eq]
      exact max_lt h1 h2
    have hmem' : ∀ x : ℝ, P x ∈ Metric.ball (P s) ε → |x - s| < ε ∧ |m x - m s| < ε := by
      intro x hx
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hx
      exact hx
    have hblue : ∀ x ∈ Icc α β, P x ∈ Metric.ball (P s) ε →
        x ∈ Bl ∧ x ∈ Icc a0 b0 ∧ m x ∈ Icc a b := by
      intro x hx hxb
      have h := hball hxb
      refine ⟨⟨hx, (hcover x hx).resolve_left fun hxU ↦ ?_⟩, Ioo_subset_Icc_self h.1.1,
        Ioo_subset_Icc_self h.1.2⟩
      exact h.2 (subset_closure ⟨x, ⟨hx, hxU⟩, rfl⟩)
    refine ⟨Metric.ball (P s) ε, ⟨Metric.isOpen_ball, ?_⟩, Metric.mem_ball_self hε⟩
    rintro _ ⟨htb, t, ht, rfl⟩
    obtain ⟨_, hs'b, s', hs', rfl⟩ := mem_closure_iff.1 hcl _ Metric.isOpen_ball
      (Metric.mem_ball_self hε)
    have htB := hblue t ht htb
    refine ⟨t, ⟨htB.1, htB.2.1, ?_⟩, rfl⟩
    have hsub : uIcc (m s') (m t) ⊆ Dᶜ := by
      intro c hc
      obtain ⟨x, hx, rfl⟩ := hm s' t hc
      have h1 := hmem' s' hs'b
      have h2 := hmem' t htb
      have hxI : x ∈ Icc α β := ordConnected_Icc.uIcc_subset hs'.1.1 ht hx
      have hxs : |x - s| < ε := by
        have : x ∈ Ioo (s - ε) (s + ε) := by
          refine ordConnected_Ioo.uIcc_subset ?_ ?_ hx
          · exact ⟨by linarith [(abs_lt.1 h1.1).1], by linarith [(abs_lt.1 h1.1).2]⟩
          · exact ⟨by linarith [(abs_lt.1 h2.1).1], by linarith [(abs_lt.1 h2.1).2]⟩
        rw [abs_lt]
        constructor <;> linarith [this.1, this.2]
      have hxm : |m x - m s| < ε := by
        have : m x ∈ Ioo (m s - ε) (m s + ε) := by
          refine ordConnected_Ioo.uIcc_subset ?_ ?_ hc
          · exact ⟨by linarith [(abs_lt.1 h1.2).1], by linarith [(abs_lt.1 h1.2).2]⟩
          · exact ⟨by linarith [(abs_lt.1 h2.2).1], by linarith [(abs_lt.1 h2.2).2]⟩
        rw [abs_lt]
        constructor <;> linarith [this.1, this.2]
      have hxB := hblue x hxI (hmem x hxs hxm)
      exact (hbad x hxB.1 hxB.2.1 hxB.2.2).not_gt
    have h1 : uIcc (m s') (m t) ⊆ connectedComponentIn Dᶜ (m s') :=
      isPreconnected_uIcc.subset_connectedComponentIn left_mem_uIcc hsub
    rw [hL, connectedComponentIn_eq hs'.2.2]
    exact h1 right_mem_uIcc
  have hqS : q ∈ S :=
    ⟨hq, Ioo_subset_Icc_self hqbox.1, hqL⟩
  have hpS : P p ∉ P '' S := by
    intro h
    have : p ∈ S := hPinj.mem_set_image.1 h
    have hpD : m p ∈ D := show |f (m p) - z| < r by linarith
    exact hLD this.2.2 hpD
  have hpE : P p ∈ P '' Icc α β := ⟨p, hp, rfl⟩
  have hqE : P q ∈ P '' Icc α β := ⟨q, hq.1, rfl⟩
  have h := hE O (closure (P '' S))ᶜ hOopen isClosed_closure.isOpen_compl
    (fun w hw ↦ by
      by_cases hc : w ∈ closure (P '' S)
      · exact Or.inl (hclO w hw hc)
      · exact Or.inr hc)
    ⟨P q, hqE, hclO _ hqE (subset_closure ⟨q, hqS, rfl⟩)⟩
    ⟨P p, hpE, fun hc ↦ hpS (hOS _ (hclO _ hpE hc) hpE)⟩
  obtain ⟨w, hwE, hwO, hwc⟩ := h
  exact hwc (subset_closure (hOS w hwO hwE))

/-- If the graph of `m` over a compact interval is connected, then so is the graph of
`(m, f ∘ m)`. -/
private theorem lift {m f : ℝ → ℝ} (hm : Darb m) (hf : Darb f) (v w : ℕ → ℝ → ℝ)
    (hv : ∀ n, Continuous (v n)) (hvl : ∀ x, Tendsto (fun n ↦ v n x) atTop (𝓝 (m x)))
    (hw : ∀ n, Continuous (w n)) (hwl : ∀ x, Tendsto (fun n ↦ w n x) atTop (𝓝 (f x)))
    {α β : ℝ} (hE : IsPreconnected ((fun x ↦ (x, m x)) '' Icc α β)) :
    IsPreconnected ((fun x ↦ ((x, m x), f (m x))) '' Icc α β) := by
  have hGδ : IsGδ ((fun x ↦ (x, m x)) '' Icc α β) := by
    have heq : (fun x ↦ (x, m x)) '' Icc α β = (Icc α β ×ˢ univ) ∩
        ⋂ k : ℕ, ⋂ N : ℕ, ⋃ n, ⋃ (_ : N ≤ n),
          {z : ℝ × ℝ | dist (v n z.1) z.2 < 1 / (k + 1)} := by
      ext ⟨x, y⟩
      simp only [mem_image, Prod.mk.injEq, mem_inter_iff, mem_prod, mem_univ, and_true,
        mem_iInter, mem_iUnion, mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨t, ht, rfl, rfl⟩
        refine ⟨ht, fun k N ↦ ?_⟩
        have hk : (0 : ℝ) < 1 / (k + 1) := by positivity
        obtain ⟨n, hn, hn'⟩ := ((eventually_ge_atTop N).and
          (Metric.tendsto_nhds.1 (hvl t) _ hk)).exists
        exact ⟨n, hn, hn'⟩
      · rintro ⟨hx, h⟩
        refine ⟨x, hx, rfl, ?_⟩
        refine eq_of_forall_dist_le fun ε hε ↦ ?_
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
        obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 (hvl x) _ (half_pos hε)
        obtain ⟨n, hn, hn'⟩ := h k N
        have h1 := hN n hn
        have h2 := dist_triangle_left (m x) y (v n x)
        linarith
    rw [heq]
    refine (isClosed_Icc.prod isClosed_univ).isGδ.inter ?_
    refine IsGδ.iInter fun k ↦ IsGδ.iInter fun N ↦ IsOpen.isGδ ?_
    exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
      isOpen_lt (((hv n).comp continuous_fst).dist continuous_snd) continuous_const
  intro U V hU hV hsub hneU hneV
  by_contra hcon
  have hcover : ∀ x ∈ Icc α β, ((x, m x), f (m x)) ∈ U ∨ ((x, m x), f (m x)) ∈ V :=
    fun x hx ↦ hsub ⟨x, hx, rfl⟩
  have hdisj : ∀ x ∈ Icc α β, ((x, m x), f (m x)) ∈ U → ((x, m x), f (m x)) ∉ V :=
    fun x hx h1 h2 ↦ hcon ⟨_, ⟨x, hx, rfl⟩, h1, h2⟩
  set P : ℝ → ℝ × ℝ := fun x ↦ (x, m x) with hPdef
  set R : Set ℝ := {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ U} with hRdef
  set Bl : Set ℝ := {x | x ∈ Icc α β ∧ ((x, m x), f (m x)) ∈ V} with hBldef
  set M : Set (ℝ × ℝ) := P '' Icc α β ∩ (closure (P '' R) ∩ closure (P '' Bl)) with hMdef
  have hMne : M.Nonempty := by
    refine isPreconnected_closed_iff.1 hE _ _ isClosed_closure isClosed_closure ?_ ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      rcases hcover x hx with h | h
      · exact Or.inl (subset_closure ⟨x, ⟨hx, h⟩, rfl⟩)
      · exact Or.inr (subset_closure ⟨x, ⟨hx, h⟩, rfl⟩)
    · obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := hneU
      exact ⟨P x, ⟨x, hx, rfl⟩, subset_closure ⟨x, ⟨hx, h⟩, rfl⟩⟩
    · obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := hneV
      exact ⟨P x, ⟨x, hx, rfl⟩, subset_closure ⟨x, ⟨hx, h⟩, rfl⟩⟩
  have hMGδ : IsGδ M := hGδ.inter (isClosed_closure.inter isClosed_closure).isGδ
  have : PolishSpace M := hMGδ.polishSpace
  have : Nonempty M := hMne.to_subtype
  obtain ⟨⟨c, hc⟩, hcc⟩ := exists_continuousAt (X := M) (fun n z ↦ w n z.val.2)
    (fun z ↦ f z.val.2) (fun n ↦ (hw n).comp (continuous_snd.comp continuous_subtypeVal))
    (fun z ↦ hwl _)
  obtain ⟨p, hp, rfl⟩ := hc.1
  have hcont : ∀ ε > 0, ∃ δ > 0, ∀ s ∈ Icc α β, P s ∈ closure (P '' R) →
      P s ∈ closure (P '' Bl) → dist (P s) (P p) < δ → |f (m s) - f (m p)| < ε := by
    intro ε hε
    obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.1 hcc ε hε
    refine ⟨δ, hδ, fun s hs h1 h2 h3 ↦ ?_⟩
    have := h (x := ⟨P s, ⟨s, hs, rfl⟩, h1, h2⟩) h3
    rwa [Real.dist_eq] at this
  rcases hcover p hp with h | h
  · exact step hm hf hE hU hcover hdisj hp h hc.2.2 hcont
  · refine step hm hf hE hV (fun x hx ↦ (hcover x hx).symm) (fun x hx h1 h2 ↦ hdisj x hx h2 h1)
      hp h hc.2.1 fun ε hε ↦ ?_
    obtain ⟨δ, hδ, h'⟩ := hcont ε hε
    exact ⟨δ, hδ, fun s hs h1 h2 ↦ h' s hs h2 h1⟩

/-- An everywhere finite derivative is a Darboux function of Baire class one. -/
private theorem derivative {f : ℝ → ℝ} (hf : IsEverywhereDerivative f) :
    Darb f ∧ ∃ v : ℕ → ℝ → ℝ, (∀ n, Continuous (v n)) ∧
      ∀ x, Tendsto (fun n ↦ v n x) atTop (𝓝 (f x)) := by
  obtain ⟨F, hF⟩ := hf
  have hd : ∀ x, HasDerivAt F (f x) x := by
    intro x
    rw [hasDerivAt_iff_tendsto_slope_zero]
    refine (hF x).congr fun h ↦ ?_
    rw [smul_eq_mul, div_eq_inv_mul]
  have hFc : Continuous F := continuous_iff_continuousAt.2 fun x ↦ (hd x).continuousAt
  constructor
  · intro a b
    have h : (f '' uIcc a b).OrdConnected :=
      ordConnected_uIcc.image_hasDerivWithinAt fun x _ ↦ (hd x).hasDerivWithinAt
    exact h.uIcc_subset ⟨a, left_mem_uIcc, rfl⟩ ⟨b, right_mem_uIcc, rfl⟩
  · refine ⟨fun n x ↦ (F (x + 1 / (n + 1)) - F x) / (1 / (n + 1)), fun n ↦ ?_, fun x ↦ ?_⟩
    · exact ((hFc.comp (continuous_id.add continuous_const)).sub hFc).div_const _
    · refine (hF x).comp (tendsto_nhdsWithin_iff.2 ⟨tendsto_one_div_add_atTop_nhds_zero_nat, ?_⟩)
      exact Eventually.of_forall fun n ↦ by
        have : (0 : ℝ) < 1 / (n + 1) := by positivity
        exact this.ne'

/-- The composition of two everywhere finite derivatives is a connectivity function. -/
theorem proved : CompositionOfTwoDerivativesIsConnectivity := by
  intro f g hf hg C hC
  obtain ⟨hfD, w, hw, hwl⟩ := derivative hf
  obtain ⟨hgD, v, hv, hvl⟩ := derivative hg
  have hI : ∀ α β : ℝ, IsPreconnected ((fun x ↦ (x, f (g x))) '' Icc α β) := by
    intro α β
    have hid : Darb id := fun a b ↦ by simp
    have h0 : IsPreconnected ((fun x : ℝ ↦ (x, id x)) '' Icc α β) :=
      isPreconnected_Icc.image _ (continuous_id.prodMk continuous_id).continuousOn
    have h1 := lift hid hgD (fun _ ↦ id) v (fun _ ↦ continuous_id)
      (fun x ↦ tendsto_const_nhds) hv hvl h0
    have hproj : Continuous fun z : (ℝ × ℝ) × ℝ ↦ (z.1.1, z.2) :=
      (continuous_fst.comp continuous_fst).prodMk continuous_snd
    have h2 := h1.image _ hproj.continuousOn
    rw [image_image] at h2
    have h3 := lift hgD hfD v w hv hvl hw hwl h2
    have h4 := h3.image _ hproj.continuousOn
    rwa [image_image] at h4
  have hset : {p : ℝ × ℝ | p.fst ∈ C ∧ p.snd = (f ∘ g) p.fst} = (fun x ↦ (x, f (g x))) '' C := by
    ext ⟨x, y⟩
    simp only [mem_ofPred_eq, mem_image, Prod.mk.injEq, comp_apply]
    constructor
    · rintro ⟨hx, rfl⟩
      exact ⟨x, hx, rfl, rfl⟩
    · rintro ⟨t, ht, rfl, rfl⟩
      exact ⟨ht, rfl⟩
  rw [hset]
  refine ⟨hC.nonempty.image _, isPreconnected_of_forall_pair ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  have hsub : uIcc x y ⊆ C := hC.isPreconnected.ordConnected.uIcc_subset hx hy
  exact ⟨_, image_mono hsub, ⟨x, left_mem_uIcc, rfl⟩, ⟨y, right_mem_uIcc, rfl⟩, hI _ _⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4510
