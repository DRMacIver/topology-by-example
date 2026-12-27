/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Coefficients

@[expose] public section

/-! # HybridCharts, Hybrid Maps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics MeasureTheory Polynomial

/-! ## Quadratic-like maps -/

section ql
variable {g g' : ℂ → ℂ} {U' U V : Set ℂ}

lemma QL.zero_mem (h : QL g U' U) : (0 : ℂ) ∈ U' := by
  obtain ⟨⟨ψ, φ, h1, -, -⟩, -⟩ := h; exact mem_unif h1

lemma QL.isOpen (h : QL g U' U) : IsOpen U' := by
  obtain ⟨⟨ψ, φ, h1, -, -⟩, -⟩ := h; exact isOpen_unif h1

lemma QL.isPreconnected (h : QL g U' U) : IsPreconnected U' := by
  obtain ⟨⟨ψ, φ, h1, -, -⟩, -⟩ := h; exact isPreconnected_unif h1

lemma QL.subset (h : QL g U' U) : U' ⊆ U := subset_closure.trans h.2.2

lemma QL.mapsTo (h : QL g U' U) : MapsTo g U' U := by
  obtain ⟨⟨ψ, φ, h1, h2, h3⟩, -⟩ := h
  intro z hz
  rw [← h1.image] at hz
  obtain ⟨t, ht, rfl⟩ := hz
  rw [h3 t ht, ← h2.image]
  exact mem_image_of_mem _ (sq_mem_ball ht)

lemma QL.diff (h : QL g U' U) : DifferentiableOn ℂ g U' := by
  obtain ⟨⟨ψ, φ, h1, h2, h3⟩, -⟩ := h
  obtain ⟨χ, hχ, hm, hl, hr⟩ := h1.exists_inv
  refine (h2.diff.comp (hχ.pow 2) fun z hz => sq_mem_ball (hm hz)).congr fun z hz => ?_
  rw [Function.comp_apply, Pi.pow_apply, ← h3 _ (hm hz), hr z hz]

lemma QL.congr (h : QL g U' U) (he : EqOn g g' U') : QL g' U' U := by
  have h0 := h.zero_mem
  obtain ⟨⟨ψ, φ, h1, h2, h3⟩, h4⟩ := h
  refine ⟨⟨ψ, φ, h1, by rwa [← he h0], fun t ht => ?_⟩, h4⟩
  rw [← h3 t ht, he]
  rw [← h1.image]; exact mem_image_of_mem _ ht

/-- conjugation by `z ↦ l z` -/
noncomputable def sc (l : ℂ) (g : ℂ → ℂ) (z : ℂ) : ℂ := l⁻¹ * g (l * z)

def pre (l : ℂ) (U : Set ℂ) : Set ℂ := {z | l * z ∈ U}

lemma pre_eq {l : ℂ} (hl : l ≠ 0) (U : Set ℂ) : pre l U = Homeomorph.mulLeft₀ l hl ⁻¹' U := rfl

lemma Unif.sc {ψ : ℂ → ℂ} {a l : ℂ} (hl : l ≠ 0) (h : Unif ψ U a) :
    Unif (fun t => l⁻¹ * ψ t) (pre l U) (l⁻¹ * a) := by
  refine ⟨h.diff.const_mul _, fun s hs t ht he => h.inj hs ht (mul_left_cancel₀ (inv_ne_zero hl) he), ?_, by
    simp only [h.zero]⟩
  ext z
  constructor
  · rintro ⟨t, ht, rfl⟩
    change l * (l⁻¹ * ψ t) ∈ U
    rw [mul_inv_cancel_left₀ hl, ← h.image]; exact mem_image_of_mem _ ht
  · intro hz
    change l * z ∈ U at hz
    rw [← h.image] at hz
    obtain ⟨t, ht, he⟩ := hz
    exact ⟨t, ht, by simp only [he, inv_mul_cancel_left₀ hl]⟩

lemma QL.sc {l : ℂ} (hl : l ≠ 0) (h : QL g U' U) : QL (sc l g) (pre l U') (pre l U) := by
  obtain ⟨⟨ψ, φ, h1, h2, h3⟩, h4, h5⟩ := h
  have hcl : closure (pre l U') = pre l (closure U') := by
    rw [pre_eq hl, pre_eq hl, Homeomorph.preimage_closure]
  refine ⟨⟨fun t => l⁻¹ * ψ t, fun t => l⁻¹ * φ t, by simpa using Unif.sc hl h1, by
    simpa [HC.sc] using Unif.sc hl h2, fun t ht => ?_⟩, ?_, ?_⟩
  · simp only [HC.sc, mul_inv_cancel_left₀ hl, h3 t ht]
  · rw [hcl, pre_eq hl]; exact (Homeomorph.isCompact_preimage _).2 h4
  · rw [hcl]; exact fun z hz => h5 hz

lemma sc_iterate {l : ℂ} (hl : l ≠ 0) (g : ℂ → ℂ) (n : ℕ) (z : ℂ) : (sc l g)^[n] z = l⁻¹ * g^[n] (l * z) := by
  induction n with
  | zero => simp [inv_mul_cancel_left₀ hl]
  | succ n ih => rw [Function.iterate_succ_apply', ih, sc, mul_inv_cancel_left₀ hl, Function.iterate_succ_apply']

lemma Kf_sc {l : ℂ} (hl : l ≠ 0) (g : ℂ → ℂ) (U' : Set ℂ) : Kf (sc l g) (pre l U') = pre l (Kf g U') := by
  ext z
  simp only [Kf, pre, mem_ofPred_eq, sc_iterate hl, mul_inv_cancel_left₀ hl]

lemma Kf_subset : Kf g U' ⊆ U' := fun _ hz => hz 0

lemma Kf_maps {z : ℂ} (hz : z ∈ Kf g U') : g z ∈ Kf g U' := fun n => by
  have := hz (n + 1); rwa [Function.iterate_succ_apply] at this

lemma Kf_iterate_congr (he : EqOn g g' U') {z : ℂ} (hz : z ∈ Kf g U') (n : ℕ) : g'^[n] z = g^[n] z := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply', he (hz n)]

lemma Kf_congr (he : EqOn g g' U') : Kf g U' = Kf g' U' := by
  ext z
  constructor
  · intro hz n; rw [Kf_iterate_congr he hz]; exact hz n
  · intro hz n; rw [Kf_iterate_congr he.symm hz]; exact hz n

/-- The filled Julia set is compact. -/
lemma QL.isCompact_Kf (h : QL g U' U) : IsCompact (Kf g U') := by
  have hd := h.diff
  obtain ⟨⟨ψ, φ, h1, h2, h3⟩, h4, h5⟩ := h
  -- the closure of the source lies in `φ (D_θ)`
  obtain ⟨χ, hχ, hm, hl, hr⟩ := h2.exists_inv
  obtain ⟨θ, hθ1, hθ⟩ : ∃ θ < 1, ∀ z ∈ closure U', ‖χ z‖ ≤ θ := by
    rcases (closure U').eq_empty_or_nonempty with he | hne
    · exact ⟨0, one_pos, by simp [he]⟩
    · obtain ⟨z, hz, hmax⟩ := h4.exists_isMaxOn hne ((hχ.continuousOn.mono h5).norm)
      exact ⟨‖χ z‖, mem_ball_zero_iff.1 (hm (h5 hz)), fun w hw => isMaxOn_iff.1 hmax w hw⟩
  have hθ0 : 0 ≤ θ := (norm_nonneg _).trans (hθ 0 (subset_closure (mem_unif h1)))
  set C := ψ '' closedBall 0 (Real.sqrt θ) with hC
  have hsq : Real.sqrt θ < 1 := by rw [Real.sqrt_lt' one_pos]; simpa using hθ1
  have hCc : IsCompact C := (isCompact_closedBall _ _).image_of_continuousOn
    (h1.diff.continuousOn.mono (closedBall_subset_ball hsq))
  have hCU : C ⊆ U' := by
    rw [hC, ← h1.image]; exact image_mono (closedBall_subset_ball hsq)
  have hKC : Kf g U' ⊆ C := by
    intro z hz
    have h6 := hz 0
    rw [Function.iterate_zero_apply, ← h1.image] at h6
    obtain ⟨t, ht, rfl⟩ := h6
    have h7 : g (ψ t) ∈ U' := hz 1
    have h8 := hθ _ (subset_closure h7)
    rw [h3 t ht, hl _ (sq_mem_ball ht), norm_pow] at h8
    exact mem_image_of_mem _ (mem_closedBall_zero_iff.2 (Real.le_sqrt_of_sq_le h8))
  refine hCc.of_isClosed_subset (IsSeqClosed.isClosed fun u z hu hz => ?_) hKC
  have key : ∀ n, g^[n] z ∈ U' ∧ Tendsto (fun k => g^[n] (u k)) atTop (𝓝 (g^[n] z)) := by
    intro n
    induction n with
    | zero => exact ⟨hCU (hCc.isClosed.mem_of_tendsto hz (Eventually.of_forall fun k => hKC (hu k))), hz⟩
    | succ n ih =>
      have h6 : Tendsto (fun k => g^[n + 1] (u k)) atTop (𝓝 (g^[n + 1] z)) := by
        simp only [Function.iterate_succ_apply']
        exact ((hd.differentiableAt ((isOpen_unif h1).mem_nhds ih.1)).continuousAt.tendsto).comp ih.2
      refine ⟨hCU (hCc.isClosed.mem_of_tendsto h6 (Eventually.of_forall fun k => hKC ?_)), h6⟩
      intro m
      rw [← Function.iterate_add_apply]; exact hu k _
  exact fun n => (key n).1

end ql

/-! ## Hybrid equivalence -/

/-- `g`, near the compact set `K`, is hybrid equivalent to `f_y` near its filled Julia set: `h` is a homeomorphism of a
neighborhood `N` of `K` onto its image, quasiconformal (metric definition, the third condition), orientation preserving
(positive Jacobian almost everywhere), it conjugates `g` to `f_y` and maps `K` onto the filled Julia set of `f_y`, and
`∂̄h = 0` almost everywhere on `K` (the last condition). -/
def Hyb (g : ℂ → ℂ) (K : Set ℂ) (y : ℂ) : Prop :=
  ∃ (N : Set ℂ) (h : ℂ → ℂ) (H : ℝ), IsOpen N ∧ K ⊆ N ∧ ContinuousOn h N ∧ InjOn h N ∧
    (∀ z ∈ N, ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ a b, dist a z = r → dist b z = r → dist (h a) (h z) ≤ H * dist (h b) (h z)) ∧
    (∀ᵐ z ∂(volume.restrict N), 0 < (fderiv ℝ h z).det) ∧
    (∀ z ∈ N, g z ∈ N → h (g z) = f y (h z)) ∧
    h '' K = {z | Bornology.IsBounded (range fun n : ℕ => (f y)^[n] z)} ∧
    ∀ᵐ z ∂(volume.restrict K), DifferentiableAt ℂ h z

/-- "`g : U' → U` has class `y`" ([Jas26a, Section 8.1]), for a quadratic-like map with source `U'`: the filled Julia set
is connected (and contains the critical point `0`), and `g` is hybrid equivalent to `f_y`. -/
def Cls (y : ℂ) (g : ℂ → ℂ) (U' : Set ℂ) : Prop :=
  0 ∈ Kf g U' ∧ IsConnected (Kf g U') ∧ Hyb g (Kf g U') y

lemma Hyb.congr {g g' : ℂ → ℂ} {K V : Set ℂ} {y : ℂ} (h : Hyb g K y) (hV : IsOpen V) (hKV : K ⊆ V)
    (he : EqOn g g' V) : Hyb g' K y := by
  obtain ⟨N, h, H, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  refine ⟨N ∩ V, h, H, h1.inter hV, subset_inter h2 hKV, h3.mono inter_subset_left, h4.mono inter_subset_left,
    fun z hz => h5 z hz.1, ae_mono (Measure.restrict_mono inter_subset_left le_rfl) h6, fun z hz hz' => ?_, h8, h9⟩
  rw [← he hz.2] at hz' ⊢
  exact h7 z hz.1 hz'.1

lemma qmp_mul {l : ℂ} (hl : l ≠ 0) : QuasiMeasurePreserving (fun z : ℂ => l * z) volume volume := by
  have := Measure.ContinuousLinearMap.quasiMeasurePreserving (volume : Measure ℂ)
    (((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)).restrictScalars ℝ) ?_
  · exact this
  · have h := ((ContinuousLinearEquiv.smulLeft (Units.mk0 l hl) : ℂ ≃L[ℂ] ℂ).restrictScalars ℝ).toLinearEquiv.isUnit_det'
    exact h.ne_zero

lemma det_mul_pos {l : ℂ} (hl : l ≠ 0) (L : ℂ →L[ℝ] ℂ) (hL : 0 < L.det) :
    0 < (L.comp ((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ).restrictScalars ℝ)).det := by
  have h1 : ((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ).restrictScalars ℝ).det = ‖l‖ ^ 2 := by
    rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix Complex.basisOneI, Matrix.det_fin_two]
    simp [LinearMap.toMatrix_apply, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  have h2 : (L.comp ((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ).restrictScalars ℝ)).det
      = L.det * ((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ).restrictScalars ℝ).det :=
    LinearMap.det_comp _ _
  rw [h2, h1]
  have := norm_pos_iff.2 hl
  positivity

lemma Hyb.sc {g : ℂ → ℂ} {K : Set ℂ} {y l : ℂ} (hl : l ≠ 0) (h : Hyb g K y) : Hyb (sc l g) (pre l K) y := by
  obtain ⟨N, h, H, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  have hm : Continuous fun z : ℂ => l * z := continuous_const_mul l
  refine ⟨pre l N, fun z => h (l * z), H, h1.preimage hm, fun z hz => h2 hz,
    h3.comp hm.continuousOn fun z hz => hz,
    fun a ha b hb he => mul_left_cancel₀ hl (h4 ha hb he), fun z hz => ?_, ?_, fun z hz hz' => ?_, ?_, ?_⟩
  · have hp : 0 < ‖l‖ := norm_pos_iff.2 hl
    have h10 : Tendsto (fun r : ℝ => ‖l‖ * r) (𝓝[>] 0) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun r hr => mul_pos hp hr⟩
      have : Tendsto (fun r : ℝ => ‖l‖ * r) (𝓝 0) (𝓝 (‖l‖ * 0)) := (continuous_const_mul _).tendsto 0
      rw [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    filter_upwards [h10.eventually (h5 _ hz)] with r hr a b ha hb
    exact hr _ _ (by rw [dist_eq_norm, ← mul_sub, norm_mul, ← dist_eq_norm, ha])
      (by rw [dist_eq_norm, ← mul_sub, norm_mul, ← dist_eq_norm, hb])
  · have := ((qmp_mul hl).restrict (s := pre l N) (t := N) fun z hz => hz).ae h6
    filter_upwards [this] with z hz
    have hd : DifferentiableAt ℝ h (l * z) := by
      by_contra hcon
      rw [fderiv_zero_of_not_differentiableAt hcon] at hz
      simp [ContinuousLinearMap.det] at hz
    have h11 : HasFDerivAt (fun z : ℂ => l * z) ((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ).restrictScalars ℝ) z :=
      ((l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ).hasFDerivAt (x := z)).restrictScalars ℝ
    have h13 : HasFDerivAt (fun z => h (l * z)) _ z := hd.hasFDerivAt.comp z h11
    rw [h13.fderiv]
    exact det_mul_pos hl _ hz
  · have h12 : l * HC.sc l g z = g (l * z) := by rw [HC.sc, mul_inv_cancel_left₀ hl]
    change l * HC.sc l g z ∈ N at hz'
    simp only [h12] at hz' ⊢
    exact h7 _ hz hz'
  · rw [← h8]
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩; exact ⟨l * w, hw, rfl⟩
    · rintro ⟨w, hw, rfl⟩
      exact ⟨l⁻¹ * w, by change l * (l⁻¹ * w) ∈ K; rwa [mul_inv_cancel_left₀ hl], by
        simp only [mul_inv_cancel_left₀ hl]⟩
  · have := ((qmp_mul hl).restrict (s := pre l K) (t := K) fun z hz => hz).ae h9
    filter_upwards [this] with z hz
    exact hz.comp z ((differentiableAt_id.const_mul l))

lemma Cls.sc {g : ℂ → ℂ} {U' : Set ℂ} {y l : ℂ} (hl : l ≠ 0) (h : Cls y g U') : Cls y (sc l g) (pre l U') := by
  obtain ⟨h1, h2, h3⟩ := h
  rw [Cls, Kf_sc hl]
  refine ⟨by simpa [pre] using h1, ?_, h3.sc hl⟩
  rw [pre_eq hl]
  exact ((Homeomorph.mulLeft₀ l hl).isConnected_preimage).2 h2

/-- Change of the restriction and of the map, for the same filled Julia set. -/
lemma Cls.transfer {g g' : ℂ → ℂ} {U' V' N : Set ℂ} {y : ℂ} (h : Cls y g U') (hK : Kf g' V' = Kf g U')
    (hN : IsOpen N) (hKN : Kf g U' ⊆ N) (he : EqOn g g' N) : Cls y g' V' := by
  rw [Cls, hK]
  exact ⟨h.1, h.2.1, h.2.2.congr hN hKN he⟩

/-- A map of class `y ≠ 0` has `g(0) ≠ 0`. -/
lemma Cls.ne_zero {g : ℂ → ℂ} {U' U : Set ℂ} {y : ℂ} (hq : QL g U' U) (h : Cls y g U') (hy : y ≠ 0) : g 0 ≠ 0 := by
  intro h0
  obtain ⟨hK, -, N, h, H, h1, h2, h3, h4, -, -, h7, -, -⟩ := h
  have hN0 : (0 : ℂ) ∈ N := h2 hK
  have hgc : ContinuousAt g 0 := (hq.diff.differentiableAt (hq.isOpen.mem_nhds hq.zero_mem)).continuousAt
  obtain ⟨⟨ψ, φ, hψ, hφ, hψφ⟩, -⟩ := hq
  have hfix : h 0 = f y (h 0) := by have := h7 0 hN0 (by rwa [h0]); rwa [h0] at this
  by_cases hw : h 0 = 0
  · rw [hw] at hfix; simp [f] at hfix; exact hy hfix.symm
  · have hψc : ContinuousAt ψ 0 := (hψ.diff.differentiableAt (ball_mem_nhds 0 one_pos)).continuousAt
    have hhc : ContinuousAt h (ψ 0) := by rw [hψ.zero]; exact h3.continuousAt (h1.mem_nhds hN0)
    have hgc' : ContinuousAt g (ψ 0) := by rwa [hψ.zero]
    have e1 : ∀ᶠ t in 𝓝 (0 : ℂ), t ∈ ball (0 : ℂ) 1 ∧ ψ t ∈ N ∧ g (ψ t) ∈ N ∧ dist (h (ψ t)) (h 0) < ‖h 0‖ / 2 := by
      have p1 := ball_mem_nhds (0 : ℂ) one_pos
      have p2 := hψc.eventually_mem (h1.mem_nhds (by rwa [hψ.zero]))
      have p3 := (hgc'.comp hψc).eventually_mem (h1.mem_nhds (by rwa [Function.comp_apply, hψ.zero, h0]))
      have p4 := (hhc.comp hψc).eventually_mem (ball_mem_nhds _ (half_pos (norm_pos_iff.2 hw)))
      filter_upwards [p1, p2, p3, p4] with t a b c d
      rw [Function.comp_apply, Function.comp_apply, hψ.zero] at d
      exact ⟨a, b, c, d⟩
    have e2 : ∀ᶠ t in 𝓝 (0 : ℂ), -t ∈ ball (0 : ℂ) 1 ∧ ψ (-t) ∈ N ∧ g (ψ (-t)) ∈ N ∧
        dist (h (ψ (-t))) (h 0) < ‖h 0‖ / 2 := by
      have : Tendsto (fun t : ℂ => -t) (𝓝 0) (𝓝 0) := by simpa using (continuous_neg (G := ℂ)).tendsto 0
      exact this.eventually e1
    obtain ⟨t, ⟨⟨a1, b1, c1, d1⟩, a2, b2, c2, d2⟩, ht⟩ :=
      (((e1.and e2).filter_mono nhdsWithin_le_nhds).and (eventually_mem_nhdsWithin (a := (0 : ℂ)) (s := {0}ᶜ))).exists
    have he : g (ψ t) = g (ψ (-t)) := by rw [hψφ t a1, hψφ _ a2, neg_sq]
    have h8 := h7 _ b1 c1
    rw [he, h7 _ b2 c2] at h8
    simp only [f, add_left_inj] at h8
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h8 with h9 | h9
    · have := hψ.inj a2 a1 (h4 b2 b1 h9)
      exact ht (by simpa using (self_eq_neg.1 this.symm))
    · rw [h9, dist_eq_norm] at d2
      rw [dist_eq_norm] at d1
      have : ‖(h (ψ t) - h 0) + (-h (ψ t) - h 0)‖ < ‖h 0‖ := (norm_add_le _ _).trans_lt (by linarith)
      have h10 : (h (ψ t) - h 0) + (-h (ψ t) - h 0) = -(2 * h 0) := by ring
      rw [h10, norm_neg, norm_mul] at this
      norm_num at this
      linarith [norm_nonneg (h 0)]

end

end HC
end MLC
