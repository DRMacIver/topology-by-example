/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Absorb
import TopologyByExample.OpenProblems.Resolved.UniformExtend
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Uniform homeomorphisms between spaces of null sequences and bounded sequences

For any two infinite sets `S`, `S'` of natural numbers there is a uniform homeomorphism of the
countable power of the real line that maps the sequences which tend to zero along `S` and are
bounded outside `S` onto the sequences with the same property for `S'`. It is the limit of a back
and forth construction along the compact cubes `[-n, n] ^ ω`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformPush

section Close

/-- A uniformly continuous function almost depends on finitely many coordinates only. -/
private theorem exists_almost {φ : E → ℝ} (hφ : UniformContinuous φ) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ x y : E, (∀ i < N, x i = y i) → |φ x - φ y| < ε := by
  by_contra! h
  choose x y hxy hφxy using h
  have h1 : Tendsto (fun N ↦ (x N, y N)) atTop (uniformity E) := by
    rw [Pi.uniformity, tendsto_iInf]
    intro i
    rw [tendsto_comap_iff]
    refine fun V hV ↦ mem_map.2 ((eventually_gt_atTop i).mono fun N hN ↦ ?_)
    change (x N i, y N i) ∈ V
    rw [hxy N i hN]
    exact refl_mem_uniformity hV
  have h2 := h1.eventually (hφ (Metric.dist_mem_uniformity hε))
  obtain ⟨N, hN⟩ := h2.exists
  exact (hφxy N).not_gt hN

private theorem exists_level (H : E ≃ᵤ E) (n : ℕ) : ∃ N ≥ n, ∀ x y : E, (∀ i < N, x i = y i) →
    ∀ i < n, |H.symm x i - H.symm y i| ≤ (1 / 2) ^ n := by
  have h (i : ℕ) := exists_almost ((uc_apply i).comp H.symm.uniformContinuous)
    (ε := (1 / 2) ^ n) (by positivity)
  choose N hN using h
  refine ⟨max n ((Finset.range n).sup N), le_max_left _ _, fun x y hxy i hi ↦ (hN i x y ?_).le⟩
  exact fun j hj ↦ hxy j (hj.trans_le ((Finset.le_sup (Finset.mem_range.2 hi)).trans
    (le_max_right _ _)))

end Close

section Split

/-- The first `N` coordinates and the others. -/
private def splitAt (N : ℕ) : E ≃ᵤ (Fin N → ℝ) × E where
  toFun x := (fun i ↦ x i, fun n ↦ x (N + n))
  invFun p i := if h : i < N then p.1 ⟨i, h⟩ else p.2 (i - N)
  left_inv x := by
    funext i
    by_cases h : i < N
    · simp only [h, dite_true]
    · simp only [h, dite_false, Nat.add_sub_cancel' (not_lt.1 h)]
  right_inv p := by
    refine Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_)
    · simp only [i.isLt, dite_true]
    · simp only [Nat.not_lt.2 (Nat.le_add_right N n), dite_false, Nat.add_sub_cancel_left]
  uniformContinuous_toFun := (uniformContinuous_pi.2 fun i ↦ uc_apply _).prodMk
    (uniformContinuous_pi.2 fun n ↦ uc_apply _)
  uniformContinuous_invFun := uniformContinuous_pi.2 fun i ↦ by
    by_cases h : i < N
    · simp only [h, dite_true]
      exact (uc_apply _).comp uniformContinuous_fst
    · simp only [h, dite_false]
      exact (uc_apply _).comp uniformContinuous_snd

private theorem exists_auto {C : Set E} (hC : IsCompact C) (H : E ≃ᵤ E) {f : E → E}
    (hf : Continuous f) (hinj : InjOn f C) {N : ℕ} (hN : ∀ x, ∀ i < N, f x i = H x i) :
    ∃ g : E ≃ᵤ E, (∀ x, ∀ i < N, g x i = x i) ∧ ∀ x ∈ C, g (H x) = f x := by
  have := isCompact_iff_compactSpace.1 hC
  obtain ⟨g, hg1, hg2⟩ := exists_extension
    (i₁ := fun x : C ↦ splitAt N (H x)) (i₂ := fun x : C ↦ splitAt N (f x))
    ((splitAt N).continuous.comp (H.continuous.comp continuous_subtypeVal))
    ((splitAt N).continuous.comp (hf.comp continuous_subtypeVal))
    (fun x y h ↦ Subtype.ext (H.injective ((splitAt N).injective h)))
    (fun x y h ↦ Subtype.ext (hinj x.property y.property ((splitAt N).injective h)))
    fun x ↦ funext fun i ↦ (hN x i i.isLt).symm
  refine ⟨(splitAt N).trans (g.trans (splitAt N).symm), fun x i hi ↦ ?_, fun x hx ↦ ?_⟩
  · have h1 : splitAt N ((splitAt N).symm (g (splitAt N x))) = g (splitAt N x) :=
      (splitAt N).apply_symm_apply _
    have h2 := congrFun ((congrArg Prod.fst h1).trans (hg1 _)) ⟨i, hi⟩
    exact h2
  · change (splitAt N).symm (g (splitAt N (H x))) = f x
    rw [hg2 ⟨x, hx⟩]
    exact (splitAt N).symm_apply_apply _

