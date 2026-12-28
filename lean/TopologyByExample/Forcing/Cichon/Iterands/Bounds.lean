/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.Density
public import TopologyByExample.Forcing.Cichon.Preparation.Generic

/-!
# A Boolean name for the real added by a stem order

The generic filter reads a unique entry at every coordinate. Once it contains a
given guard, all subsequent entries satisfy the test against that guard. This
works in any larger algebra receiving a complete homomorphism and carrying
the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Stem

variable {B : Type u} {C : Type v} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
variable {i : Fin 4} {s : Set (RealName B)}
variable {e : CompleteLatticeHom B C} {f : Label i s → C}

theorem meets (hf : (step i s).Generic e f) {D : Label i s → Prop} (h : Label.Dense D) :
    (⨆ a, ⨆ _ : D a, f a) = ⊤ := by
  have h' := hf.dense (fun a => ⨆ _ : D a, ⊤) (by
    intro a
    simpa only [step, inf_iSup_eq, inf_top_eq] using h a)
  simpa only [map_iSup, map_top, inf_iSup_eq, inf_top_eq] using h'

theorem inf_le_of_common (hf : (step i s).Generic e f) {a b : Label i s} {v : C}
    (h : ∀ c : Label i s, c.Extends a → c.Extends b → f c ⊓ e (c.compare a) ≤ v) :
    f a ⊓ f b ≤ v := by
  refine (hf.directed a b).trans (iSup_le fun c => ?_)
  change f c ⊓ e (c.compare a ⊓ c.compare b) ≤ _
  by_cases hca : c.Extends a
  swap
  · rw [Label.compare_of_not_extends hca, bot_inf_eq, map_bot, inf_bot_eq]
    exact bot_le
  by_cases hcb : c.Extends b
  swap
  · rw [Label.compare_of_not_extends hcb, inf_bot_eq, map_bot, inf_bot_eq]
    exact bot_le
  rw [map_inf]
  exact (inf_le_inf_left _ inf_le_left).trans (h c hca hcb)

/-- Truth that the generic filter reads j at coordinate n. -/
def value (f : Label i s → C) (n j : ℕ) : C :=
  ⨆ a : Label i s, ⨆ _ : n < a.stem.length ∧ a.entry n = j, f a

theorem total (hf : (step i s).Generic e f) (n : ℕ) : (⨆ j, value f n j) = ⊤ := by
  apply top_unique
  rw [← meets hf (Label.dense_length i s n)]
  exact iSup₂_le fun a ha => le_iSup_of_le (a.entry n)
    (le_iSup₂_of_le a ⟨ha, rfl⟩ le_rfl)

theorem disjoint (hf : (step i s).Generic e f) (n : ℕ) :
    Pairwise fun j k => Disjoint (value f n j) (value f n k) := by
  intro j k hjk
  rw [disjoint_iff_inf_le]
  unfold value
  simp only [iSup_inf_eq]
  simp only [inf_iSup_eq]
  refine iSup₂_le fun a ha => iSup₂_le fun b hb => inf_le_of_common hf ?_
  intro c hca hcb
  exact (hjk (ha.2.symm.trans ((hca.entry_eq ha.1).trans
    ((hcb.entry_eq hb.1).symm.trans hb.2)))).elim

/-- The generic real. For localization it decodes to a slalom. -/
def read (hf : (step i s).Generic e f) : RealName C :=
  fun n => ⟨value f n, total hf n, disjoint hf n⟩

theorem guard_test (hf : (step i s).Generic e f) {a : Label i s} {x : s} (hx : x ∈ a.guards)
    {n : ℕ} (hn : a.stem.length ≤ n) :
    f a ≤ NatName.test (accepts i n) (mapReal e x.val n) (read hf n) := by
  rw [← inf_top_eq (f a), ← meets hf (Label.dense_length i s n), inf_iSup_eq]
  refine iSup_le fun b => ?_
  rw [inf_iSup_eq]
  refine iSup_le fun hb => inf_le_of_common hf ?_
  intro c _ hcb
  have hn' : n < c.stem.length := hb.trans_le hcb.1.length_le
  have h : f c ≤ (read hf n).val (c.entry n) := le_iSup₂_of_le c ⟨hn', rfl⟩ le_rfl
  refine (inf_le_inf h (OrderHomClass.mono e (Label.compare_le hn hn' hx))).trans ?_
  simp only [allowed, map_iSup, inf_iSup_eq]
  refine iSup₂_le fun k hk => le_iSup_of_le k (le_iSup₂_of_le (c.entry n) hk ?_)
  rw [mapReal_val, inf_comm]

theorem rel_eq (i : Fin 4) (hi : i ≠ 1) (x y : RealName C) :
    rel i x y = tailValue fun n => NatName.test (accepts i n) (x n) (y n) := by
  match i with
  | 0 | 2 | 3 => rfl
  | 1 => exact (hi rfl).elim

/-- Every name in the supplied family is bounded by the generic real. -/
theorem bounds (i : Fin 4) (s : Set (RealName B)) (hi : i ≠ 1) (e : CompleteLatticeHom B C)
    (f : Label i s → C) (hf : (step i s).Generic e f) :
    ∃ y : RealName C, ∀ x ∈ s, bound i (mapReal e x) y := by
  refine ⟨read hf, fun x hx => ?_⟩
  unfold bound
  rw [rel_eq i hi]
  apply top_unique
  rw [← meets hf (Label.dense_guard i ⟨x, hx⟩)]
  exact iSup₂_le fun a ha => le_iSup_of_le a.stem.length
    (le_iInf₂ fun _ hn => guard_test hf ha hn)

end TopologyByExample.Forcing.Preparation.Stem
