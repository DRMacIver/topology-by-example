/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Theorems.TinyBundle043
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import TopologyByExample.OpenProblems.Resolved.PuncturedLayers
import Mathlib.Tactic

/-!
# Indecomposable remainders of punctured continua

Let `p` be a point of a metric continuum `X`. If the Stone–Čech remainder of `X \ {p}` is an
indecomposable continuum, then `X` is connected im kleinen at `p`.

If `X` is not connected im kleinen at `p`, there are layers near `p`: relatively clopen parts of a
ball converging to `p`. The closure of the even layers has a component in the remainder which
contains the remainder of a sequence of open sets, so it has nonempty interior, and it misses the
remainder of the odd layers. So the remainder has a proper subcontinuum with nonempty interior.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Metric

namespace TopologyByExample.OpenProblems.Resolved.PuncturedRemainder

/-- Disjoint closed subsets of a normal space have disjoint closures in the Stone–Čech
compactification (restated from `Theorems/StoneCechDimension.lean`, where it is private). -/
private theorem disjoint_closure_stoneCech {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    {A B : Set Y} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hfA, hfB, hf⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  have hg : Continuous fun x ↦ (⟨f x, hf x⟩ : unitInterval) := f.continuous.subtype_mk hf
  have key {S : Set Y} {c : unitInterval} (h : ∀ x ∈ S, f x = c) :
      closure (stoneCechUnit '' S) ⊆ stoneCechExtend hg ⁻¹' {c} := by
    refine (isClosed_singleton.preimage (continuous_stoneCechExtend hg)).closure_subset_iff.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    exact (congrFun (stoneCechExtend_extends hg) x).trans (Subtype.ext (h x hx))
  exact ((disjoint_singleton.2 zero_ne_one).preimage _).mono (key (c := 0) fun _ hx ↦ hfA hx)
    (key (c := 1) fun _ hx ↦ hfB hx)

variable {X : Type*} [MetricSpace X] [CompactSpace X] {p : X}

/-- The punctured space. -/
private abbrev Pun (p : X) : Type _ := ↥(({p} : Set X)ᶜ)

private abbrev u : Pun p → StoneCech (Pun p) := stoneCechUnit

private theorem isEmbedding_u : IsEmbedding (u (p := p)) := isEmbedding_stoneCechUnit

/-- Limits of sequences converging to the puncture lie in the remainder. -/
private theorem notMem_range {t : ℕ → Pun p} (ht : Tendsto (fun n ↦ (t n).val) atTop (𝓝 p))
    {U : Ultrafilter ℕ} (hU : (U : Filter ℕ) ≤ atTop) {z : StoneCech (Pun p)}
    (hz : Tendsto (fun n ↦ u (t n)) U (𝓝 z)) : z ∉ range (u (p := p)) := by
  rintro ⟨y, rfl⟩
  have h1 : Tendsto t U (𝓝 y) := isEmbedding_u.tendsto_nhds_iff.2 hz
  have h2 := (continuous_subtypeVal.tendsto y).comp h1
  exact y.property (tendsto_nhds_unique h2 (ht.mono_left hU))

/-- Near a point of the remainder there are points close to the puncture. -/
private theorem exists_near {s : StoneCech (Pun p)} (hs : s ∉ range (u (p := p)))
    {W : Set (Pun p)} (hsW : s ∈ closure (u '' W)) {G : Set (StoneCech (Pun p))} (hG : IsOpen G)
    (hsG : s ∈ G) {ρ : ℝ} (hρ : 0 < ρ) : ∃ y ∈ W, u y ∈ G ∧ dist y.val p < ρ := by
  let K : Set (Pun p) := {y | ρ ≤ dist y.val p}
  have hK : IsCompact K := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    have : Subtype.val '' K = {z : X | ρ ≤ dist z p} := by
      ext z
      constructor
      · rintro ⟨y, hy, rfl⟩; exact hy
      · intro hz
        have hz' : ρ ≤ dist z p := hz
        exact ⟨⟨z, fun h ↦ by rw [h, dist_self] at hz'; linarith⟩, hz, rfl⟩
    rw [this]
    exact (isClosed_le continuous_const (continuous_id.dist continuous_const)).isCompact
  have hKc : IsClosed (u '' K) := (hK.image isEmbedding_u.continuous).isClosed
  obtain ⟨_, ⟨hyG, hyK⟩, y, hy, rfl⟩ := mem_closure_iff.1 hsW _ (hG.inter hKc.isOpen_compl)
    ⟨hsG, fun ⟨y, _, h⟩ ↦ hs ⟨y, h⟩⟩
  exact ⟨y, hy, hyG, not_le.1 fun h ↦ hyK ⟨y, h, rfl⟩⟩

/-- A sequence converging to the puncture outside a closed set has a limit in the remainder outside
the closure of this set. -/
private theorem exists_limit_notMem {t : ℕ → Pun p}
    (ht : Tendsto (fun n ↦ (t n).val) atTop (𝓝 p)) {F : Set (Pun p)} (hF : IsClosed F)
    (htF : ∀ n, t n ∉ F) : ∃ z ∉ range (u (p := p)), z ∉ closure (u '' F) ∧
      z ∈ closure (u '' range t) := by
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map fun n ↦ u (t n)) (by simp)
  have hz : Tendsto (fun n ↦ u (t n)) U (𝓝 z) := hz
  have hD : IsClosed (range t) := by
    have h1 : IsClosed (insert p (range fun n ↦ (t n).val)) := ht.isCompact_insert_range.isClosed
    convert! h1.preimage (continuous_subtypeVal (p := (· ∈ ({p} : Set X)ᶜ))) using 1
    ext y
    constructor
    · rintro ⟨n, rfl⟩; exact Or.inr ⟨n, rfl⟩
    · rintro (h | ⟨n, h⟩)
      · exact absurd h y.property
      · exact ⟨n, Subtype.ext h⟩
  have hzD : z ∈ closure (u '' range t) :=
    mem_closure_of_tendsto hz (Eventually.of_forall fun n ↦ ⟨_, ⟨n, rfl⟩, rfl⟩)
  refine ⟨z, notMem_range ht hU hz, ?_, hzD⟩
  have hd := disjoint_closure_stoneCech hD hF
    (disjoint_left.2 (by rintro _ ⟨n, rfl⟩ h; exact htF n h))
  exact hd.notMem_of_mem_left hzD