end Split

section Step

/-- A partial solution: a uniform homeomorphism which respects the conditions on a compact set. -/
private def Ok (S S' : Set ℕ) (H : E ≃ᵤ E) (C : Set E) : Prop :=
  IsCompact C ∧ C.Nonempty ∧ ∀ x ∈ C, x ∈ Good S ↔ H x ∈ Good S'

private def Near (n : ℕ) (c : ℝ) (H H' : E ≃ᵤ E) : Prop :=
  ∀ x, ∀ i < n, |H' x i - H x i| ≤ c ∧ |H'.symm x i - H.symm x i| ≤ c

private theorem Near.trans {n : ℕ} {c c' : ℝ} {H H' H'' : E ≃ᵤ E} (h : Near n c H H')
    (h' : Near n c' H' H'') : Near n (c + c') H H'' := fun x i hi ↦
  ⟨(abs_sub_le _ (H' x i) _).trans (by linarith [(h x i hi).1, (h' x i hi).1]),
    (abs_sub_le _ (H'.symm x i) _).trans (by linarith [(h x i hi).2, (h' x i hi).2])⟩

private theorem half_step {S S' : Set ℕ} (hS' : S'.Infinite) {H : E ≃ᵤ E} {C K : Set E}
    (h : Ok S S' H C) (hK : IsCompact K) (n : ℕ) :
    ∃ H' C', Ok S S' H' C' ∧ C ⊆ C' ∧ K ⊆ C' ∧ (∀ x ∈ C, H' x = H x) ∧
      Near n ((1 / 2) ^ n) H H' := by
  obtain ⟨N, hN, hclose⟩ := exists_level H n
  have hCK := h.1.union hK
  obtain ⟨f, hf, hfC, hfN, hfi, hfg⟩ := exists_absorb hS' hCK h.1 h.2.1 H.continuous
    H.injective.injOn h.2.2 N
  obtain ⟨g, hg, hgf⟩ := exists_auto hCK H hf hfi hfN
  refine ⟨H.trans g, C ∪ K, ⟨hCK, h.2.1.inl, fun x hx ↦ ?_⟩, subset_union_left,
    subset_union_right, fun x hx ↦ (hgf x (Or.inl hx)).trans (hfC x hx), fun x i hi ↦ ⟨?_, ?_⟩⟩
  · rw [show H.trans g x = f x from hgf x hx]
    exact hfg x hx
  · rw [show H.trans g x i = H x i from hg _ i (hi.trans_le hN), sub_self, abs_zero]
    positivity
  · exact hclose (g.symm x) x (fun j hj ↦
      (hg (g.symm x) j hj).symm.trans (congrFun (g.apply_symm_apply x) j)) i hi

private theorem Ok.swap {S S' : Set ℕ} {H : E ≃ᵤ E} {C : Set E} (h : Ok S S' H C) :
    Ok S' S H.symm (H '' C) := by
  refine ⟨h.1.image H.continuous, h.2.1.image _, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  rw [H.symm_apply_apply]
  exact (h.2.2 x hx).symm

private theorem Near.swap {n : ℕ} {c : ℝ} {H H' : E ≃ᵤ E} (h : Near n c H.symm H') :
    Near n c H H'.symm := fun x i hi ↦ ⟨(h x i hi).2, (h x i hi).1⟩

private theorem full_step {S S' : Set ℕ} (hS : S.Infinite) (hS' : S'.Infinite) {H : E ≃ᵤ E}
    {C K : Set E} (h : Ok S S' H C) (hK : IsCompact K) (n : ℕ) :
    ∃ H' C', Ok S S' H' C' ∧ C ⊆ C' ∧ K ⊆ C' ∧ K ⊆ H' '' C' ∧ (∀ x ∈ C, H' x = H x) ∧
      Near n (2 * (1 / 2) ^ n) H H' := by
  obtain ⟨H₁, C₁, h₁, hC, hKC, heq, hn⟩ := half_step hS' h hK n
  obtain ⟨G, C₂, h₂, hC₂, hK₂, heq₂, hn₂⟩ := half_step hS h₁.swap hK n
  have hsub : C₁ ⊆ G '' C₂ := fun x hx ↦
    ⟨H₁ x, hC₂ ⟨x, hx, rfl⟩, by rw [heq₂ _ ⟨x, hx, rfl⟩, H₁.symm_apply_apply]⟩
  refine ⟨G.symm, G '' C₂, h₂.swap, hC.trans hsub, hKC.trans hsub, fun x hx ↦
    ⟨G x, ⟨x, hK₂ hx, rfl⟩, G.symm_apply_apply x⟩, fun x hx ↦ ?_, ?_⟩
  · rw [← heq x hx, ← G.symm_apply_apply (H₁ x), heq₂ _ ⟨x, hC hx, rfl⟩, H₁.symm_apply_apply]
  · rw [two_mul]
    exact hn.trans hn₂.swap

end Step

section Limit

private theorem exists_limit_map {F : ℕ → E → E} (hF : ∀ n, UniformContinuous (F n))
    (h : ∀ n x, ∀ i < n, |F (n + 1) x i - F n x i| ≤ 2 * (1 / 2) ^ n) :
    ∃ L : E → E, UniformContinuous L ∧
      ∀ i, TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L x i) atTop := by
  have h1 (i : ℕ) (x : E) (m : ℕ) :
      dist (F (m + (i + 1)) x i) (F (m + 1 + (i + 1)) x i) ≤ 2 * (1 / 2) ^ m := by
    rw [dist_comm, Real.dist_eq, show m + 1 + (i + 1) = m + (i + 1) + 1 by ring]
    refine (h (m + (i + 1)) x i (by omega)).trans ?_
    refine mul_le_mul_of_nonneg_left ?_ zero_le_two
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have h2 (i : ℕ) (x : E) : ∃ l, Tendsto (fun m ↦ F (m + (i + 1)) x i) atTop (𝓝 l) :=
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ (by norm_num) (h1 i x))
  choose L hL using h2
  have h3 (i : ℕ) : TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L i x) atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε hε
    have h4 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m / (1 - 1 / 2)) atTop (𝓝 0) := by
      have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
        (by norm_num) (by norm_num)).const_mul 2).div_const (1 - 1 / 2)
      simpa only [mul_zero, zero_div] using this
    obtain ⟨M, hM⟩ := eventually_atTop.1 (h4.eventually_lt_const hε)
    refine eventually_atTop.2 ⟨M + (i + 1), fun n hn x ↦ ?_⟩
    obtain ⟨m, rfl⟩ : ∃ m, n = m + (i + 1) := ⟨n - (i + 1), by omega⟩
    rw [dist_comm]
    exact (dist_le_of_le_geometric_of_tendsto _ _ (by norm_num) (h1 i x) (hL i x) m).trans_lt
      (hM m (by omega))
  exact ⟨fun x i ↦ L i x, uniformContinuous_pi.2 fun i ↦ (h3 i).uniformContinuous
    (.of_forall fun n ↦ (uc_apply i).comp (hF n)), h3⟩

