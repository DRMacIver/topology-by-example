/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GoodMaps
public import TopologyByExample.OpenProblems.Resolved.FoldLift
import TopologyByExample.OpenProblems.Resolved.RelativeFold
import Mathlib.Tactic

/-!
# Maps can be lifted through folds of the circle

A simple fold of the circle runs over an arc forwards, backwards and forwards, and maps the rest of
the circle homeomorphically onto the complementary arc. We show that simple folds are good: maps of
compact spaces with nested subcontinua can be lifted approximately through them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.GoodMaps

open CircleLogs FoldLift

/-- The parametrization of the circle with period `r`. -/
@[expose] public noncomputable def wrap (r s : ℝ) : Circle := Circle.exp (2 * Real.pi * (s / r))

@[fun_prop]
public theorem continuous_wrap (r : ℝ) : Continuous (wrap r) := by
  unfold wrap
  fun_prop

public theorem wrap_eq_iff {r : ℝ} (hr : r ≠ 0) {s t : ℝ} :
    wrap r s = wrap r t ↔ ∃ m : ℤ, s = t + m * r := by
  unfold wrap
  rw [Circle.exp_eq_exp]
  refine exists_congr fun m ↦ ?_
  have h := Real.two_pi_pos.ne'
  constructor <;> intro h1
  · have h2 : 2 * Real.pi * (s / r) = 2 * Real.pi * (t / r + m) := by rw [h1]; ring
    have h3 := mul_left_cancel₀ h h2
    field_simp at h3
    linarith
  · rw [h1]
    field_simp

public theorem wrap_add {r : ℝ} (hr : r ≠ 0) (s : ℝ) : wrap r (s + r) = wrap r s :=
  (wrap_eq_iff hr).2 ⟨1, by push_cast; ring⟩

public theorem dist_wrap_le {r : ℝ} (hr : 0 < r) (s t : ℝ) :
    dist (wrap r s) (wrap r t) ≤ 2 * Real.pi / r * |s - t| := by
  have h1 : wrap r s = wrap r t * Circle.exp (2 * Real.pi / r * (s - t)) := by
    unfold wrap
    rw [← Circle.exp_add]
    congr 1
    ring
  rw [h1]
  refine (dist_exp_mul _ _).trans ?_
  rw [abs_mul, abs_of_pos (div_pos Real.two_pi_pos hr)]

