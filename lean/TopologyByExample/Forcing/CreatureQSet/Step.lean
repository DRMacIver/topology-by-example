/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Decide
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Steps of a fusion

A step from a condition `S` keeps the nodes up to some level, has big sets of labels from this level
on, and uses only right labels for finitely many given functions from this level on. We show that
steps into open dense sets are possible from all late levels, and that the intersection of a
sequence of steps is a condition.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y p q S S' a 𝒟 : ZFSet.{u}}
  {l n : ℕ}

/-- The condition `S'` is a step from `S` with the level `l`, the exponent `n` and the set `a` of
indices. -/
structure Step (D : Params M) (T Y S a : ZFSet.{u}) (n l : ℕ) (S' : ZFSet.{u}) : Prop where
  cond : D.IsCond T Y S'
  sub : S' ⊆ S
  low : ∀ t ∈ S, lh t ≤ l → t ∈ S'
  big : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n (nums (lab S' t))
  right : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → ∀ d ∈ nums (lab S' t), ∀ α ∈ a,
    D.Right Y α (lh t) d

/-- The definition of steps in the model. -/
def StepOn (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y S a n l S' : ZFSet.{u}) :
    Prop :=
  S' ∈ D.conds V T Y ∧ S' ⊆ S ∧ (∀ t ∈ S, dom t ⊆ l → t ∈ S') ∧
    ∀ t ∈ S', l ⊆ dom t → dom t ∈ T → ZFSet.pair (dom t) (ZFSet.pair n (lab S' t)) ∈ D.β ∧
      ∀ d ∈ lab S' t, ∀ α ∈ a, (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)

/-- The two descriptions of steps agree. -/
theorem stepOn_iff (hv : D.Valid V) (hMV : M ⊆ V) (hS : D.IsTree S) :
    D.StepOn V T Y S a (zfNat n) (zfNat l) S' ↔ S' ∈ V ∧ D.Step T Y S a n l S' := by
  have hsub {t : ZFSet.{u}} (hS' : S' ⊆ S) (ht : t ∈ S') : lab S' t ⊆ zfNat (D.N (lh t)) :=
    fun d hd ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
      exact zfNat_mem_iff.mpr (lt_of_lab (fun _ h ↦ hS.sub (hS' h)) ht hd)
  have hr {t : ZFSet.{u}} : (∀ d ∈ lab S' t, ∀ α ∈ a,
      (ZFSet.pair (ZFSet.pair α (zfNat (lh t))) d ∈ D.E ↔ α ∈ Y)) ↔
        ∀ d ∈ nums (lab S' t), ∀ α ∈ a, D.Right Y α (lh t) d := by
    refine ⟨fun h d hd ↦ h _ hd, fun h d hd ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    exact h k hd
  rw [StepOn, mem_conds_of_valid hMV hv]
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
theorem definable_stepOn (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) :
    DefinablePred V fun ρ ↦ D.StepOn V T Y (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hE := hMV D.E_mem
  have hβ := hMV D.β_mem
  have hC := D.conds_mem hMV hT hY
  unfold StepOn
  zfdef
  all_goals exact .lab (.var _) (.var _)

/-- Smaller conditions with the same nodes up to the level and big sets of labels are steps. -/
theorem Step.trans (h : D.Step T Y S a n l S') (hq : D.IsCond T Y q) (hqS : q ⊆ S')
    (hl : ∀ t ∈ S', lh t ≤ l → t ∈ q) {n' : ℕ}
    (hb : ∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n' (nums (lab q t))) :
    D.Step T Y S a n' l q where
  cond := hq
  sub := fun _ h' ↦ h.sub (hqS h')
  low := fun t ht hl' ↦ hl t (h.low t ht hl') hl'
  big := hb
  right := fun t ht hl' hjT d hd ↦
    h.right t (hqS ht) hl' hjT d (mem_nums_lab.mpr (hqS (mem_nums_lab.mp hd)))

/-- Steps are possible from all late levels. -/
theorem IsCond.exists_step (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (haV : a ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite)
    (n : ℕ) : ∃ l₀, ∀ l ≥ l₀, ∃ q ∈ V, D.Step T Y p a n l q := by
  obtain ⟨k, hk⟩ := hp.big_right ha haf (n + 1)
  refine ⟨k, fun l hl ↦ ?_⟩
  have hd : Definable2 V fun _ _ : ZFSet.{u} ↦ True := .of_iff
    (DefinablePred.mem_const (M := V) (empty_mem V) 0).not fun _ _ ↦
      iff_of_true (ZFSet.notMem_empty _) trivial
  obtain ⟨q, hqV, hq, hqp, hql, h⟩ := hp.exists_thin (l := l) (n₀ := n) (𝓗 := fun _ _ ↦ True)
    hv hMV hT hY hpV haV ha haf hd (fun t ht hl' ↦ hk t ht (by omega))
    (fun t _ _ _ O _ _ hne ↦ ⟨O, fun _ h ↦ h, hne, trivial⟩) fun t _ _ _ m _ O _ _ hb ↦
      ⟨O, fun _ h ↦ h, hb.mono (by omega), trivial⟩
  exact ⟨q, hqV, hq, hqp, hql, fun t ht hl' hjT ↦ ((h t ht hl').2 hjT).1,
    fun t ht hl' hjT ↦ ((h t ht hl').2 hjT).2⟩

/-- Steps into open dense sets are possible from all late levels. -/
theorem IsCond.exists_step_decide (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (haV : a ∈ V) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n : ℕ) : ∃ l₀, ∀ l ≥ l₀, ∀ 𝒟, D.OpenDense V T Y 𝒟 →
      ∃ q ∈ V, D.Step T Y p a n l q ∧ ∃ L ≥ l, ∀ v ∈ q, lh v = L → subtreeAt q v ∈ 𝒟 := by
  obtain ⟨l₀, h⟩ := hp.exists_step hv hMV hT hY hpV haV ha haf (n + 1)
  refine ⟨l₀, fun l hl 𝒟 h𝒟 ↦ ?_⟩
  obtain ⟨r, hrV, hr⟩ := h l hl
  obtain ⟨q, hqV, hq, hqr, hql, hqb, hf⟩ := hr.cond.exists_decide hv hMV hT hY hrV h𝒟 hr.big
  exact ⟨q, hqV, hr.trans hq hqr hql hqb, hf⟩

/-- A step in which every prescribed function still has a right label at each
node. Different functions may have different witnesses. -/
structure Layer (D : Params M) (T Y S a : ZFSet.{u}) (n l : ℕ) (S' : ZFSet.{u}) : Prop
    extends D.Step T Y S ∅ n l S' where
  offers : ∀ t ∈ S', l ≤ lh t → zfNat (lh t) ∈ T → ∀ α ∈ a, ∃ d ∈ nums (lab S' t),
    D.Right Y α (lh t) d

/-- Usual steps give layers, since every node has a successor. -/
theorem Step.layer (h : D.Step T Y S a n l S') : D.Layer T Y S a n l S' := by
  refine ⟨{ h with right := fun _ _ _ _ _ _ α hα ↦ (ZFSet.notMem_empty α hα).elim },
    fun t ht hl hT α hα ↦ ?_⟩
  obtain ⟨d, hd⟩ := h.cond.next t ht
  exact ⟨d, mem_nums_lab.mpr hd, h.right t ht hl hT _ (mem_nums_lab.mpr hd) α hα⟩

/-- Layers are given by a formula of the model. -/
def LayerOn (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y S a n l S' : ZFSet.{u}) :
    Prop :=
  D.StepOn V T Y S ∅ n l S' ∧ ∀ t ∈ S', l ⊆ dom t → dom t ∈ T →
    ∀ α ∈ a, ∃ d ∈ lab S' t, ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y

theorem layerOn_iff (hv : D.Valid V) (hMV : M ⊆ V) (hS : D.IsTree S) :
    D.LayerOn V T Y S a (zfNat n) (zfNat l) S' ↔ S' ∈ V ∧ D.Layer T Y S a n l S' := by
  rw [LayerOn, stepOn_iff hv hMV hS]
  constructor
  · rintro ⟨⟨hV, h⟩, ho⟩
    refine ⟨hV, h, fun t ht hl hT α hα ↦ ?_⟩
    have h' := ho t ht
    rw [dom_eq (h.cond.tree.seq ht), zfNat_subset_iff] at h'
    obtain ⟨d, hd, hright⟩ := h' hl hT α hα
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    exact ⟨k, hd, hright⟩
  · rintro ⟨hV, h⟩
    refine ⟨⟨hV, h.toStep⟩, fun t ht ↦ ?_⟩
    rw [dom_eq (h.cond.tree.seq ht), zfNat_subset_iff]
    intro hl hT α hα
    obtain ⟨d, hd, hright⟩ := h.offers t ht hl hT α hα
    exact ⟨_, hd, hright⟩

theorem definable_layerOn (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) :
    DefinablePred V fun ρ ↦ D.LayerOn V T Y (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h0 := empty_mem V
  have hE := hMV D.E_mem
  have hβ := hMV D.β_mem
  have hC := D.conds_mem hMV hT hY
  unfold LayerOn StepOn
  zfdef
  all_goals exact .lab (.var _) (.var _)

/-- **Limits of fusions.** The intersection of a sequence of steps is a condition, if the functions
with large index are not fixed by the steps. -/
theorem isCond_of_layers {𝒯 : ℕ → ZFSet.{u}} {ℓ : ℕ → ℕ} {b : ℕ → ZFSet.{u}} {δ : ZFSet.{u}}
    (h0 : D.IsCond T Y (𝒯 0)) (hℓ : StrictMono ℓ)
    (hs : ∀ n, D.Layer T Y (𝒯 n) (b n) n (ℓ (n + 1)) (𝒯 (n + 1)))
    (hb : ∀ α ∈ δ, ∃ i, ∀ n ≥ i, α ∈ b n)
    (hδ : ∀ α ∈ aleph1In M, α ∉ δ → ∃ i, ∀ n ≥ i, ∀ t ∈ 𝒯 (n + 1), ℓ (n + 1) ≤ lh t →
      zfNat (lh t) ∈ T → ¬D.Fixes α (lh t) (nums (lab (𝒯 (n + 1)) t)))
    (hq : ∀ t, t ∈ q ↔ ∀ n, t ∈ 𝒯 n) :
    D.IsCond T Y q ∧ ∀ n, ∀ t ∈ 𝒯 n, lh t ≤ ℓ (n + 1) → t ∈ q := by
  have hc : ∀ n, D.IsCond T Y (𝒯 n)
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
    fun n ↦ ?_, fun α hα ↦ ?_⟩, fun n t ↦ hlow⟩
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
      · refine (hb α hαδ).imp fun i hi n hn t ht hl hjT ↦ ?_
        exact (hs n).offers t ht hl hjT α (hi n hn)
      · exact (hδ α hα hαδ).imp fun i hi n hn t ht hl hjT ↦
          exists_right_of_not_fixes (hi n hn t ht hl hjT)
    obtain ⟨i, hi⟩ := hfin
    refine ⟨ℓ (i + 1), fun t ht hl hjT ↦ ?_⟩
    obtain ⟨k, hk, hl1, hl2⟩ := hblock hl
    obtain ⟨d, hd, hr⟩ := hi k hk t (hqT _ ht) hl1 hjT
    exact ⟨d, mem_nums_lab.mp (hlab ht hl2 ▸ hd), hr⟩

/-- Limits of fusions with all successors right for the prescribed functions. -/
theorem isCond_of_steps {𝒯 : ℕ → ZFSet.{u}} {ℓ : ℕ → ℕ} {b : ℕ → ZFSet.{u}} {δ : ZFSet.{u}}
    (h0 : D.IsCond T Y (𝒯 0)) (hℓ : StrictMono ℓ)
    (hs : ∀ n, D.Step T Y (𝒯 n) (b n) n (ℓ (n + 1)) (𝒯 (n + 1)))
    (hb : ∀ α ∈ δ, ∃ i, ∀ n ≥ i, α ∈ b n)
    (hδ : ∀ α ∈ aleph1In M, α ∉ δ → ∃ i, ∀ n ≥ i, ∀ t ∈ 𝒯 (n + 1), ℓ (n + 1) ≤ lh t →
      zfNat (lh t) ∈ T → ¬D.Fixes α (lh t) (nums (lab (𝒯 (n + 1)) t)))
    (hq : ∀ t, t ∈ q ↔ ∀ n, t ∈ 𝒯 n) :
    D.IsCond T Y q ∧ ∀ n, ∀ t ∈ 𝒯 n, lh t ≤ ℓ (n + 1) → t ∈ q := by
  exact isCond_of_layers h0 hℓ (fun n ↦ (hs n).layer) hb hδ hq

end Params

end TopologyByExample.Forcing.CreatureQSet
