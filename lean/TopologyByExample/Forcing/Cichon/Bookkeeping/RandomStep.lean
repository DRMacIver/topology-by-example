/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Coin
public import TopologyByExample.Forcing.Cichon.Preparation.Generic
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A small forcing to avoid null sets

A condition specifies a clopen and promises to avoid the tails of finitely
many null codes. The sum of the tail estimates must leave three quarters of
the clopen untouched. When moving the threshold to the right the strengthening
must exclude the intervening pieces from its clopen. Only this last test
involves names over the preceding forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal TopologicalSpace Set MeasureTheory

namespace TopologyByExample.Forcing.Preparation.Random

variable {B : Type u} [CompleteBooleanAlgebra B] {s : Set (RealName B)}

/-- A clopen together with finitely many tails to avoid. -/
@[ext]
structure Label (s : Set (RealName B)) where
  /-- Candidate values of the new real. -/
  base : Set Bits
  /-- Only countably many choices of base are needed. -/
  clopen : IsClopen base
  /-- Null codes to be avoided. -/
  side : Finset s
  /-- Start of the tail of each of the codes. -/
  start : ℕ
  /-- The base has positive measure. -/
  pos : 0 < μ.real base
  /-- The cost of the tails is at most a quarter of the base measure. -/
  budget : 4 * (side.card : ℝ) * cost start ≤ μ.real base

instance : Zero (Label s) :=
  ⟨⟨univ, isClopen_univ, ∅, 0, measureReal_univ_pos, by simp⟩⟩

theorem Label.nonempty (p : Label s) : p.base.Nonempty := by
  by_contra he
  have h := p.pos
  rw [not_nonempty_iff_eq_empty.mp he, measureReal_empty] at h
  exact lt_irrefl _ h

/-- The countability of the clopens of Cantor space. -/
theorem countable_bases : Countable (Clopens Bits) :=
  Clopens.countable_iff_secondCountable.mpr inferInstance

/-- This step uses at most as many labels as there are codes, or countably
many when there are only finitely many codes. -/
theorem mk_label_le (s : Set (RealName B)) : #(Label s) ≤ max ℵ₀ #s := by
  let _ := countable_bases
  let f : Label s → Finset s × (Clopens Bits × ℕ) := fun p ↦
    (p.side, ⟨p.base, p.clopen⟩, p.start)
  have hi : Function.Injective f := by
    intro p q h
    apply Label.ext
    · exact congrArg (fun x ↦ x.2.1.carrier) h
    · exact congrArg Prod.fst h
    · exact congrArg (fun x ↦ x.2.2) h
  apply (mk_le_of_injective hi).trans
  rw [mk_prod, lift_uzero]
  apply mul_le_of_le (le_max_left _ _)
  · cases finite_or_infinite s with
    | inl h => exact mk_le_aleph0.trans (le_max_left _ _)
    | inr h => exact (mk_finset_of_infinite s).le.trans (le_max_right _ _)
  · exact (lift_le_aleph0.mpr mk_le_aleph0).trans (le_max_left _ _)

/-- On Boolean value b, p strengthens q. In the interval between the two
thresholds no surviving real can belong to a clopen marked for removal. -/
structure Extends (p q : Label s) (b : B) : Prop where
  /-- Shrink the base. -/
  base : p.base ⊆ q.base
  /-- Keep all existing promises. -/
  side : q.side ⊆ p.side
  /-- Thresholds can only increase. -/
  start : q.start ≤ p.start
  /-- Discharge each promise up to the new threshold. -/
  misses : ∀ x ∈ q.side, ∀ n, q.start ≤ n → n < p.start →
    ∀ k, (p.base ∩ region (piece n k).val).Nonempty → Disjoint b ((x.val n).val k)

variable {p q r : Label s} {b c : B}

theorem Extends.trans (hp : Extends p q b) (hq : Extends q r c) : Extends p r (b ⊓ c) := by
  refine ⟨hp.base.trans hq.base, hq.side.trans hp.side, hq.start.trans hp.start, ?_⟩
  intro x hx n hl hu k hk
  rcases lt_or_ge n q.start with hn | hn
  · have hk' := hk.mono (inter_subset_inter hp.base Subset.rfl)
    exact (hq.misses x hx n hl hn k hk').mono_left inf_le_right
  · exact (hp.misses x (hq.side hx) n hn hu k hk).mono_left inf_le_left

/-- Random step for the chosen family of null codes. -/
def step (s : Set (RealName B)) : Step (Label s) B where
  rel p q := ⨆ b, ⨆ _ : Extends p q b, b
  refl p := top_unique (le_iSup₂_of_le ⊤
    ⟨Subset.rfl, Finset.Subset.refl _, le_rfl, fun _ _ _ h h' ↦ (h.not_gt h').elim⟩ le_rfl)
  trans p q r := by
    simp only [iSup_inf_eq]
    simp only [inf_iSup_eq]
    exact iSup₂_le fun _ h ↦ iSup₂_le fun _ h' ↦ le_iSup₂_of_le _ (h.trans h') le_rfl
  weakest p := top_unique (le_iSup₂_of_le ⊤
    ⟨subset_univ _, Finset.empty_subset _, Nat.zero_le _,
      fun _ hx ↦ (Finset.notMem_empty _ hx).elim⟩
    le_rfl)

theorem Extends.le_rel (h : Extends p q b) : b ≤ (step s).rel p q :=
  le_iSup₂_of_le b h le_rfl

/-- Comparisons at any nonzero Boolean value enforce the syntactic restrictions. -/
theorem extends_of_rel (h : (step s).rel p q ≠ ⊥) : Extends p q ((step s).rel p q) := by
  have hex : ∃ b, Extends p q b := by
    by_contra! hn
    apply h
    exact bot_unique (iSup₂_le fun b hb ↦ (hn b hb).elim)
  obtain ⟨b, hb⟩ := hex
  refine ⟨hb.base, hb.side, hb.start, ?_⟩
  intro x hx n hl hu k hk
  exact iSup_disjoint_iff.mpr fun _ ↦ iSup_disjoint_iff.mpr fun hc ↦ hc.misses x hx n hl hu k hk

end TopologyByExample.Forcing.Preparation.Random