private theorem limit_inverse {F G : ℕ → E → E} {L L' : E → E}
    (hL : ∀ i, TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L x i) atTop)
    (hL' : ∀ i, TendstoUniformly (fun n x ↦ G n x i) (fun x ↦ L' x i) atTop)
    (hc : UniformContinuous L) (hFG : ∀ n x, F n (G n x) = x) (x : E) : L (L' x) = x := by
  funext i
  have h1 : Tendsto (fun n ↦ G n x) atTop (𝓝 (L' x)) :=
    tendsto_pi_nhds.2 fun j ↦ (hL' j).tendsto_at x
  have h2 := (hL i).tendsto_comp
    ((continuous_apply i).comp hc.continuous).continuousAt h1
  simp only [hFG] at h2
  exact tendsto_nhds_unique h2 tendsto_const_nhds

end Limit

private theorem isCompact_cube (n : ℕ) : IsCompact {x : E | ∀ i, x i ∈ Icc (-(n : ℝ)) n} := by
  convert isCompact_univ_pi (X := fun _ : ℕ ↦ ℝ) (s := fun _ ↦ Icc (-(n : ℝ)) n)
    fun _ ↦ isCompact_Icc
  exact (mem_univ_pi ..).symm

private theorem exists_cube {S : Set ℕ} {x : E} (hx : x ∈ Good S) :
    ∃ n : ℕ, ∀ i, x i ∈ Icc (-(n : ℝ)) n := by
  obtain ⟨h1, l, hl⟩ := hx
  obtain ⟨c, hc⟩ := ((h1 1 one_pos).image fun i ↦ |x i|).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_ge (max c (max 1 l))
  refine ⟨n, fun i ↦ abs_le.1 ?_⟩
  have h2 := (le_max_left _ _).trans hn
  have h3 := (le_max_left _ _).trans ((le_max_right _ _).trans hn)
  have h4 := (le_max_right _ _).trans ((le_max_right _ _).trans hn)
  by_cases hi : i ∈ S
  · rcases le_total 1 |x i| with h | h
    · exact (hc ⟨i, ⟨hi, h⟩, rfl⟩).trans h2
    · exact h.trans h3
  · exact (hl i hi).trans h4

/-- For infinite sets `S` and `S'` the spaces `Good S` and `Good S'` are exchanged by a uniform
homeomorphism of the space of all sequences. -/
theorem exists_uniformEquiv {S S' : Set ℕ} (hS : S.Infinite) (hS' : S'.Infinite) :
    ∃ H : E ≃ᵤ E, ∀ x, x ∈ Good S ↔ H x ∈ Good S' := by
  have hz (S : Set ℕ) : (0 : E) ∈ Good S :=
    ⟨fun ε hε ↦ finite_empty.subset fun i hi ↦ absurd hi.2 (by simpa using hε), 0,
      fun i _ ↦ by simp⟩
  let St := {p : (E ≃ᵤ E) × Set E // Ok S S' p.1 p.2}
  let K (n : ℕ) : Set E := {x | ∀ i, x i ∈ Icc (-(n : ℝ)) n}
  have hstep (n : ℕ) (p : St) : ∃ p' : St, p.val.2 ⊆ p'.val.2 ∧ K n ⊆ p'.val.2 ∧
      K n ⊆ p'.val.1 '' p'.val.2 ∧ (∀ x ∈ p.val.2, p'.val.1 x = p.val.1 x) ∧
      Near n (2 * (1 / 2) ^ n) p.val.1 p'.val.1 := by
    obtain ⟨H', C', h1, h2⟩ := full_step hS hS' p.property (isCompact_cube n) n
    exact ⟨⟨(H', C'), h1⟩, h2⟩
  choose nx h1 h2 h3 h4 h5 using hstep
  let p₀ : St := ⟨(.refl E, {0}), isCompact_singleton, singleton_nonempty 0, by
    rintro _ rfl
    exact iff_of_true (hz S) (hz S')⟩
  let p : ℕ → St := fun n ↦ Nat.rec p₀ (fun n q ↦ nx n q) n
  have hp (n) : p (n + 1) = nx n (p n) := rfl
  have hmono : Monotone fun n ↦ (p n).val.2 := monotone_nat_of_le_succ fun n ↦ h1 n (p n)
  have hsame (m k : ℕ) : ∀ x ∈ (p m).val.2, (p (m + k)).val.1 x = (p m).val.1 x := by
    induction k with
    | zero => exact fun _ _ ↦ rfl
    | succ k ih => exact fun x hx ↦
        (h4 (m + k) (p (m + k)) x (hmono (Nat.le_add_right m k) hx)).trans (ih x hx)
  obtain ⟨L, hL, hLt⟩ := exists_limit_map (F := fun n ↦ (p n).val.1)
    (fun n ↦ (p n).val.1.uniformContinuous) fun n x i hi ↦ (h5 n (p n) x i hi).1
  obtain ⟨L', hL', hLt'⟩ := exists_limit_map (F := fun n ↦ (p n).val.1.symm)
    (fun n ↦ (p n).val.1.symm.uniformContinuous) fun n x i hi ↦ (h5 n (p n) x i hi).2
  have hval (m : ℕ) (x : E) (hx : x ∈ (p m).val.2) : L x = (p m).val.1 x := by
    funext i
    refine tendsto_nhds_unique ((hLt i).tendsto_at x) (tendsto_atTop_of_eventually_const
      (i₀ := m) fun n hn ↦ ?_)
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [hsame m k x hx]
  let H : E ≃ᵤ E :=
    { toFun := L
      invFun := L'
      left_inv := limit_inverse hLt' hLt hL' fun n x ↦ (p n).val.1.symm_apply_apply x
      right_inv := limit_inverse hLt hLt' hL fun n x ↦ (p n).val.1.apply_symm_apply x
      uniformContinuous_toFun := hL
      uniformContinuous_invFun := hL' }
  have hH (x : E) : H x = L x := rfl
  refine ⟨H, fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · obtain ⟨n, hn⟩ := exists_cube hx
    have hxC : x ∈ (p (n + 1)).val.2 := h2 n (p n) hn
    rw [hH, hval (n + 1) x hxC]
    exact ((p (n + 1)).property.2.2 x hxC).1 hx
  · obtain ⟨n, hn⟩ := exists_cube hx
    obtain ⟨y, hy, hyx⟩ := h3 n (p n) hn
    have hyC : y ∈ (p (n + 1)).val.2 := hy
    have h6 : H y = H x := (hH y).trans ((hval (n + 1) y hyC).trans hyx)
    rw [← H.injective h6]
    refine ((p (n + 1)).property.2.2 y hyC).2 ?_
    rw [show (p (n + 1)).val.1 y = H x from hyx]
    exact hx

end TopologyByExample.OpenProblems.Resolved.UniformPush

end
