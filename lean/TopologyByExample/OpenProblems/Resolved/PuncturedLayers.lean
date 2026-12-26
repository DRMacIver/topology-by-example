/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import Mathlib.Tactic

/-!
# Layers near a point where a continuum is not connected im kleinen

Let `p` be a point of a metric continuum such that the component of `p` in some ball around `p` is
not a neighbourhood of `p`. Then there are pairwise disjoint relatively clopen parts `E n` of the
ball which miss `p`, and nonempty open sets `V n ⊆ E n` converging to `p`, such that in each
smaller ball the components of the points of `V n` come close to one point different from `p`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Metric

namespace TopologyByExample.OpenProblems.Resolved.PuncturedLayers

/-- In a compact Hausdorff space, a point outside a component is separated from it by a clopen
set. Here for a compact subset `T` of a space. -/
public theorem exists_clopen {X : Type*} [TopologicalSpace X] [T2Space X] {T : Set X}
    (hT : IsCompact T) {x y : X} (hx : x ∈ T) (hy : y ∈ T) (hxy : y ∉ connectedComponentIn T x) :
    ∃ P Q : Set X, IsClosed P ∧ IsClosed Q ∧ Disjoint P Q ∧ P ∪ Q = T ∧ x ∈ P ∧ y ∈ Q := by
  have : CompactSpace T := isCompact_iff_compactSpace.1 hT
  have h : (⟨y, hy⟩ : T) ∉ connectedComponent (⟨x, hx⟩ : T) := fun h ↦ hxy (by
    rw [connectedComponentIn_eq_image hx]; exact ⟨_, h, rfl⟩)
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at h
  push Not at h
  obtain ⟨⟨H, hH, hxH⟩, hyH⟩ := h
  refine ⟨Subtype.val '' H, Subtype.val '' Hᶜ, (hH.isClosed.isCompact.image
    continuous_subtypeVal).isClosed, (hH.compl.isClosed.isCompact.image
    continuous_subtypeVal).isClosed, ?_, ?_, ⟨_, hxH, rfl⟩, ⟨_, hyH, rfl⟩⟩
  · exact (disjoint_image_iff Subtype.val_injective).2 disjoint_compl_right
  · rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem exists_nested {p : X} {r : ℝ} (hr : 0 < r)
    (hp : connectedComponentIn (closedBall p r) p ∉ 𝓝 p) (ρ : ℕ → ℝ) (hρ : ∀ n, 0 < ρ n) :
    ∃ H : ℕ → Set X, (∀ n, IsClosed (H n) ∧ H n ⊆ closedBall p r ∧
      IsClosed (closedBall p r \ H n) ∧ p ∈ H n) ∧ (∀ n, H (n + 1) ⊆ H n) ∧
      ∀ n, ((H n \ H (n + 1)) ∩ ball p (ρ n)).Nonempty := by
  let B := closedBall p r
  let 𝒮 := {H : Set X // IsClosed H ∧ H ⊆ B ∧ IsClosed (B \ H) ∧ p ∈ H}
  have hpB : p ∈ B := mem_closedBall_self hr.le
  have step (n : ℕ) (H : 𝒮) : ∃ H' : 𝒮, H'.val ⊆ H.val ∧
      ((H.val \ H'.val) ∩ ball p (ρ n)).Nonempty := by
    obtain ⟨H, hH, hHB, hHc, hpH⟩ := H
    have hnhd : ball p (ρ n) ∩ (ball p r ∩ (B \ H)ᶜ) ∈ 𝓝 p :=
      inter_mem (ball_mem_nhds p (hρ n)) (inter_mem (ball_mem_nhds p hr)
        (hHc.isOpen_compl.mem_nhds fun h ↦ h.2 hpH))
    obtain ⟨y, ⟨hy1, hy2, hy3⟩, hyC⟩ := not_subset.1 fun h ↦ hp (mem_of_superset hnhd h)
    have hyB : y ∈ B := ball_subset_closedBall hy2
    obtain ⟨P, Q, hP, hQ, hPQ, hun, hpP, hyQ⟩ :=
      exists_clopen (isCompact_closedBall p r) hpB hyB hyC
    refine ⟨⟨H ∩ P, hH.inter hP, inter_subset_left.trans hHB, ?_, hpH, hpP⟩, inter_subset_left,
      y, ⟨by_contra fun h ↦ hy3 ⟨hyB, h⟩, fun h ↦ hPQ.notMem_of_mem_left h.2 hyQ⟩, hy1⟩
    have : B \ (H ∩ P) = (B \ H) ∪ Q := by
      have hun : P ∪ Q = B := hun
      ext z
      constructor
      · rintro ⟨h1, h2⟩
        by_cases hz : z ∈ H
        · rw [← hun] at h1
          exact Or.inr (h1.resolve_left fun h ↦ h2 ⟨hz, h⟩)
        · exact Or.inl ⟨h1, hz⟩
      · rintro (h | h)
        · exact ⟨h.1, fun h' ↦ h.2 h'.1⟩
        · refine ⟨?_, fun h' ↦ hPQ.notMem_of_mem_left h'.2 h⟩
          rw [← hun]; exact Or.inr h
    rw [this]; exact hHc.union hQ
  choose f hf1 hf2 using step
  let H (n : ℕ) : 𝒮 := Nat.rec ⟨B, isClosed_closedBall, Subset.rfl, by simp, hpB⟩ f n
  exact ⟨fun n ↦ (H n).val, fun n ↦ (H n).property, fun n ↦ hf1 n (H n), fun n ↦ hf2 n (H n)⟩

/-- The points of a ball whose component meets a closed set form a closed set. -/
private theorem isClosed_meets {B F : Set X} (hB : IsClosed B) (hF : IsClosed F) :
    IsClosed {v | v ∈ B ∧ (connectedComponentIn B v ∩ F).Nonempty} := by
  refine isClosed_of_closure_subset fun v hv ↦ ?_
  obtain ⟨w, hw, hwv⟩ := mem_closure_iff_seq_limit.1 hv
  choose hwB t ht htF using hw
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  obtain ⟨L, -, hLc, hLm, hLs⟩ := ContinuumTools.exists_limit U
    (fun n ↦ connectedComponentIn B (w n))
    (Eventually.of_forall fun n ↦ isPreconnected_connectedComponentIn)
    (Eventually.of_forall fun n ↦ mem_connectedComponentIn (hwB n)) (hwv.mono_left hU)
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map t) (by simp)
  have hz : Tendsto t U (𝓝 z) := hz
  have hLB : L ⊆ B := hLs B hB (Eventually.of_forall fun n ↦ connectedComponentIn_subset _ _)
  have hvL : v ∈ L := hLm w v (Eventually.of_forall fun n ↦ mem_connectedComponentIn (hwB n))
    (hwv.mono_left hU)
  exact ⟨hLB hvL, z, hLc.isPreconnected.subset_connectedComponentIn hvL hLB
    (hLm t z (Eventually.of_forall ht) hz), hF.mem_of_tendsto hz (Eventually.of_forall htF)⟩

private theorem exists_piece {Y ι : Type*} [TopologicalSpace Y] (W : ι → Set Y)
    (hW : ∀ i, IsClosed (W i)) (s : Finset ι) : ∀ O : Set Y, IsOpen O → O.Nonempty →
      O ⊆ ⋃ i ∈ s, W i → ∃ i ∈ s, ∃ O' ⊆ O, IsOpen O' ∧ O'.Nonempty ∧ O' ⊆ W i := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rintro O - ⟨x, hx⟩ h
    simpa using h hx
  | insert a s _ ih =>
    intro O hO hne h
    by_cases h' : (O \ W a).Nonempty
    · obtain ⟨i, hi, O', hO', H⟩ := ih (O \ W a) (hO.sdiff (hW a)) h' fun x hx ↦ by
        have := h hx.1
        rw [Finset.set_biUnion_insert] at this
        exact this.resolve_left hx.2
      exact ⟨i, Finset.mem_insert_of_mem hi, O', hO'.trans sdiff_subset, H⟩
    · exact ⟨a, Finset.mem_insert_self _ _, O, Subset.rfl, hO, hne, fun x hx ↦
        by_contra fun h2 ↦ h' ⟨x, hx, h2⟩⟩

private theorem exists_common [ConnectedSpace X] {p : X} {r ε : ℝ} (hε : 0 < ε)
    (hne : closedBall p r ≠ univ) {O : Set X} (hO : IsOpen O) (hOne : O.Nonempty)
    (hOr : O ⊆ ball p r) : ∃ O' ⊆ O, IsOpen O' ∧ O'.Nonempty ∧ ∃ c, dist c p = r ∧
      ∀ v ∈ O', ∃ t ∈ connectedComponentIn (closedBall p r) v, dist t c ≤ ε := by
  obtain ⟨s, hs, hcov⟩ := (isCompact_sphere p r).elim_finite_subcover_image
    (b := sphere p r) (c := fun c ↦ ball c ε) (fun c _ ↦ isOpen_ball) fun c hc ↦
      mem_iUnion₂.2 ⟨c, hc, mem_ball_self hε⟩
  obtain ⟨hsf, hcov⟩ := hcov
  let W (c : X) : Set X := {v | v ∈ closedBall p r ∧
    (connectedComponentIn (closedBall p r) v ∩ closedBall c ε).Nonempty}
  have hOW : O ⊆ ⋃ c ∈ hsf.toFinset, W c := by
    intro v hv
    have hvb := hOr hv
    obtain ⟨C, hC, -, hCc, hvC, w, hw, hwb⟩ := ContinuumTools.bump (Q := univ) isCompact_univ
      isConnected_univ (isOpen_ball (x := p) (ε := r))
      (fun h ↦ hne (univ_subset_iff.1 (h.trans ball_subset_closedBall))) (mem_univ v) hvb
    have hCB : C ⊆ closedBall p r := fun z hz ↦ closure_ball_subset_closedBall (hC hz).1
    have hws : w ∈ sphere p r := le_antisymm (hCB hw) (not_lt.1 hwb)
    obtain ⟨c, hc, hwc⟩ := mem_iUnion₂.1 (hcov hws)
    exact mem_iUnion₂.2 ⟨c, hsf.mem_toFinset.2 hc, hCB hvC, w,
      hCc.isPreconnected.subset_connectedComponentIn hvC hCB hw, ball_subset_closedBall hwc⟩
  obtain ⟨c, hc, O', hO', hO'o, hO'n, hO'W⟩ := exists_piece W
    (fun c ↦ isClosed_meets isClosed_closedBall isClosed_closedBall) _ O hO hOne hOW
  refine ⟨O', hO', hO'o, hO'n, c, hs (hsf.mem_toFinset.1 hc), fun v hv ↦ ?_⟩
  obtain ⟨-, t, ht, htc⟩ := hO'W hv
  exact ⟨t, ht, htc⟩

private theorem exists_commons [ConnectedSpace X] {p : X} {r : ℕ → ℝ} {ε : ℝ} (hε : 0 < ε)
    (hra : Antitone r) (hne : ∀ k, closedBall p (r k) ≠ univ) {O : Set X} (hO : IsOpen O)
    (hOne : O.Nonempty) (n : ℕ) (hOr : O ⊆ ball p (r n)) (m : ℕ) (hm : m ≤ n + 1) :
    ∃ O' ⊆ O, IsOpen O' ∧ O'.Nonempty ∧ ∃ c : ℕ → X, ∀ k < m, dist (c k) p = r k ∧
      ∀ v ∈ O', ∃ t ∈ connectedComponentIn (closedBall p (r k)) v, dist t (c k) ≤ ε := by
  classical
  induction m with
  | zero => exact ⟨O, Subset.rfl, hO, hOne, fun _ ↦ p, fun k hk ↦ absurd hk (Nat.not_lt_zero _)⟩
  | succ m ih =>
    obtain ⟨O₁, h1, h1o, h1n, c, hc⟩ := ih (Nat.le_of_succ_le hm)
    obtain ⟨O₂, h2, h2o, h2n, c', hc'r, hc'⟩ := exists_common hε (hne m) h1o h1n
      (h1.trans (hOr.trans (ball_subset_ball (hra (Nat.le_of_succ_le_succ hm)))))
    refine ⟨O₂, h2.trans h1, h2o, h2n, Function.update c m c', fun k hk ↦ ?_⟩
    rcases (Nat.lt_succ_iff.1 hk).lt_or_eq with h | rfl
    · rw [Function.update_of_ne h.ne]
      exact ⟨(hc k h).1, fun v hv ↦ (hc k h).2 v (h2 hv)⟩
    · rw [Function.update_self]; exact ⟨hc'r, hc'⟩

/-- Layers near a point `p` whose component in a ball is not a neighbourhood of `p`. -/
public theorem exists_layers [ConnectedSpace X] {p : X} {r : ℝ} (hr : 0 < r)
    (hne : closedBall p r ≠ univ) (hp : connectedComponentIn (closedBall p r) p ∉ 𝓝 p) :
    ∃ (E V : ℕ → Set X) (x : ℕ → X),
      (∀ n, IsClosed (E n) ∧ E n ⊆ closedBall p r ∧ IsClosed (closedBall p r \ E n) ∧ p ∉ E n) ∧
      Pairwise (fun m n ↦ Disjoint (E m) (E n)) ∧
      (∀ n : ℕ, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ E n ∧ V n ⊆ ball p (r / (n + 1))) ∧
      (∀ k : ℕ, x k ≠ p ∧ dist (x k) p ≤ r / (k + 1)) ∧
      ∀ k : ℕ, ∀ ε > 0, ∃ N, ∀ n ≥ N, ∀ v ∈ V n,
        ∃ t ∈ connectedComponentIn (closedBall p (r / (k + 1))) v, dist t (x k) < ε := by
  let ρ (n : ℕ) : ℝ := r / (n + 1)
  have hρ (n : ℕ) : 0 < ρ n := by positivity
  have hρa : Antitone ρ := fun m n h ↦
    div_le_div_of_nonneg_left hr.le (by positivity) (by gcongr)
  have hρr (n : ℕ) : ρ n ≤ r := div_le_self hr.le (by linarith [n.cast_nonneg (α := ℝ)])
  have hρne (n : ℕ) : closedBall p (ρ n) ≠ univ := fun h ↦
    hne (univ_subset_iff.1 (h ▸ closedBall_subset_closedBall (hρr n)))
  obtain ⟨H, hH, hHm, hHn⟩ := exists_nested hr hp ρ hρ
  have hHa : Antitone H := antitone_nat_of_succ_le hHm
  let E (n : ℕ) : Set X := H n \ H (n + 1)
  have hE (n : ℕ) : IsClosed (E n) ∧ E n ⊆ closedBall p r ∧ IsClosed (closedBall p r \ E n) ∧
      p ∉ E n := by
    refine ⟨?_, fun z hz ↦ (hH n).2.1 hz.1, ?_, fun h ↦ h.2 (hH (n + 1)).2.2.2⟩
    · have : E n = H n ∩ (closedBall p r \ H (n + 1)) := by
        ext z; exact ⟨fun h ↦ ⟨h.1, (hH n).2.1 h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩
      rw [this]; exact (hH n).1.inter (hH (n + 1)).2.2.1
    · have : closedBall p r \ E n = (closedBall p r \ H n) ∪ H (n + 1) := by
        ext z
        constructor
        · rintro ⟨h1, h2⟩
          by_cases hz : z ∈ H n
          · exact Or.inr (by_contra fun h ↦ h2 ⟨hz, h⟩)
          · exact Or.inl ⟨h1, hz⟩
        · rintro (h | h)
          · exact ⟨h.1, fun h' ↦ h.2 h'.1⟩
          · exact ⟨(hH _).2.1 h, fun h' ↦ h'.2 h⟩
      rw [this]; exact (hH n).2.2.1.union (hH (n + 1)).1
  have hEd {m n : ℕ} (h : m < n) : Disjoint (E m) (E n) := disjoint_left.2 fun z hz hz' ↦
    hz.2 (hHa h hz'.1)
  have hO (n : ℕ) : IsOpen (E n ∩ ball p (ρ n)) := by
    have : E n ∩ ball p (ρ n) = ball p (ρ n) ∩ (closedBall p r \ E n)ᶜ := by
      ext z
      constructor
      · exact fun h ↦ ⟨h.2, fun h' ↦ h'.2 h.1⟩
      · exact fun h ↦ ⟨by_contra fun h' ↦ h.2 ⟨ball_subset_closedBall
          (ball_subset_ball (hρr n) h.1), h'⟩, h.1⟩
    rw [this]; exact isOpen_ball.inter (hE n).2.2.1.isOpen_compl
  choose V hVs hVo hVn c hc using fun n : ℕ ↦ exists_commons (p := p) (r := ρ)
    (Nat.one_div_pos_of_nat (α := ℝ) (n := n)) hρa hρne (hO n) (hHn n) n inter_subset_right
      (n + 1) le_rfl
  obtain ⟨x, -, φ, hφ, hx⟩ := isCompact_univ.tendsto_subseq (x := c) fun n ↦ mem_univ _
  have hx (k : ℕ) : Tendsto (fun n ↦ c (φ n) k) atTop (𝓝 (x k)) := tendsto_pi_nhds.1 hx k
  have hxd (k : ℕ) : dist (x k) p = ρ k := by
    refine tendsto_nhds_unique ((hx k).dist tendsto_const_nhds) (tendsto_const_nhds.congr' ?_)
    filter_upwards [eventually_ge_atTop k] with n hn
    exact ((hc (φ n) k (Nat.lt_succ_of_le (hn.trans (hφ.id_le n)))).1).symm
  refine ⟨E ∘ φ, V ∘ φ, x, fun n ↦ hE _, fun m n hmn ↦ ?_, fun n ↦ ⟨hVo _, hVn _,
    fun z hz ↦ (hVs _ hz).1, fun z hz ↦ ball_subset_ball (hρa (hφ.id_le n)) (hVs _ hz).2⟩,
    fun k ↦ ⟨fun h ↦ ?_, (hxd k).le⟩, fun k ε hε ↦ ?_⟩
  · rcases hmn.lt_or_gt with h | h
    · exact hEd (hφ h)
    · exact (hEd (hφ h)).symm
  · have := hxd k
    rw [h, dist_self] at this
    exact (hρ k).ne this
  · obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 ((hx k).eventually (ball_mem_nhds _ (half_pos hε)))
    obtain ⟨N₂, hN₂⟩ := exists_nat_one_div_lt (half_pos hε)
    refine ⟨max k (max N₁ N₂), fun n hn v hv ↦ ?_⟩
    have hn1 : k ≤ n := (le_max_left _ _).trans hn
    have hn2 : N₁ ≤ n := (le_max_left _ _).trans ((le_max_right _ _).trans hn)
    have hn3 : N₂ ≤ n := (le_max_right _ _).trans ((le_max_right _ _).trans hn)
    obtain ⟨t, ht, htc⟩ := (hc (φ n) k (Nat.lt_succ_of_le (hn1.trans (hφ.id_le n)))).2 v hv
    refine ⟨t, ht, (dist_triangle _ (c (φ n) k) _).trans_lt ?_⟩
    have h1 : dist (c (φ n) k) (x k) < ε / 2 := hN₁ n hn2
    have h2 : 1 / ((φ n : ℝ) + 1) ≤ 1 / ((N₂ : ℝ) + 1) := one_div_le_one_div_of_le
      (by positivity) (by exact_mod_cast Nat.succ_le_succ (hn3.trans (hφ.id_le n)))
    linarith

end TopologyByExample.OpenProblems.Resolved.PuncturedLayers