omit [CompactSpace X] in
/-- A connected subset of a ball which meets a relatively clopen part lies in this part. -/
private theorem subset_of_clopen {B E C : Set X} (hE : IsClosed E) (hE' : IsClosed (B \ E))
    (hC : IsPreconnected C) (hCB : C ⊆ B) (hCE : (C ∩ E).Nonempty) : C ⊆ E := by
  intro z hz
  by_contra hzE
  obtain ⟨w, -, hw, hw'⟩ := isPreconnected_closed_iff.1 hC E (B \ E) hE hE'
    (fun w hw ↦ or_iff_not_imp_left.2 fun h ↦ ⟨hCB hw, h⟩) hCE ⟨z, hz, hCB hz, hzE⟩
  exact hw'.2 hw

private theorem exists_subcontinuum [ConnectedSpace X] {r : ℝ} (hr : 0 < r)
    (hne : closedBall p r ≠ univ) (hp : connectedComponentIn (closedBall p r) p ∉ 𝓝 p)
    (hR : IsCompact (range (u (p := p)))ᶜ) :
    ∃ Z ⊆ (range (u (p := p)))ᶜ, IsClosed Z ∧ IsPreconnected Z ∧
      (∃ z ∈ (range (u (p := p)))ᶜ, z ∉ Z) ∧
      ∃ O : Set (StoneCech (Pun p)), IsOpen O ∧ (O ∩ (range (u (p := p)))ᶜ).Nonempty ∧
        O ∩ (range (u (p := p)))ᶜ ⊆ Z := by
  obtain ⟨E, V, x, hE, hEd, hV, hx, hVx⟩ := PuncturedLayers.exists_layers hr hne hp
  let B := closedBall p r
  -- the even layers
  let T : Set (Pun p) := {y | y.val ∈ B ∧ ∀ j, y.val ∉ E (2 * j + 1)}
  have hT : IsClosed T := by
    have : T = Subtype.val ⁻¹' (B ∩ ⋂ j, (B \ E (2 * j + 1))) := by
      ext y
      constructor
      · exact fun h ↦ ⟨h.1, mem_iInter.2 fun j ↦ ⟨h.1, h.2 j⟩⟩
      · exact fun h ↦ ⟨h.1, fun j ↦ (mem_iInter.1 h.2 j).2⟩
    rw [this]
    exact (isClosed_closedBall.inter (isClosed_iInter fun j ↦ (hE _).2.2.1)).preimage
      continuous_subtypeVal
  have hET {j : ℕ} {y : Pun p} (hy : y.val ∈ E (2 * j)) : y ∈ T :=
    ⟨(hE _).2.1 hy, fun i hi ↦ (hEd (show 2 * j ≠ 2 * i + 1 by omega)).notMem_of_mem_left hy hi⟩
  let W : Set (Pun p) := {y | ∃ j, y.val ∈ V (2 * j)}
  have hWo : IsOpen W := by
    have : W = ⋃ j, Subtype.val ⁻¹' V (2 * j) := by ext y; simp [W]
    rw [this]; exact isOpen_iUnion fun j ↦ (hV _).1.preimage continuous_subtypeVal
  have hWT : W ⊆ T := fun y ⟨j, hj⟩ ↦ hET ((hV _).2.2.1 hj)
  have hpick (n : ℕ) : ∃ y : Pun p, y.val ∈ V n := by
    obtain ⟨y, hy⟩ := (hV n).2.1
    exact ⟨⟨y, fun h ↦ (hE n).2.2.2 (h ▸ (hV n).2.2.1 hy)⟩, hy⟩
  choose y hy using hpick
  have hylim : Tendsto (fun n ↦ (y n).val) atTop (𝓝 p) := by
    rw [tendsto_iff_dist_tendsto_zero]
    have h0 : Tendsto (fun n : ℕ ↦ r * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
      simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul r
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ?_) h0
    rw [mul_one_div]
    exact ((hV n).2.2.2 (hy n)).le
  have h2 : Tendsto (fun j : ℕ ↦ 2 * j) atTop atTop :=
    tendsto_atTop_mono (fun j ↦ by simp only [id]; omega) tendsto_id
  have h3 : Tendsto (fun j : ℕ ↦ 2 * j + 1) atTop atTop :=
    tendsto_atTop_mono (fun j ↦ by simp only [id]; omega) tendsto_id
  let Rem : Set (StoneCech (Pun p)) := (range (u (p := p)))ᶜ
  let Ts : Set (StoneCech (Pun p)) := closure (u '' T) ∩ Rem
  have hTs : IsCompact Ts := hR.inter_left isClosed_closure
  -- points of the remainder near which there are points of late layers
  have hlate {s : StoneCech (Pun p)} (hs : s ∈ Rem) (hsW : s ∈ closure (u '' W))
      {G : Set (StoneCech (Pun p))} (hG : IsOpen G) (hsG : s ∈ G) (m : ℕ) :
      ∃ j ≥ m, ∃ y : Pun p, y.val ∈ V (2 * j) ∧ u y ∈ G := by
    have hM : IsClosed (⋃ j ∈ Finset.range m, E (2 * j)) :=
      isClosed_biUnion_finset fun j _ ↦ (hE _).1
    have hpM : p ∈ (⋃ j ∈ Finset.range m, E (2 * j))ᶜ := fun h ↦ by
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.1 h
      exact (hE _).2.2.2 hj
    obtain ⟨ρ, hρ, hρM⟩ := Metric.isOpen_iff.1 hM.isOpen_compl p hpM
    obtain ⟨y, ⟨j, hj⟩, hyG, hyρ⟩ := exists_near hs hsW hG hsG hρ
    refine ⟨j, ?_, y, hj, hyG⟩
    by_contra! hjm
    exact hρM hyρ (mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hjm, (hV _).2.2.1 hj⟩)
  -- the remainder of `W` lies in one component
  have key {s₁ s₂ : StoneCech (Pun p)} (h1 : s₁ ∈ Rem) (h1W : s₁ ∈ closure (u '' W))
      (h2 : s₂ ∈ Rem) (h2W : s₂ ∈ closure (u '' W)) : s₂ ∈ connectedComponentIn Ts s₁ := by
    by_contra hnot
    have hsub : closure (u '' W) ⊆ closure (u '' T) := closure_mono (image_mono hWT)
    obtain ⟨P, Q, hP, hQ, hPQ, hun, hsP, hsQ⟩ :=
      PuncturedLayers.exists_clopen hTs ⟨hsub h1W, h1⟩ ⟨hsub h2W, h2⟩ hnot
    obtain ⟨G₁, G₂, hG₁, hG₂, hPG, hQG, hGG⟩ := normal_separation hP hQ hPQ
    obtain ⟨k, hk⟩ : ∃ k : ℕ, ∀ y : Pun p, y ∈ T → dist y.val p ≤ r / (k + 1) →
        u y ∈ G₁ ∪ G₂ := by
      by_contra! h
      choose t htT htd htG using h
      have htlim : Tendsto (fun n ↦ (t n).val) atTop (𝓝 p) := by
        rw [tendsto_iff_dist_tendsto_zero]
        have h0 : Tendsto (fun n : ℕ ↦ r * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
          simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul r
        refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ?_) h0
        rw [mul_one_div]; exact htd n
      let U : Ultrafilter ℕ := hyperfilter ℕ
      have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
      obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map fun n ↦ u (t n)) (by simp)
      have hz : Tendsto (fun n ↦ u (t n)) U (𝓝 z) := hz
      have hzT : z ∈ P ∪ Q := by
        rw [hun]
        exact ⟨mem_closure_of_tendsto hz (Eventually.of_forall fun n ↦ ⟨_, htT n, rfl⟩),
          notMem_range htlim hU hz⟩
      obtain ⟨n, hn⟩ := (hz.eventually ((hG₁.union hG₂).mem_nhds
        (hzT.imp (fun h ↦ hPG h) fun h ↦ hQG h))).exists
      exact htG n hn
    let xk : Pun p := ⟨x k, (hx k).1⟩
    have hlim {G G' : Set (StoneCech (Pun p))} (hG : IsOpen G) (hG' : IsOpen G')
        (hd : Disjoint G G') (hcov : ∀ y : Pun p, y ∈ T → dist y.val p ≤ r / (k + 1) →
          u y ∈ G ∪ G') {s : StoneCech (Pun p)} (hs : s ∈ Rem) (hsW : s ∈ closure (u '' W))
        (hsG : s ∈ G) : xk ∈ closure (T ∩ u ⁻¹' G) := by
      rw [Metric.mem_closure_iff]
      intro ε hε
      obtain ⟨N, hN⟩ := hVx k ε hε
      obtain ⟨j, hj, y, hyV, hyG⟩ := hlate hs hsW hG hsG (max N k)
      have hjN : N ≤ 2 * j := by have := (le_max_left N k).trans hj; omega
      have hjk : k ≤ 2 * j := by have := (le_max_right N k).trans hj; omega
      obtain ⟨t, ht, htx⟩ := hN _ hjN _ hyV
      let C : Set X := connectedComponentIn (closedBall p (r / (k + 1))) y.val
      have hle : r / (((2 * j : ℕ) : ℝ) + 1) ≤ r / ((k : ℝ) + 1) :=
        div_le_div_of_nonneg_left hr.le (by positivity) (by exact_mod_cast Nat.succ_le_succ hjk)
      have hyb : y.val ∈ closedBall p (r / ((k : ℝ) + 1)) :=
        closedBall_subset_closedBall hle (ball_subset_closedBall ((hV _).2.2.2 hyV))
      have hCb : C ⊆ closedBall p (r / ((k : ℝ) + 1)) := connectedComponentIn_subset _ _
      have hCB : C ⊆ B := hCb.trans (closedBall_subset_closedBall
        (div_le_self hr.le (by linarith [k.cast_nonneg (α := ℝ)])))
      have hyC : y.val ∈ C := mem_connectedComponentIn hyb
      have hCc : IsPreconnected C := isPreconnected_connectedComponentIn
      have hCE : C ⊆ E (2 * j) := subset_of_clopen (hE _).1 (hE _).2.2.1 hCc hCB
        ⟨_, hyC, (hV _).2.2.1 hyV⟩
      have hCp : C ⊆ range (Subtype.val : Pun p → X) := fun z hz ↦
        ⟨⟨z, fun h ↦ (hE _).2.2.2 (h ▸ hCE hz)⟩, rfl⟩
      let C' : Set (Pun p) := Subtype.val ⁻¹' C
      have hC' : IsPreconnected C' := by
        rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset hCp]
        exact hCc
      have hC'T : C' ⊆ T := fun z hz ↦ hET (hCE hz)
      have hC'G : C' ⊆ u ⁻¹' G := by
        refine hC'.subset_left_of_subset_union (hG.preimage isEmbedding_u.continuous)
          (hG'.preimage isEmbedding_u.continuous) (hd.preimage _)
          (fun z hz ↦ hcov z (hC'T hz) (hCb hz)) ⟨y, hyC, hyG⟩
      obtain ⟨t', rfl⟩ := hCp ht
      exact ⟨t', ⟨hC'T ht, hC'G ht⟩, by rw [dist_comm]; exact htx⟩
    have hx1 := hlim hG₁ hG₂ hGG hk h1 h1W (hPG hsP)
    have hx2 := hlim hG₂ hG₁ hGG.symm (fun y hy hyd ↦ (hk y hy hyd).symm) h2 h2W (hQG hsQ)
    have hxT : xk ∈ T := hT.closure_subset_iff.2 inter_subset_left hx1
    have hu1 : u xk ∈ closure G₁ := map_mem_closure isEmbedding_u.continuous hx1 fun z hz ↦ hz.2
    have hu2 : u xk ∈ closure G₂ := map_mem_closure isEmbedding_u.continuous hx2 fun z hz ↦ hz.2
    rcases hk xk hxT (hx k).2 with h | h
    · exact (hGG.closure_right hG₁).notMem_of_mem_left h hu2
    · exact (hGG.symm.closure_right hG₂).notMem_of_mem_left h hu1
  -- the conclusion
  obtain ⟨s, hs, hsF, hsy⟩ := exists_limit_notMem (hylim.comp h2) hWo.isClosed_compl
    fun j h ↦ h ⟨j, hy _⟩
  obtain ⟨z, hz, hzT, -⟩ := exists_limit_notMem (hylim.comp h3) hT
    fun j h ↦ h.2 j ((hV _).2.2.1 (hy _))
  have hcover (w : StoneCech (Pun p)) (hw : w ∉ closure (u '' Wᶜ)) : w ∈ closure (u '' W) := by
    have h : w ∈ closure (range (u (p := p))) := denseRange_stoneCechUnit w
    rw [← image_univ, ← union_compl_self W, image_union, closure_union] at h
    exact h.resolve_right hw
  refine ⟨connectedComponentIn Ts s, (connectedComponentIn_subset _ _).trans inter_subset_right,
    ContinuumTools.isClosed_component hTs.isClosed s, isPreconnected_connectedComponentIn,
    ⟨z, hz, fun h ↦ hzT (connectedComponentIn_subset _ _ h).1⟩, (closure (u '' Wᶜ))ᶜ,
    isClosed_closure.isOpen_compl, ⟨s, hsF, hs⟩, ?_⟩
  rintro w ⟨hw, hwR⟩
  exact key hs (hcover s hsF) hwR (hcover w hw)

/-- If the Stone–Čech remainder of a punctured metric continuum is an indecomposable continuum,
then the continuum is connected im kleinen at the puncture. -/
public theorem op2463 :
    HoustonAndNadlerContinua.BellamyPuncturedStoneCechIndecomposableLocallyConnectedAtPoint := by
  intro X _ p ⟨⟨_, _, _, _⟩, _⟩ ⟨⟨_, hRc, hRconn, _⟩, hind⟩
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  by_contra hcik
  obtain ⟨U, hU, hpU, hUC⟩ : ∃ U : Set X, IsOpen U ∧ p ∈ U ∧
      ∀ C : Set X, IsConnected C → p ∈ interior C → ¬ C ⊆ U := by
    unfold HoustonAndNadlerContinua.IsConnectedImKleinenAt at hcik
    push Not at hcik
    exact hcik
  obtain ⟨r₀, hr₀, hrU⟩ := nhds_basis_closedBall.mem_iff.1 (hU.mem_nhds hpU)
  obtain ⟨q, hq⟩ := exists_ne p
  have hqp : 0 < dist q p := dist_pos.2 hq
  let r : ℝ := min r₀ (dist q p / 2)
  have hr : 0 < r := lt_min hr₀ (half_pos hqp)
  have hne : closedBall p r ≠ univ := fun h ↦ by
    have : dist q p ≤ r := (h ▸ mem_univ q : q ∈ closedBall p r)
    linarith [min_le_right r₀ (dist q p / 2)]
  have hp : connectedComponentIn (closedBall p r) p ∉ 𝓝 p := fun h ↦
    hUC _ (isConnected_connectedComponentIn_iff.2 (mem_closedBall_self hr.le))
      (mem_interior_iff_mem_nhds.2 h) ((connectedComponentIn_subset _ _).trans
        ((closedBall_subset_closedBall (min_le_left _ _)).trans hrU))
  obtain ⟨Z, hZR, hZ, hZc, ⟨z, hz, hzZ⟩, O, hO, ⟨w, hwO, hwR⟩, hOZ⟩ :=
    exists_subcontinuum hr hne hp (isCompact_iff_compactSpace.2 hRc)
  have hindec : IndecomposableSpace ↥((range (u (p := p)))ᶜ) := by
    intro A B hA hAc hB hBc hAB
    by_contra! h
    have hAn : A.Nonempty := by
      rw [← ne_empty_iff_nonempty]; rintro rfl
      exact h.2 (by simpa using hAB)
    have hBn : B.Nonempty := by
      rw [← ne_empty_iff_nonempty]; rintro rfl
      exact h.1 (by simpa using hAB)
    exact hind ⟨⟨‹_›, hRc, hRconn, ‹_›⟩, A, B, hA, ⟨hAn, hAc⟩, h.1, hB, ⟨hBn, hBc⟩, h.2, hAB⟩
  let Z' : Set ↥((range (u (p := p)))ᶜ) := Subtype.val ⁻¹' Z
  have hZ' : IsPreconnected Z' := by
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact hZR)]
    exact hZc
  have hemp := hindec.interior_eq_empty (hZ.preimage continuous_subtypeVal).isCompact hZ'
    fun h ↦ hzZ (h ▸ mem_univ (⟨z, hz⟩ : ↥((range (u (p := p)))ᶜ)) : _ ∈ Z')
  have : (⟨w, hwR⟩ : ↥((range (u (p := p)))ᶜ)) ∈ interior Z' :=
    interior_maximal (s := Z') (t := Subtype.val ⁻¹' O)
      (fun v (hv : v.val ∈ O) ↦ hOZ ⟨hv, v.property⟩) (hO.preimage continuous_subtypeVal) hwO
  rw [hemp] at this
  exact this

end TopologyByExample.OpenProblems.Resolved.PuncturedRemainder
