/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Loss

/-!
# Protecting a ladder promise at the height of a submodel

For an anchored promise still valid at a condition, thin the successful
rows to those with a uniform finite omission. Any later extension
respecting the resulting restriction keeps the promise valid. This is
the finite omission argument in §2 of *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}

/-- The empty support admits all ordinals, so there is a promise witnessing the parameters. -/
theorem coordinates : Coordinates T.scheme T.I := by
  refine ⟨T.ord, rfl, ?_⟩
  let f := ZFSet.sep (fun r ↦ ZFSet.pair ∅ r ∈ T.rules) T.scheme.rows
  have hr := T.rules_mem
  have hv : f ∈ V := sep_mem_of_definable (by zfdef) T.scheme.rows_mem
  have hu : ∅ ∈ T.supports := empty_mem_finSubsetsIn T.labels
  refine ⟨∅, hu, f, (mem_powersetIn T.scheme.rows_mem).mpr ⟨hv, ZFSet.sep_subset⟩,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun α ha ↦ ?_⟩
  have hb := isLimitOrdinal_aleph1In.2.2 _ ha
  obtain ⟨hz, h⟩ := T.rule hu hb (empty_mem_finSubsetsIn aleph1In_mem)
  exact ⟨_, hb, ZFSet.mem_insert _ _, _, hz, ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hz⟩, h⟩⟩

/-- If a promise still has unboundedly many rows, then unboundedly many of them
are protected by the same finite omission below δ. -/
theorem secure (hd : δ ∈ aleph1In V) (hp : p ∈ V) (ht : T.scheme.Test (T.scheme.promise u f a) p) :
    ∃ e ∈ b3FinSubsetsIn V δ, ∀ b, Avoid p b (T.ban u δ e) → T.scheme.Live f a b := by
  obtain ⟨hu, hf, ha, hl, live⟩ := T.scheme.promise_iff.mp ht
  let R (β e : ZFSet.{u}) := ∃ z ∈ T.scheme.sets, ZFSet.pair β z ∈ f ∧ Avoid a p z ∧
    ∃ y ∈ T.scheme.sets, T.IsBan u δ e y ∧ z ⊆ y
  have hr : Definable2 V R := by
    have hs := T.scheme.sets_mem
    have hf' := trans T.scheme.lists_mem hf
    have ha' := trans hs ha
    have hi := T.labels
    have ho : aleph1In V ∈ V := aleph1In_mem
    have hu' := trans T.scheme.supports hu
    have hg := T.mem
    have hδ := trans ho hd
    unfold R IsBan Has Avoid
    zfdef
  have supply : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧
      ∃ e ∈ b3FinSubsetsIn V δ, R β e := by
    intro α hα
    obtain ⟨γ, hγ, h₁, h₂⟩ : ∃ γ ∈ aleph1In V,
        (α = γ ∨ α ∈ γ) ∧ (δ = γ ∨ δ ∈ γ) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
          (isOrdinal_aleph1In.mem hd) with h | h | h
      · exact ⟨_, hd, .inr h, .inl rfl⟩
      · exact ⟨_, hd, .inl h, .inl rfl⟩
      exact ⟨_, hα, .inl rfl, .inr h⟩
    obtain ⟨β, hβ, hγβ, z, hz, hzf, hav⟩ := live γ hγ
    have step {x} (hx : x = γ ∨ x ∈ γ) : x ∈ β :=
      hx.elim (fun h ↦ h.symm ▸ hγβ) (fun h ↦
        (isOrdinal_aleph1In.mem hβ).isTransitive.mem_trans h hγβ)
    obtain ⟨c, hc, rfl⟩ := T.of_rule (hl _ hzf)
    obtain ⟨e, he, hsub⟩ := T.loss hu hd hβ (step h₂) hc
    have he' := fin_mono (trans aleph1In_mem hd) aleph1In_mem
      (isOrdinal_aleph1In.isTransitive _ hd) he
    exact ⟨β, hβ, step h₁, e, he, _, hz, hzf, hav, _, (T.rule hu hd he').1,
      (T.isBan_iff T.ban_subset).mpr rfl, hsub⟩
  obtain ⟨e, he, h⟩ := uniform_finite hd hr supply
  refine ⟨e, he, fun b hb α hα ↦ ?_⟩
  obtain ⟨β, hβ, hab, z, hz, hzf, hav, y, hy, hban, hsub⟩ := h α hα
  rw [(T.isBan_iff (T.scheme.mem_sets.mp hy).2).mp hban] at hsub
  exact ⟨β, hβ, hab, z, hz, hzf, fun t ht hc ↦ hav t (hb t ht (hsub hc)) hc⟩

/-- The restrictions used at a fixed height δ. -/
def masks (δ : ZFSet.{u}) := ZFSet.sep (fun z ↦ ∃ u ∈ T.supports,
    ∃ e ∈ b3FinSubsetsIn V δ, T.IsBan u δ e z) T.scheme.sets

/-- The family of restrictions belongs to the model. -/
theorem masks_mem (hd : δ ∈ aleph1In V) : T.masks δ ∈ V := by
  have hu := T.supports_mem
  have hi := T.labels
  have hg := T.mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hδ := trans ho hd
  have hf := b3FinSubsetsIn_mem hδ
  refine sep_mem_of_definable ?_ T.scheme.sets_mem
  unfold IsBan Has
  zfdef

/-- Every finite restriction occurs. -/
theorem mask (hd : δ ∈ aleph1In V) (hu : u ∈ T.supports) (he : e ∈ b3FinSubsetsIn V δ) :
    T.ban u δ e ∈ T.masks δ := by
  have he' := fin_mono (trans aleph1In_mem hd) aleph1In_mem
    (isOrdinal_aleph1In.isTransitive _ hd) he
  exact ZFSet.mem_sep.mpr ⟨(T.rule hu hd he').1, u, hu, e, he, (T.isBan_iff T.ban_subset).mpr rfl⟩

/-- Every restriction is given by finite data. -/
theorem of_mask (hz : z ∈ T.masks δ) :
    ∃ u ∈ T.supports, ∃ e ∈ b3FinSubsetsIn V δ, z = T.ban u δ e := by
  obtain ⟨hx, u, hu, e, he, h⟩ := ZFSet.mem_sep.mp hz
  exact ⟨u, hu, e, he, (T.isBan_iff (T.scheme.mem_sets.mp hx).2).mp h⟩

/-- Enlarging the support and finite omission forbids more entries. -/
theorem ban_mono (hu : u ⊆ v) (he : e ⊆ f) : T.ban u δ e ⊆ T.ban v δ f := by
  intro t ht
  obtain ⟨i, hi, x, hx, rfl, h, h'⟩ := T.of_ban ht
  exact T.mem_ban.mpr ⟨hi, hx, hu h, h'.imp_left (fun h ↦ he h)⟩

/-- The family is directed by union of supports and omissions. -/
theorem directed (hd : δ ∈ aleph1In V) : ∀ z ∈ T.masks δ, ∀ z' ∈ T.masks δ,
    ∃ y ∈ T.masks δ, z ⊆ y ∧ z' ⊆ y := by
  intro z hz z' hz'
  obtain ⟨u, hu, e, he, rfl⟩ := T.of_mask hz
  obtain ⟨v, hv, f, hf, rfl⟩ := T.of_mask hz'
  exact ⟨_, T.mask hd (fin_union T.labels hu hv) (fin_union (trans aleph1In_mem hd) he hf),
    T.ban_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    T.ban_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

end Ladder

end TopologyByExample.Forcing.ENS
