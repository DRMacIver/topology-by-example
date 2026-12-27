/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Bounds

@[expose] public section

/-! # HybridCharts, Domains

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

lemma isOpenMap_f (c : ℂ) : IsOpenMap (f c) := by
  have han : AnalyticOnNhd ℂ (f c) univ := fun z _ => by
    have : Differentiable ℂ (f c) := (differentiable_pow 2).add_const c
    exact this.analyticAt z
  rcases han.is_constant_or_isOpen isPreconnected_univ with ⟨w, hw⟩ | h
  · have h0 := hw 0 trivial
    have h1 := hw 1 trivial
    simp only [f] at h0 h1
    exact absurd (h1.trans h0.symm) (by norm_num)
  · exact fun s hs => h s (subset_univ _) hs

lemma isOpenMap_iter (c : ℂ) (i : ℕ) : IsOpenMap ((f c)^[i]) := by
  induction i with
  | zero => exact IsOpenMap.id
  | succ i ih => rw [Function.iterate_succ]; exact ih.comp (isOpenMap_f c)

section
variable {y : M} {b M' δ θ L : ℝ}

/-- The open set `𝒪_i` of parameters of the chart, [Jas26a, Section 8.3]; `Q'` is replaced in (c) by the fixed compact set
`T` between it and `Q`, and pairwise disjointness, which follows, is left out. -/
def OO (X : Chart y b M' δ θ) (L : ℝ) (p : ℕ) (a : ℂ) : Set ℂ :=
  {c | A p c ≠ 0 ∧ ‖c‖ < 4 ∧ ‖hR p X.U c - X.h₀‖ < X.r ∧ (∀ z ∈ closure X.Up, ‖Ret p c z‖ < L / 2) ∧
    (∀ z ∈ closure X.Q, ‖z / A p c‖ < 8) ∧
    (∀ i ∈ Finset.Ico 1 p, ∀ z ∈ X.T, ‖(f c)^[i] (z / A p c)‖ < 8 ∧ A p c * (f c)^[i] (z / A p c) ∉ closure X.Q) ∧
    Linked p c (pre (A p c) X.Q) a}

/-- What holds on the closure of `𝒪_i` ([Jas26a, Lemma 8.3]). -/
structure Weak (X : Chart y b M' δ θ) (L : ℝ) (p : ℕ) (a c : ℂ) : Prop where
  A0 : A p c ≠ 0
  lt : ‖c‖ < 4
  near : ‖hR p X.U c - X.h₀‖ ≤ X.r
  bd : ∀ z ∈ closure X.Up, ‖Ret p c z‖ ≤ L / 2
  adm : Adm p c (pre (A p c) (cs (fn (hR p X.U c)) X.U X.Q)) (pre (A p c) X.Q)
  link : Linked p c (pre (A p c) X.Q) a

variable (X : Chart y b M' δ θ)

lemma Chart.h₀W : X.h₀ ∈ X.W := X.ballW (mem_closedBall_self X.r_pos.le)
lemma Chart.UUp' : X.U ⊆ closure X.Up := subset_closure.trans (X.UUp.trans subset_closure)
lemma Chart.zeroQ : (0 : ℂ) ∈ X.Q := X.E.zero_Q X.h₀W
lemma Chart.zeroU : (0 : ℂ) ∈ X.U := X.E.QU X.zeroQ

lemma cont_comp {g : ℂ × ℂ → ℂ} (hg : Continuous g) {u : ℂ × ℂ → ℂ} {x : ℂ × ℂ} (hu : ContinuousAt u x) :
    ContinuousAt (fun q => g (q.1, u q)) x := hg.continuousAt.comp (continuousAt_fst.prodMk hu)

lemma cont_div' {B : ℂ → ℂ} (hB : Continuous B) {c₀ : ℂ} (hA : B c₀ ≠ 0) (z : ℂ) :
    ContinuousAt (fun q : ℂ × ℂ => q.2 / B q.1) (c₀, z) := by
  have h0 : ContinuousAt (fun q : ℂ × ℂ => B q.1) (c₀, z) := (hB.comp continuous_fst).continuousAt
  exact ContinuousAt.div continuousAt_snd h0 hA

lemma cont_iter_comp (i : ℕ) {u : ℂ × ℂ → ℂ} {x : ℂ × ℂ} (hu : ContinuousAt u x) :
    ContinuousAt (fun q : ℂ × ℂ => (f q.1)^[i] (u q)) x :=
  cont_comp (g := fun q : ℂ × ℂ => (f q.1)^[i] q.2) (continuous_iter i) hu
lemma cont_div {p : ℕ} (i : ℕ) {c₀ : ℂ} (hA : A p c₀ ≠ 0) (z : ℂ) :
    ContinuousAt (fun q : ℂ × ℂ => (f q.1)^[i] (q.2 / A p q.1)) (c₀, z) :=
  cont_iter_comp i (cont_div' (continuous_A p) hA z)

lemma cont_Ret {p : ℕ} {c₀ : ℂ} (hA : A p c₀ ≠ 0) (z : ℂ) : ContinuousAt (fun q : ℂ × ℂ => Ret p q.1 q.2) (c₀, z) := by
  have h := (((continuous_A p).comp continuous_fst).continuousAt (x := (c₀, z))).mul (cont_div p hA z)
  exact h.congr (Eventually.of_forall fun q => (Ret_apply p q.1 q.2).symm)

lemma OO_open (p : ℕ) (a : ℂ) : IsOpen (OO X L p a) := by
  rw [isOpen_iff_mem_nhds]
  rintro c₀ ⟨h1, h2, h3, h4, h5, h6, h7⟩
  have e1 : ∀ᶠ c in 𝓝 c₀, A p c ≠ 0 := (continuous_A p).continuousAt.eventually_ne h1
  have e2 : ∀ᶠ c in 𝓝 c₀, ‖c‖ < 4 := continuous_norm.continuousAt.eventually_lt_const h2
  have e3 : ∀ᶠ c in 𝓝 c₀, ‖hR p X.U c - X.h₀‖ < X.r :=
    ((hR_diff p X.U h1).continuousAt.sub continuousAt_const).norm.eventually_lt_const h3
  have hQc : IsCompact (closure X.Q) := (X.E.bdd.subset X.E.QU).isCompact_closure
  have e4 : ∀ᶠ c in 𝓝 c₀, ∀ z ∈ closure X.Up, ‖Ret p c z‖ < L / 2 :=
    X.compUp.eventually_forall_of_forall_eventually fun z hz => (cont_Ret h1 z).norm.eventually_lt_const (h4 z hz)
  have e5 : ∀ᶠ c in 𝓝 c₀, ∀ z ∈ closure X.Q, ‖z / A p c‖ < 8 :=
    hQc.eventually_forall_of_forall_eventually fun z hz => (cont_div 0 h1 z).norm.eventually_lt_const (h5 z hz)
  have e6 : ∀ᶠ c in 𝓝 c₀, ∀ i ∈ Finset.Ico 1 p, ∀ z ∈ X.T,
      ‖(f c)^[i] (z / A p c)‖ < 8 ∧ A p c * (f c)^[i] (z / A p c) ∉ closure X.Q := by
    rw [eventually_all_finset]
    intro i hi
    refine X.E.compT.eventually_forall_of_forall_eventually fun z hz =>
      ((cont_div i h1 z).norm.eventually_lt_const (h6 i hi z hz).1).and ?_
    exact ((((continuous_A p).comp continuous_fst).continuousAt (x := (c₀, z))).mul (cont_div i h1 z)).eventually_mem
      (isClosed_closure.isOpen_compl.mem_nhds (h6 i hi z hz).2)
  filter_upwards [e1, e2, e3, e4, e5, e6, linked_open X.E.openQ h7] with c k1 k2 k3 k4 k5 k6 k7
  exact ⟨k1, k2, k3, k4, k5, k6, k7⟩

/-- **[Jas26a, Lemma 8.3]** -/
lemma weak_of_closure {p : ℕ} (hp : 3 ≤ p) {a c : ℂ} (hc : c ∈ closure (OO X L p a)) : Weak X L p a c := by
  have hne : (𝓝[OO X L p a] c).NeBot := mem_closure_iff_nhdsWithin_neBot.1 hc
  have hmem : ∀ᶠ c' in 𝓝[OO X L p a] c, c' ∈ OO X L p a := self_mem_nhdsWithin
  have hle : 𝓝[OO X L p a] c ≤ 𝓝 c := nhdsWithin_le_nhds
  obtain ⟨ρ, hρ, hρQ⟩ := Metric.isOpen_iff.1 X.E.openQ 0 X.zeroQ
  have hAc := ((continuous_A p).tendsto c).mono_left hle
  have hA : A p c ≠ 0 := by
    have hz : ((ρ / 2 : ℝ) : ℂ) ∈ X.Q := hρQ (by
      rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg (by positivity)]; linarith)
    have h1 : ∀ᶠ c' in 𝓝[OO X L p a] c, ρ / 16 ≤ ‖A p c'‖ := by
      filter_upwards [hmem] with c' h
      have h2 := h.2.2.2.2.1 _ (subset_closure hz)
      have h3 := norm_pos_iff.2 h.1
      rw [norm_div, Complex.norm_real, Real.norm_of_nonneg (by positivity), div_lt_iff₀ h3] at h2
      linarith
    have := ge_of_tendsto hAc.norm h1
    exact norm_pos_iff.1 ((by positivity : 0 < ρ / 16).trans_le this)
  have hlim : ∀ i z, Tendsto (fun c' => (f c')^[i] (z / A p c')) (𝓝[OO X L p a] c) (𝓝 ((f c)^[i] (z / A p c))) :=
    fun i z => ((cont_div i hA z).tendsto.comp (tendsto_id.prodMk_nhds tendsto_const_nhds)).mono_left hle
  have hnear : ‖hR p X.U c - X.h₀‖ ≤ X.r := by
    have h1 : Tendsto (fun c' => ‖hR p X.U c' - X.h₀‖) (𝓝[OO X L p a] c) (𝓝 ‖hR p X.U c - X.h₀‖) :=
      ((hR_diff p X.U hA).continuousAt.tendsto.mono_left hle).sub_const _ |>.norm
    exact le_of_tendsto h1 (hmem.mono fun c' h => h.2.2.1.le)
  have hball : hR p X.U c ∈ closedBall X.h₀ X.r := mem_closedBall_iff_norm.2 hnear
  have hW := X.ballW hball
  set S := cs (fn (hR p X.U c)) X.U X.Q with hS
  have hSU : S ⊆ X.U := fun z hz => (cs_subset _ _ _ hz).1
  have hp1 : 1 ≤ p := by omega
  have hRet : EqOn (fn (hR p X.U c)) (Ret p c) (closure X.U) := fun z hz => fn_hR hp1 X.E.bdd hA hz
  have hqS : QL (Ret p c) S X.Q := (X.E.ql _ hW).congr fun z hz => hRet (subset_closure (hSU hz))
  have hfp : sc (A p c) (Ret p c) = (f c)^[p] := by
    funext z
    rw [sc, Ret_apply, mul_div_cancel_left₀ _ hA, inv_mul_cancel_left₀ hA]
  have hql : QL ((f c)^[p]) (pre (A p c) S) (pre (A p c) X.Q) := by
    have := hqS.sc hA; rwa [hfp] at this
  have hop : ∀ {B : Set ℂ}, IsOpen B → B ⊆ closedBall 0 8 → B ⊆ ball 0 8 := fun hB h => by
    rw [← interior_closedBall _ (by norm_num : (8 : ℝ) ≠ 0)]; exact hB.subset_interior_iff.2 h
  have hdiv : ∀ {z : ℂ}, A p c * z / A p c = z := fun {z} => mul_div_cancel_left₀ z hA
  have hQo : IsOpen (pre (A p c) X.Q) := X.E.openQ.preimage (continuous_const_mul _)
  have hsub : pre (A p c) X.Q ⊆ ball 0 8 := hop hQo fun z hz => by
    have h1 := hlim 0 (A p c * z)
    simp only [Function.iterate_zero, id_eq, hdiv] at h1
    rw [mem_closedBall_zero_iff]
    exact le_of_tendsto h1.norm (hmem.mono fun c' h => (h.2.2.2.2.1 _ (subset_closure hz)).le)
  have hT : ∀ {z}, z ∈ pre (A p c) S → A p c * z ∈ X.T := fun hz => interior_subset (X.E.trap _ hW (subset_closure hz))
  have him : ∀ i ∈ Finset.Ico 1 p, (f c)^[i] '' pre (A p c) S ⊆ ball 0 8 := fun i hi => by
    refine hop (isOpenMap_iter c i _ hql.isOpen) ?_
    rintro _ ⟨z, hz, rfl⟩
    have h1 := hlim i (A p c * z)
    rw [hdiv] at h1
    rw [mem_closedBall_zero_iff]
    exact le_of_tendsto h1.norm (hmem.mono fun c' h => (h.2.2.2.2.2.1 i hi _ (hT hz)).1.le)
  have hdV : ∀ i ∈ Finset.Ico 1 p, Disjoint ((f c)^[i] '' pre (A p c) S) (pre (A p c) X.Q) := fun i hi => by
    rw [disjoint_left]
    rintro _ ⟨z, hz, rfl⟩ hV
    have h1 := hAc.mul (hlim i (A p c * z))
    rw [hdiv] at h1
    obtain ⟨c', h2, h3⟩ := ((h1.eventually_mem (X.E.openQ.mem_nhds hV)).and hmem).exists
    exact (h3.2.2.2.2.2.1 i hi _ (hT hz)).2 (subset_closure h2)
  have hzp : (f c)^[p] 0 ∈ pre (A p c) S := by
    have h1 := (X.nz _ hball).2
    rw [hRet (subset_closure X.zeroU), Ret_apply, zero_div] at h1
    exact h1
  have hadm : Adm p c (pre (A p c) S) (pre (A p c) X.Q) := by
    refine ⟨hql, hsub, hzp, fun i hi j hj hij => ?_, hdV, him⟩
    have key : ∀ i ∈ Finset.Ico 1 p, ∀ j ∈ Finset.Ico 1 p, i < j →
        Disjoint ((f c)^[i] '' pre (A p c) S) ((f c)^[j] '' pre (A p c) S) := by
      intro i hi j hj hij
      rw [Finset.mem_Ico] at hi hj
      rw [disjoint_left]
      rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, he⟩
      have h1 : (f c)^[p - j + i] z = (f c)^[p] w := by
        rw [Function.iterate_add_apply, ← he, ← Function.iterate_add_apply, Nat.sub_add_cancel hj.2.le]
      exact disjoint_left.1 (hdV (p - j + i) (Finset.mem_Ico.2 ⟨by omega, by omega⟩)) (mem_image_of_mem _ hz)
        (h1 ▸ hql.mapsTo hw)
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i hi j hj h
    · exact (key j hj i hi h).symm
  refine ⟨hA, ?_, hnear, fun z hz => ?_, hadm, ?_⟩
  · -- `z₁ = c` and `z₂ = c² + c` lie in the disk of radius `8`
    have h1 : ‖c ^ 2 + c‖ < 8 := by
      have := him 2 (Finset.mem_Ico.2 ⟨by norm_num, by omega⟩) (mem_image_of_mem _ hql.zero_mem)
      rw [mem_ball_zero_iff] at this
      simpa [f] using this
    have h2 : ‖c‖ ≤ 4 := le_of_tendsto ((continuous_norm.tendsto c).mono_left hle) (hmem.mono fun c' h => h.2.1.le)
    rcases h2.lt_or_eq with h3 | h3
    · exact h3
    · have h4 := norm_sub_le (c ^ 2 + c) c
      rw [add_sub_cancel_right, norm_pow, h3] at h4
      linarith
  · have h1 : Tendsto (fun c' => Ret p c' z) (𝓝[OO X L p a] c) (𝓝 (Ret p c z)) :=
      ((cont_Ret hA z).tendsto.comp (tendsto_id.prodMk_nhds tendsto_const_nhds)).mono_left hle
    exact le_of_tendsto h1.norm (hmem.mono fun c' h => (h.2.2.2.1 z hz).le)
  · obtain ⟨⟨ψ, φ, -, hφ, -⟩, -⟩ := X.E.ql _ X.h₀W
    refine linked_closure hφ hadm.mem_Xp hA X.zeroQ (hql.subset hzp) (fun i hi => hadm.mark hi) ?_
    refine Frequently.filter_mono (Eventually.frequently ?_) hle
    filter_upwards [hmem] with c' h
    refine ⟨h.2.2.2.2.2.2, fun i hi h' => ?_⟩
    have hT0 : (0 : ℂ) ∈ X.T := interior_subset (X.E.trap _ X.h₀W (subset_closure (X.E.ql _ X.h₀W).zero_mem))
    have := (h.2.2.2.2.2.1 i hi 0 hT0).2
    rw [zero_div] at this
    exact this (subset_closure h')

/-- "Limits in a chart", [Jas26a, Section 8.4], for one parameter. -/
lemma mem_OO {p : ℕ} (hp : 1 ≤ p) {a c : ℂ} {E V : Set ℂ} (h : Adm p c E V) (hl : Linked p c V a) (hc : ‖c‖ < 4)
    (hA : A p c ≠ 0) (hUp : closure X.Up ⊆ pre (A p c)⁻¹ E) (hn : ‖hR p X.U c - X.h₀‖ < X.r)
    (hL : ∀ z ∈ closure X.Up, ‖Ret p c z‖ < L / 2) : c ∈ OO X L p a := by
  have hE : ∀ z ∈ closure X.Up, z / A p c ∈ E := fun z hz => by
    have := hUp hz; rw [div_eq_inv_mul]; exact this
  have hQ : ∀ z ∈ closure X.Q, z / A p c ∈ E := fun z hz => hE z (X.UUp' (X.E.subQ hz))
  have hEV := h.ql.subset
  have hz : (f c)^[p] 0 ∈ pre (A p c) X.Q := by
    have h1 := (X.nz _ (mem_closedBall_iff_norm.2 hn.le)).2
    have h2 := X.E.cs_sub (X.ballW (mem_closedBall_iff_norm.2 hn.le)) h1
    rw [fn_hR hp X.E.bdd hA (subset_closure X.zeroU), Ret_apply, zero_div] at h2
    exact h2
  have hQE : ∀ z ∈ pre (A p c) X.Q, z ∈ E := fun z hz => by
    have := hQ _ (subset_closure hz); rwa [mul_div_cancel_left₀ _ hA] at this
  refine ⟨hA, hc, hn, hL, fun z hz => mem_ball_zero_iff.1 (h.sub (hEV (hQ z hz))), fun i hi z hz => ⟨?_, fun h' => ?_⟩, ?_⟩
  · exact mem_ball_zero_iff.1 (h.im i hi (mem_image_of_mem _ (hQ z (subset_closure (X.E.subT hz)))))
  · have h1 := hQ _ h'
    rw [mul_div_cancel_left₀ _ hA] at h1
    exact disjoint_left.1 (h.disjV i hi) (mem_image_of_mem _ (hQ z (subset_closure (X.E.subT hz)))) (hEV h1)
  · -- the class of `Q / A` is the class of `V`
    obtain ⟨γ, g1, g2, g3, g4⟩ := hl
    obtain ⟨⟨ψ, φ, -, hφ, -⟩, -⟩ := X.E.ql _ X.h₀W
    have hφ' := Unif.sc hA hφ
    have hpc : IsPathConnected (pre (A p c) X.Q) := by
      rw [← hφ'.image]
      exact ((convex_ball (0 : ℂ) 1).isPathConnected ⟨0, mem_ball_self one_pos⟩).image' hφ'.diff.continuousOn
    obtain ⟨γ', hγ'⟩ := hpc.joinedIn 0 (by simpa [pre] using X.zeroQ) _ hz
    obtain ⟨⟨-, φ₁, -, hφ₁, -⟩, -⟩ := h.ql
    exact ⟨γ'.toContinuousMap, hγ', γ'.source, γ'.target,
      (link_disk hφ₁ h.mem_Xp (fun i hi => h.mark hi) (γ := γ'.toContinuousMap) (γ' := γ)
        (fun t => hEV (hQE _ (hγ' t))) g1 γ'.source γ'.target g2 g3).trans g4⟩

end

end

end HC
end MLC