public theorem exists_wrap {r : ℝ} (hr : 0 < r) (z : Circle) (c : ℝ) :
    ∃ s, c ≤ s ∧ s < c + r ∧ wrap r s = z := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  let u := t / (2 * Real.pi) * r
  refine ⟨u - ⌊(u - c) / r⌋ * r, ?_, ?_, ?_⟩
  · have h1 := Int.floor_le ((u - c) / r)
    rw [le_div_iff₀ hr] at h1
    linarith
  · have h1 := Int.lt_floor_add_one ((u - c) / r)
    rw [div_lt_iff₀ hr] at h1
    linarith
  · have h1 : wrap r (u - ⌊(u - c) / r⌋ * r) = wrap r u :=
      (wrap_eq_iff hr.ne').2 ⟨-⌊(u - c) / r⌋, by push_cast; ring⟩
    rw [h1]
    change Circle.exp (2 * Real.pi * (t / (2 * Real.pi) * r / r)) = _
    congr 1
    field_simp

/-- The parametrization has a continuous inverse on short arcs. -/
theorem exists_position {r c d : ℝ} (hr : 0 < r) (h : d - c < r) : ∃ σ : Circle → ℝ,
    ContinuousOn σ (wrap r '' Icc c d) ∧ ∀ s ∈ Icc c d, σ (wrap r s) = s := by
  have hinj : InjOn (wrap r) (Icc c d) := fun s hs t ht hst ↦ by
    obtain ⟨m, hm⟩ := (wrap_eq_iff hr.ne').1 hst
    have h1 : m = 0 := by
      have h2 : (m : ℝ) < 1 := by
        by_contra! h3
        nlinarith [hs.2, ht.1]
      have h4 : (-1 : ℝ) < m := by
        by_contra! h3
        nlinarith [hs.1, ht.2]
      have h5 : m < 1 := by exact_mod_cast h2
      have h6 : -1 < m := by exact_mod_cast h4
      omega
    rw [hm, h1, Int.cast_zero, zero_mul, add_zero]
  have hσ : ∀ s ∈ Icc c d, invFunOn (wrap r) (Icc c d) (wrap r s) = s := fun s hs ↦
    hinj (invFunOn_mem ⟨s, hs, rfl⟩) hs (invFunOn_eq ⟨s, hs, rfl⟩)
  refine ⟨invFunOn (wrap r) (Icc c d), continuousOn_iff_isClosed.2 fun t ht ↦
    ⟨wrap r '' (t ∩ Icc c d), ((isCompact_Icc.inter_left ht).image (continuous_wrap r)).isClosed,
      ?_⟩, hσ⟩
  ext z
  constructor
  · rintro ⟨h1, s, hs, rfl⟩
    rw [mem_preimage, hσ s hs] at h1
    exact ⟨⟨s, ⟨h1, hs⟩, rfl⟩, s, hs, rfl⟩
  · rintro ⟨⟨s, ⟨h1, hs⟩, rfl⟩, h2⟩
    exact ⟨by rwa [mem_preimage, hσ s hs], h2⟩

private theorem eq_or_eq_add {N s t : ℝ} (hN : 0 < N) {m : ℤ} (h : s = t + m * N) (h1 : t - N < s)
    (h2 : s < t + 2 * N) : s = t ∨ s = t + N := by
  have h3 : (-1 : ℝ) < m := by
    by_contra! h3
    nlinarith
  have h4 : (m : ℝ) < 2 := by
    by_contra! h4
    nlinarith
  have h5 : -1 < m := by exact_mod_cast h3
  have h6 : m < 2 := by exact_mod_cast h4
  obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
  · exact .inl (by simpa using h)
  · exact .inr (by simpa using h)

theorem fold_mem {p q N s : ℝ} (hpq : p < q) (hp : 0 < 2 * p - q) (hpN : p < N)
    (hs : s ∈ Icc 0 (N + 2 * (q - p))) : fold p q s ∈ Icc 0 N := by
  obtain ⟨h1, h2⟩ := hs
  rcases fold_cases hpq.le s with ⟨h, h3⟩ | ⟨h, h', h3⟩ | ⟨h, h3⟩ <;> rw [h3] <;>
    constructor <;> linarith

/-- Simple folds of the circle are good. -/
public theorem good_fold {p q N : ℝ} (hpq : p < q) (hp : 0 < 2 * p - q) (hpN : p < N)
    {g : Circle → Circle} (hg : DegOne g)
    (hgf : ∀ s ∈ Icc 0 (N + 2 * (q - p)), g (wrap (N + 2 * (q - p)) s) = wrap N (fold p q s)) :
    Good g := by
  classical
  refine ⟨hg, fun ε hε X C _ _ _ _ _ hN e he f π hf hπ hC hfπ ↦ ?_⟩
  obtain ⟨M, hM⟩ : ∃ M : ℝ, M = N + 2 * (q - p) := ⟨_, rfl⟩
  rw [← hM] at hgf
  have hN0 : 0 < N := by linarith
  have hM0 : 0 < M := by linarith
  obtain ⟨a', ha'⟩ : ∃ a' : ℝ, a' = (2 * p - q) / 2 := ⟨_, rfl⟩
  obtain ⟨b', hb'⟩ : ∃ b' : ℝ, b' = (p + N) / 2 := ⟨_, rfl⟩
  obtain ⟨σA, hσA, hσA'⟩ := exists_position hN0 (c := a') (d := b') (by linarith)
  obtain ⟨σB, hσB, hσB'⟩ := exists_position hN0 (c := b') (d := N + a') (by linarith)
  obtain ⟨σJ, hσJ, hσJ'⟩ := exists_position hM0 (c := a') (d := b' + 2 * (q - p)) (by linarith)
  let A : Set X := f ⁻¹' (wrap N '' Icc a' b')
  let B : Set X := f ⁻¹' (wrap N '' Icc b' (N + a'))
  have hA : IsClosed A := (isCompact_Icc.image (continuous_wrap N)).isClosed.preimage hf
  have hB : IsClosed B := (isCompact_Icc.image (continuous_wrap N)).isClosed.preimage hf
  have hAB : A ∪ B = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨s, h1, h2, h3⟩ := exists_wrap hN0 (f x) a'
    rcases le_total s b' with h4 | h4
    · exact .inl ⟨s, ⟨h1, h4⟩, h3⟩
    · exact .inr ⟨s, ⟨h4, by linarith⟩, h3⟩
  have : CompactSpace A := isCompact_iff_compactSpace.1 hA.isCompact
  -- the prescribed values on the folded part
  have hlift : ∀ c, ∀ s ∈ Icc a' b', f (e c) = wrap N s → ∃ t ∈ Icc a' (b' + 2 * (q - p)),
      π c = wrap M t ∧ fold p q t = s ∧ t ∈ Icc 0 M := by
    intro c s hs h1
    obtain ⟨t, h2, h3, h4⟩ := exists_wrap hM0 (π c) 0
    rw [zero_add] at h3
    have h5 := fold_mem hpq hp hpN (s := t) ⟨h2, by linarith⟩
    rw [hfπ, ← h4, hgf t ⟨h2, h3.le⟩] at h1
    obtain ⟨m, hm⟩ := (wrap_eq_iff hN0.ne').1 h1
    have h6 : fold p q t = s := by
      rcases eq_or_eq_add hN0 hm (by linarith [h5.1, hs.2]) (by linarith [h5.2, hs.1]) with h | h
      · exact h
      · linarith [h5.2, hs.1]
    refine ⟨t, ?_, h4.symm, h6, h2, h3.le⟩
    rcases fold_cases hpq.le t with ⟨h, h7⟩ | ⟨h, h', h7⟩ | ⟨h, h7⟩ <;> constructor <;>
      linarith [hs.1, hs.2]
  let ϖ : X → Circle := extend e π 1
  have hϖ : ∀ c, ϖ (e c) = π c := fun c ↦ he.injective.extend_apply _ _ _
  have hϖc : ContinuousOn ϖ (range e) := by
    rw [← image_univ]
    refine he.isEmbedding.isInducing.continuousOn_image_iff.2 ?_
    exact (hπ.congr fun c ↦ (hϖ c).symm).continuousOn
  obtain ⟨H, hH, hHM, hHC, hHf, hHl, hHr⟩ := RelativeFold.exists_lift_rel
    (X := A) (hN.of_injective continuous_subtypeVal Subtype.val_injective)
    (C := Subtype.val ⁻¹' range e) (he.isClosed_range.preimage continuous_subtypeVal)
    (ε := ε * N / (2 * Real.pi)) (a' := a') (b' := b') (N := N) hpq (by linarith) (by linarith)
    (by linarith) (by linarith) (by positivity) (f := fun x ↦ σA (f x)) (π := fun x ↦ σJ (ϖ x))
    (hσA.comp_continuous (hf.comp continuous_subtypeVal) fun x ↦ x.property) (by
      rintro ⟨x, s, hs, h1⟩
      change σA (f x) ∈ _
      rw [← h1, hσA' s hs]
      exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)
    (by
      rintro K - hK hKc ⟨x, hxK, c, hc⟩ y hyK
      rcases hN (Subtype.val '' K) (range e) (hK.image continuous_subtypeVal)
        (hKc.image _ continuous_subtypeVal.continuousOn) he.isClosed_range.isCompact
        (isPreconnected_range he.continuous) ⟨x, ⟨x, hxK, rfl⟩, c, hc⟩ with h | h
      · exact h ⟨y, hyK, rfl⟩
      · refine (hC.resolve_left (not_isEmpty_iff.2 ⟨c⟩) ?_).elim
        rw [← hg.inessential_iff hπ]
        have h1 : ∀ c, f (e c) ∈ wrap N '' Icc a' b' := fun c ↦ by
          obtain ⟨z, -, hz⟩ := h ⟨c, rfl⟩
          rw [← hz]
          exact z.property
        refine ⟨fun c ↦ 2 * Real.pi * (σA (f (e c)) / N), continuous_const.mul
          ((hσA.comp_continuous (hf.comp he.continuous) h1).div_const _), fun c ↦ ?_⟩
        obtain ⟨s, hs, h2⟩ := h1 c
        beta_reduce
        rw [← hfπ, ← h2, hσA' s hs]
        rfl)
    (by
      refine hσJ.comp (hϖc.comp continuous_subtypeVal.continuousOn fun x hx ↦ hx) ?_
      rintro ⟨x, s, hs, h1⟩ ⟨c, rfl⟩
      obtain ⟨t, ht, h2, -⟩ := hlift c s hs h1.symm
      change ϖ (e c) ∈ _
      rw [hϖ, h2]
      exact ⟨t, ht, rfl⟩)
    (by
      rintro ⟨x, s, hs, h1⟩ ⟨c, rfl⟩
      obtain ⟨t, ht, h2, -, h3⟩ := hlift c s hs h1.symm
      change σJ (ϖ (e c)) ∈ _
      rw [hϖ, h2, hσJ' t ht, ← hM]
      exact h3)
    (by
      rintro ⟨x, s, hs, h1⟩ ⟨c, rfl⟩
      obtain ⟨t, ht, h2, h3, -⟩ := hlift c s hs h1.symm
      change fold p q (σJ (ϖ (e c))) = σA (f (e c))
      rw [hϖ, h2, hσJ' t ht, ← h1, hσA' s hs, h3])
  -- the values on the other part
  let β : X → Circle := fun x ↦ wrap M (σB (f x) + 2 * (q - p))
  have hβ : ContinuousOn β B := (continuous_wrap M).comp_continuousOn
    ((hσB.comp hf.continuousOn fun x hx ↦ hx).add continuousOn_const)
  let h : X → Circle := fun x ↦ if hx : x ∈ A then wrap M (H ⟨x, hx⟩) else β x
  have hhA : ∀ x (hx : x ∈ A), h x = wrap M (H ⟨x, hx⟩) := fun x hx ↦ dite_eq_left hx
  have hhB : ∀ x ∈ B, h x = β x := fun x hx ↦ by
    by_cases hxA : x ∈ A
    · rw [hhA x hxA]
      obtain ⟨s, hs, h1⟩ := id hxA
      obtain ⟨t, ht, h2⟩ := hx
      have h3 : σA (f x) = s := by rw [← h1, hσA' s hs]
      change _ = wrap M (σB (f x) + _)
      rw [show σB (f x) = t by rw [← h2, hσB' t ht]]
      obtain ⟨m, hm⟩ := (wrap_eq_iff hN0.ne').1 (h2.trans h1.symm)
      rcases eq_or_eq_add hN0 hm (by linarith [hs.2, ht.1]) (by linarith [hs.1, ht.2]) with h4 | h4
      · rw [hHr ⟨x, hxA⟩ (by change b' ≤ σA (f x); linarith [ht.1])]
        change wrap M (σA (f x) + _) = _
        rw [h3, h4]
      · rw [hHl ⟨x, hxA⟩ (by change σA (f x) ≤ a'; linarith [ht.2])]
        change wrap M (σA (f x)) = _
        rw [h3, h4, show s + N + 2 * (q - p) = s + M by rw [hM]; ring, wrap_add hM0.ne']
    · exact dite_eq_right hxA
  have hhAc : ContinuousOn h A := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact ((continuous_wrap M).comp hH).congr fun x ↦ (hhA x x.property).symm
  refine ⟨h, ?_, fun c ↦ ?_, fun x ↦ ?_⟩
  · rw [← continuousOn_univ, ← hAB]
    exact hhAc.union_of_isClosed (hβ.congr hhB) hA hB
  · rcases (hAB ▸ mem_univ (e c) : e c ∈ A ∪ B) with hx | hx
    · rw [hhA _ hx, hHC ⟨e c, hx⟩ ⟨c, rfl⟩]
      obtain ⟨s, hs, h1⟩ := hx
      obtain ⟨t, ht, h2, -⟩ := hlift c s hs h1.symm
      change wrap M (σJ (ϖ (e c))) = _
      rw [hϖ, h2, hσJ' t ht]
    · rw [hhB _ hx]
      obtain ⟨s, hs, h1⟩ := hx
      change wrap M (σB (f (e c)) + _) = _
      rw [← h1, hσB' s hs]
      obtain ⟨t, h2, h3, h4⟩ := exists_wrap hM0 (π c) 0
      rw [zero_add] at h3
      have h5 := fold_mem hpq hp hpN (s := t) ⟨h2, by linarith⟩
      rw [hfπ, ← h4, hgf t ⟨h2, h3.le⟩] at h1
      obtain ⟨m, hm⟩ := (wrap_eq_iff hN0.ne').1 h1
      rw [← h4]
      rcases eq_or_eq_add hN0 hm (by linarith [h5.2, hs.1]) (by linarith [h5.1, hs.2]) with h | h
      · rw [eq_of_fold_high hpq.le (t := t) (by linarith [hs.1]), h]
      · rw [eq_of_fold_low hpq.le (t := t) (by linarith [hs.2]), h,
          show fold p q t + N + 2 * (q - p) = fold p q t + M by rw [hM]; ring, wrap_add hM0.ne']
  · rcases (hAB ▸ mem_univ x : x ∈ A ∪ B) with hx | hx
    · rw [hhA _ hx, hgf _ (hM ▸ hHM _)]
      have h1 := hHf ⟨x, hx⟩
      obtain ⟨s, hs, h2⟩ := id hx
      have h3 : σA (f x) = s := by rw [← h2, hσA' s hs]
      beta_reduce at h1
      rw [h3] at h1
      refine (congrArg (dist _) h2.symm).trans_le ((dist_wrap_le hN0 _ _).trans ?_)
      calc 2 * Real.pi / N * _ ≤ 2 * Real.pi / N * (ε * N / (2 * Real.pi)) :=
            mul_le_mul_of_nonneg_left h1 (by positivity)
        _ = ε := by field_simp
    · rw [hhB _ hx]
      obtain ⟨s, hs, h1⟩ := hx
      change dist (g (wrap M (σB (f x) + _))) _ ≤ _
      rw [← h1, hσB' s hs]
      suffices h2 : g (wrap M (s + 2 * (q - p))) = wrap N s by
        rw [h2, dist_self]
        exact hε.le
      rcases le_total s N with h2 | h2
      · rw [hgf _ ⟨by linarith [hs.1], by linarith⟩, fold_high hpq.le (by linarith [hs.1]),
          add_sub_cancel_right]
      · rw [show s + 2 * (q - p) = s - N + M by rw [hM]; ring, wrap_add hM0.ne',
          hgf _ ⟨by linarith, by linarith [hs.2]⟩, fold_low hpq.le (by linarith [hs.2])]
        conv_rhs => rw [← sub_add_cancel s N, wrap_add hN0.ne']

end TopologyByExample.OpenProblems.Resolved.GoodMaps
