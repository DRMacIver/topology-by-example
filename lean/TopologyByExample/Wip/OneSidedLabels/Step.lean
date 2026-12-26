/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.OneSidedLabels.Decide
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Steps of a fusion of one-sided conditions

A step from a condition `S` keeps the nodes up to some level, has big sets of labels from this level
on, and has right labels from this level on for finitely many given functions with index in `Y`.
Nothing is required for the other functions: the levels in a fusion are chosen so late that the
branches of `S` meet right labels for them below the next level. We show that steps into open dense
sets are possible from all late levels, and that the intersection of a sequence of steps is a
condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y p q S S' a 𝒟 : ZFSet.{u}}
  {l n : ℕ} {κ : ℕ → ℕ}

/-- The condition `S'` is a step from `S` with the level `l`, the exponent `n` and the set `a` of
indices. -/
structure OneStep (D : Params M) (T Y S a : ZFSet.{u}) (n l : ℕ) (S' : ZFSet.{u}) : Prop where
  cond : D.OneSided T Y S'
  sub : S' ⊆ S
  low : ∀ t ∈ S, lh t ≤ l → t ∈ S'
  big : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n (nums (lab S' t))
  right : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → ∀ α ∈ a, α ∈ Y →
    ∃ d ∈ nums (lab S' t), D.Right Y α (lh t) d

/-- The definition of steps in the model. -/
def OneStepOn (D : Params M) (κ : ℕ → ℕ) (V : Set ZFSet.{u}) [TransitiveModel V]
    (T Y S a n l S' : ZFSet.{u}) :
    Prop :=
  S' ∈ D.oneConds κ V T Y ∧ S' ⊆ S ∧ (∀ t ∈ S, dom t ⊆ l → t ∈ S') ∧
    ∀ t ∈ S', l ⊆ dom t → dom t ∈ T → ZFSet.pair (dom t) (ZFSet.pair n (lab S' t)) ∈ D.β ∧
      ∀ α ∈ a, α ∈ Y → ∃ d ∈ lab S' t, (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)

/-- The two descriptions of steps agree. -/
theorem oneStepOn_iff (hv : D.OneValid κ V) (hMV : M ⊆ V) (hS : D.IsTree S) :
    D.OneStepOn κ V T Y S a (zfNat n) (zfNat l) S' ↔ S' ∈ V ∧ D.OneStep T Y S a n l S' := by
  have hsub {t : ZFSet.{u}} (hS' : S' ⊆ S) (ht : t ∈ S') : lab S' t ⊆ zfNat (D.N (lh t)) :=
    fun d hd ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
      exact zfNat_mem_iff.mpr (lt_of_lab (fun _ h ↦ hS.sub (hS' h)) ht hd)
  have hr {t : ZFSet.{u}} : (∀ α ∈ a, α ∈ Y → ∃ d ∈ lab S' t,
      (ZFSet.pair (ZFSet.pair α (zfNat (lh t))) d ∈ D.E ↔ α ∈ Y)) ↔
        ∀ α ∈ a, α ∈ Y → ∃ d ∈ nums (lab S' t), D.Right Y α (lh t) d := by
    refine forall₂_congr fun α _ ↦ imp_congr_right fun _ ↦ ⟨fun ⟨d, hd, h⟩ ↦ ?_,
      fun ⟨d, hd, h⟩ ↦ ⟨_, hd, h⟩⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    exact ⟨k, hd, h⟩
  rw [OneStepOn, mem_oneConds_of_valid hMV hv]
  constructor
  · rintro ⟨⟨hV, hc⟩, h1, h2, h3⟩
    have h (t) (ht : t ∈ S') (hl : l ≤ lh t) (hjT : zfNat (lh t) ∈ T) := h3 t ht
      (dom_eq (hS.seq (h1 ht)) ▸ zfNat_subset_iff.mpr hl) (dom_eq (hS.seq (h1 ht)) ▸ hjT)
    refine ⟨hV, hc, h1, fun t ht hl ↦ h2 t ht (dom_eq (hS.seq ht) ▸ zfNat_subset_iff.mpr hl),
      fun t ht hl hjT ↦ ?_, fun t ht hl hjT ↦ ?_⟩
    · have := (h t ht hl hjT).1
      rw [dom_eq (hS.seq (h1 ht))] at this
      exact ((D.mem_β _ _ _).mp this).2
    · have := (h t ht hl hjT).2
      rw [dom_eq (hS.seq (h1 ht))] at this
      exact hr.mp this
  · rintro ⟨hV, hc, h1, h2, h3, h4⟩
    refine ⟨⟨hV, hc⟩, h1, fun t ht hl ↦ h2 t ht ?_, fun t ht hl hjT ↦ ?_⟩
    · rwa [dom_eq (hS.seq ht), zfNat_subset_iff] at hl
    · rw [dom_eq (hS.seq (h1 ht))] at hl hjT ⊢
      rw [zfNat_subset_iff] at hl
      exact ⟨(D.mem_β _ _ _).mpr ⟨hsub h1 ht, h3 t ht hl hjT⟩, hr.mpr (h4 t ht hl hjT)⟩

/-- Steps are definable. -/
theorem definable_oneStepOn (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) :
    DefinablePred V fun ρ ↦ D.OneStepOn κ V T Y (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hE := hMV D.E_mem
  have hβ := hMV D.β_mem
  have hC := D.oneConds_mem (κ := κ) hMV hT hY
  unfold OneStepOn
  zfdef
  all_goals exact .lab (.var _) (.var _)

/-- If a step uses only allowed labels, then its labels are right for the given functions. -/
theorem OneStep.right_of_allowed (h : D.OneStep T Y S a n l S')
    (hal : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → ∀ d ∈ nums (lab S' t), ∀ α ∈ a,
      D.Allowed Y α (lh t) (nums (lab S t)) d) {t α : ZFSet.{u}} (ht : t ∈ S') (hl : l ≤ lh t)
    (hjT : zfNat (lh t) ∈ T) (hα : α ∈ a) (hαY : α ∈ Y) {d : ℕ} (hd : d ∈ nums (lab S' t)) :
    D.Right Y α (lh t) d := by
  obtain ⟨d', hd', hr⟩ := h.right t ht hl hjT α hα hαY
  exact hal t ht hl hjT d hd α hα ⟨d', mem_nums_lab.mpr (h.sub (mem_nums_lab.mp hd')), hr⟩

/-- Smaller conditions with the same nodes up to the level and big sets of labels are steps. -/
theorem OneStep.trans (h : D.OneStep T Y S a n l S')
    (hal : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → ∀ d ∈ nums (lab S' t), ∀ α ∈ a,
      D.Allowed Y α (lh t) (nums (lab S t)) d) (hq : D.OneSided T Y q) (hqS : q ⊆ S')
    (hl : ∀ t ∈ S', lh t ≤ l → t ∈ q) {n' : ℕ}
    (hb : ∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n' (nums (lab q t))) :
    D.OneStep T Y S a n' l q where
  cond := hq
  sub := fun _ h' ↦ h.sub (hqS h')
  low := fun t ht hl' ↦ hl t (h.low t ht hl') hl'
  big := hb
  right := fun t ht hl' hjT α hα hαY ↦ by
    obtain ⟨d, hd⟩ := hq.next t ht
    exact ⟨d, mem_nums_lab.mpr hd, h.right_of_allowed hal (hqS ht) hl' hjT hα hαY
      (mem_nums_lab.mpr (hqS hd))⟩

/-- Right labels for finitely many functions with index in `Y` exist from a common level on. -/
theorem OneSided.exists_inside (hp : D.OneSided T Y p) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) : ∃ k, ∀ α ∈ a, α ∈ Y → ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
      ∃ d ∈ nums (lab p t), D.Right Y α (lh t) d := by
  classical
  obtain ⟨B, hB⟩ := haf.exists_finset_coe
  have hBa {α : ZFSet.{u}} : α ∈ B ↔ α ∈ a := by rw [← Finset.mem_coe, hB]; rfl
  have h (α : ZFSet.{u}) : ∃ k, α ∈ a → α ∈ Y → ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
      ∃ d ∈ nums (lab p t), D.Right Y α (lh t) d := by
    by_cases hα : α ∈ a ∧ α ∈ Y
    · obtain ⟨k, hk⟩ := hp.inside α (ha hα.1) hα.2
      exact ⟨k, fun _ _ t ht hl hT ↦
        (hk t ht hl hT).imp fun d hd ↦ ⟨mem_nums_lab.mpr hd.1, hd.2⟩⟩
    · exact ⟨0, fun h1 h2 ↦ (hα ⟨h1, h2⟩).elim⟩
  choose k hk using h
  exact ⟨B.sup k, fun α hα hαY t ht hl ↦
    hk α hα hαY t ht ((Finset.le_sup (hBa.mpr hα)).trans hl)⟩

/-- Steps are possible from all late levels. -/
theorem OneSided.exists_step (hp : D.OneSided T Y p) (hv : D.OneValid κ V) (hMV : M ⊆ V)
    (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (haV : a ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite)
    (n : ℕ) : ∃ l₀, ∀ l ≥ l₀, ∃ q ∈ V, D.OneStep T Y p a n l q ∧ ∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈
      T →
      ∀ d ∈ nums (lab q t), ∀ α ∈ a, D.Allowed Y α (lh t) (nums (lab p t)) d := by
  obtain ⟨k, hk⟩ := hp.big_right ha haf (n + 1)
  obtain ⟨k₂, hk₂⟩ := hp.exists_inside (T := T) ha haf
  refine ⟨max k k₂, fun l hl ↦ ?_⟩
  have hd : Definable2 V fun _ _ : ZFSet.{u} ↦ True := .of_iff
    (DefinablePred.mem_const (M := V) (empty_mem V) 0).not fun _ _ ↦
      iff_of_true (ZFSet.notMem_empty _) trivial
  obtain ⟨q, hqV, hq, hqp, hql, h⟩ := hp.exists_thin (l := l) (n₀ := n) (𝓗 := fun _ _ ↦ True)
    hv hMV hT hY hpV haV ha haf hd (fun t ht hl' ↦ hk t ht (by omega))
    (fun t _ _ _ O _ _ hne ↦ ⟨O, fun _ h ↦ h, hne, trivial⟩) fun t _ _ _ m _ O _ _ hb ↦
      ⟨O, fun _ h ↦ h, hb.mono (by omega), trivial⟩
  refine ⟨q, hqV, ⟨hq, hqp, hql, fun t ht hl' hjT ↦ ((h t ht hl').2 hjT).1,
    fun t ht hl' hjT α hα hαY ↦ ?_⟩, fun t ht hl' hjT ↦ ((h t ht hl').2 hjT).2⟩
  obtain ⟨d, hd⟩ := hq.next t ht
  exact ⟨d, mem_nums_lab.mpr hd, ((h t ht hl').2 hjT).2 d (mem_nums_lab.mpr hd) α hα
    (hk₂ α hα hαY t (hqp ht) (by omega) hjT)⟩

/-- Steps into open dense sets are possible from all late levels. -/
theorem OneSided.exists_step_decide (hp : D.OneSided T Y p) (hv : D.OneValid κ V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (haV : a ∈ V) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n : ℕ) : ∃ l₀, ∀ l ≥ l₀, ∀ 𝒟, D.OneOpenDense V T Y 𝒟 →
      ∃ q ∈ V, D.OneStep T Y p a n l q ∧ ∃ L ≥ l, ∀ v ∈ q, lh v = L → cone q v ∈ 𝒟 := by
  obtain ⟨l₀, h⟩ := hp.exists_step hv hMV hT hY hpV haV ha haf (n + 1)
  refine ⟨l₀, fun l hl 𝒟 h𝒟 ↦ ?_⟩
  obtain ⟨r, hrV, hr, hal⟩ := h l hl
  obtain ⟨q, hqV, hq, hqr, hql, hqb, hf⟩ := hr.cond.exists_decide hv hMV hT hY hrV h𝒟 hr.big
  exact ⟨q, hqV, hr.trans hal hq hqr hql hqb, hf⟩

/-- **Limits of fusions.** The intersection of a sequence of steps is a condition, if the functions
with large index are not fixed by the steps. -/
theorem oneSided_of_steps {𝒯 : ℕ → ZFSet.{u}} {ℓ : ℕ → ℕ} {b : ℕ → ZFSet.{u}} {δ : ZFSet.{u}}
    (h0 : D.OneSided T Y (𝒯 0)) (hℓ : StrictMono ℓ)
    (hs : ∀ n, D.OneStep T Y (𝒯 n) (b n) n (ℓ (n + 1)) (𝒯 (n + 1)))
    (hout : Unbounded T → ∀ n, ∀ α ∈ b n, α ∉ Y → D.Meets T Y (𝒯 n) α (ℓ n) (ℓ (n + 1)))
    (hb : ∀ α ∈ δ, ∃ i, ∀ n ≥ i, α ∈ b n)
    (hδ : ∀ α ∈ aleph1In M, α ∉ δ → ∃ i, ∀ n ≥ i, ∀ t ∈ 𝒯 (n + 1), ℓ (n + 1) ≤ lh t →
      zfNat (lh t) ∈ T → ¬D.Fixes α (lh t) (nums (lab (𝒯 (n + 1)) t)))
    (hq : ∀ t, t ∈ q ↔ ∀ n, t ∈ 𝒯 n) :
    D.OneSided T Y q ∧ ∀ n, ∀ t ∈ 𝒯 n, lh t ≤ ℓ (n + 1) → t ∈ q := by
  have hc : ∀ n, D.OneSided T Y (𝒯 n)
    | 0 => h0
    | n + 1 => (hs n).cond
  have hanti {n k : ℕ} (h : n ≤ k) : 𝒯 k ⊆ 𝒯 n := by
    induction k, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ k _ ih => exact fun _ h ↦ ih ((hs k).sub h)
  have hlow {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ 𝒯 n) (hl : lh t ≤ ℓ (n + 1)) : t ∈ q := by
    refine (hq t).mpr fun k ↦ ?_
    rcases le_total k n with hk | hk
    · exact hanti hk ht
    · induction k, hk using Nat.le_induction with
      | base => exact ht
      | succ k hk ih =>
        exact (hs k).low t ih (hl.trans (hℓ.monotone (by omega)))
  have hqT (n : ℕ) : q ⊆ 𝒯 n := fun t ht ↦ (hq t).mp ht n
  have hlab {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ q) (hl : lh t < ℓ (n + 1)) :
      nums (lab q t) = nums (lab (𝒯 n) t) := Set.ext fun d ↦ by
    rw [mem_nums_lab, mem_nums_lab]
    refine ⟨fun h ↦ hqT n h, fun h ↦ hlow h ?_⟩
    rw [lh_snoc ((hc 0).tree.seq (hqT 0 ht))]
    exact hl
  have hblock {i : ℕ} {t : ZFSet.{u}} (hl : ℓ (i + 1) ≤ lh t) :
      ∃ n ≥ i, ℓ (n + 1) ≤ lh t ∧ lh t < ℓ (n + 1 + 1) := by
    obtain ⟨n, hn, hn'⟩ := exists_block hℓ ((hℓ.monotone (Nat.zero_le _)).trans hl)
    have := block_le hℓ hl hn'
    exact ⟨n - 1, by omega, by rwa [Nat.sub_add_cancel (by omega)],
      by rwa [Nat.sub_add_cancel (by omega)]⟩
  refine ⟨⟨fun t ht ↦ (hc 0).sub (hqT 0 ht), (hq _).mpr fun n ↦ (hc n).ne,
    fun t ht s hsS hst ↦ (hq s).mpr fun n ↦ (hc n).down t (hqT n ht) s hsS hst, fun t ht ↦ ?_,
    fun n ↦ ?_, fun α hα hαY ↦ ?_, fun hTu α hα hαY m ↦ ?_⟩, fun n t ↦ hlow⟩
  · have hl : lh t + 1 ≤ ℓ (lh t + 1) := hℓ.le_apply
    obtain ⟨d, hd⟩ := (hc (lh t)).next t (hqT _ ht)
    exact ⟨d, hlow hd (by rw [lh_snoc ((hc 0).tree.seq (hqT 0 ht))]; exact hl)⟩
  · refine ⟨ℓ (n + 1), fun t ht hl hjT ↦ ?_⟩
    obtain ⟨k, hk, hl1, hl2⟩ := hblock hl
    rw [hlab ht hl2]
    exact ((hs k).big t (hqT _ ht) hl1 hjT).mono hk
  · have hfin : ∃ i, ∀ n ≥ i, ∀ t ∈ 𝒯 (n + 1), ℓ (n + 1) ≤ lh t → zfNat (lh t) ∈ T →
        ∃ d ∈ nums (lab (𝒯 (n + 1)) t), D.Right Y α (lh t) d := by
      by_cases hαδ : α ∈ δ
      · exact (hb α hαδ).imp fun i hi n hn t ht hl hjT ↦
          (hs n).right t ht hl hjT α (hi n hn) hαY
      · exact (hδ α hα hαδ).imp fun i hi n hn t ht hl hjT ↦
          exists_right_of_not_fixes (hi n hn t ht hl hjT)
    obtain ⟨i, hi⟩ := hfin
    refine ⟨ℓ (i + 1), fun t ht hl hjT ↦ ?_⟩
    obtain ⟨k, hk, hl1, hl2⟩ := hblock hl
    obtain ⟨d, hd, hr⟩ := hi k hk t (hqT _ ht) hl1 hjT
    exact ⟨d, mem_nums_lab.mp (hlab ht hl2 ▸ hd), hr⟩
  · by_cases hαδ : α ∈ δ
    · -- The nodes with right labels lie in one block of levels.
      obtain ⟨i, hi⟩ := hb α hαδ
      let n := max i m
      refine ⟨ℓ (n + 1), fun t ht htl ↦ ?_⟩
      obtain ⟨s, hsT, hst, h1, h2, h3, d, hd, hr⟩ :=
        hout hTu n α (hi n (le_max_left _ _)) hαY t (hqT n ht) htl
      have hsq := hlow hsT h2.le
      refine ⟨s, hsq, hst, ((le_max_right i m).trans hℓ.le_apply).trans h1, h2, h3, d,
        mem_nums_lab.mp ?_, hr⟩
      rw [hlab hsq h2]
      exact mem_nums_lab.mpr hd
    · -- Late nodes have right labels.
      obtain ⟨i, hi⟩ := hδ α hα hαδ
      obtain ⟨j, hj, hjT⟩ := hTu (max m (ℓ (i + 1)))
      refine ⟨j + 1, fun t ht htl ↦ ?_⟩
      have htS := (hc 0).tree.seq (hqT 0 ht)
      obtain ⟨s, hsS, hst, hsl⟩ := exists_cut (n := j) htS (by omega)
      have hsq : s ∈ q := (hq s).mpr fun n ↦ (hc n).down t (hqT n ht) s hsS hst
      obtain ⟨k, hk, hl1, hl2⟩ := hblock (i := i) (t := s) (by omega)
      obtain ⟨d, hd, hr⟩ := exists_right_of_not_fixes (Y := Y)
        (hi k hk s (hqT _ hsq) hl1 (hsl ▸ hjT))
      exact ⟨s, hsq, hst, by omega, by omega, hsl ▸ hjT, d,
        mem_nums_lab.mp (hlab hsq hl2 ▸ hd), hr⟩

end Params

end TopologyByExample.Forcing.CreatureQSet
