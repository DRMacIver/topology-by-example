/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Vertices

/-!
# Replacing a distinguished vertex by a constant

One countable set suffices for all finite lists of obstructions to a proposed
set of decisions. The replacement may be required to avoid any finitely many
additional vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}
variable {V : Set ZFSet.{u}} {X D C a b t z w p q d v : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Frame

variable (F : Frame V S X B)

/-- A distinguished free vertex of a configuration. -/
def Last (D a t y : ZFSet.{u}) : Prop :=
  y ∈ F.vars D a t ∧ ∀ x ∈ F.vars D a t, F.le x y

/-- The distinguished free vertex, when there is one, is unique. -/
theorem Last.unique {F : Frame V S X B} (h : F.Last D a t x) (h' : F.Last D a t y) : x = y :=
  F.antisymm h.1.2.1 h'.1.2.1 (h'.2 _ h.1) (h.2 _ h'.1)

/-- Nonempty supports have a last free vertex. -/
theorem exists_last (ht : t ∈ S) (hn : (F.vars D a t).Nonempty) :
    ∃ y, F.Last D a t y :=
  F.greatest _ (F.vars_finite ht) hn fun _ hy ↦ hy.2.1

/-- After replacement the new variables are among the original ones other than `y`. -/
theorem vars_swap (hD : Constants V X B D) (hy : y ∈ X) (hd : d ∈ D)
    (ht : t ∈ S) (hdt : d ∉ F.supp t) :
    F.vars D a (F.swap y d t) ⊆ F.vars D a t \ {y} := by
  intro x hx
  rcases F.replace hy (hD.sub hd) ht hdt hx.1 with he | hm
  · exact (hx.2.2.1 ((show x = d from he).symm ▸ hd)).elim
  exact ⟨⟨hm.1, hx.2⟩, hm.2⟩

/-- Reducing the number of variables after replacing an active vertex. -/
theorem level_swap {m : ℕ} (hD : Constants V X B D) (hy : y ∈ F.vars D a t) (hd : d ∈ D)
    (ht : t ∈ S) (hdt : d ∉ F.supp t) (hl : F.Level D (m + 1) a t) :
    F.Level D m a (F.swap y d t) := by
  refine le_trans (Set.ncard_le_ncard (F.vars_swap hD hy.2.1 hd ht hdt)
    ((F.vars_finite ht).sdiff)) ?_
  rw [Set.ncard_sdiff_singleton_of_mem hy]
  exact Nat.sub_le_iff_le_add.mpr hl

/-- Testing the free variables. -/
theorem vars_ternary (hD : Constants V X B D) :
    Ternary S B (fun a t y ↦ y ∈ F.vars D a t) := by
  have h := F.alg
  have hx := F.vertices
  have hd := hD.test
  change Ternary S B (fun a t y ↦ y ∈ F.supp t ∧ y ∈ X ∧ y ∉ D ∧ y ∉ F.supp a)
  trace_def h [F.occurs]

/-- The arity bound is a test. -/
theorem level_binary (hD : Constants V X B D) (m : ℕ) :
    Binary S B (F.Level D m) := by
  have h := F.alg
  have hx := F.vertices
  have hd := hD.test
  induction m with
  | zero =>
    have h' : Binary S B (fun a t ↦ ∀ x ∈ X, x ∈ F.supp t → x ∈ D ∨ x ∈ F.supp a) := by
      trace_def h [F.occurs]
    refine Read.of_iff h.toDomain h' fun ρ hρ ↦ ?_
    exact (show (∀ x ∈ X, x ∈ F.supp (ρ 1) → x ∈ D ∨ x ∈ F.supp (ρ 0)) ↔
      ∀ x ∈ F.supp (ρ 1), x ∈ D ∨ x ∈ F.supp (ρ 0) from
      ⟨fun hh x he ↦ hh x (F.atom (hρ 1) he) he, fun hh x _ he ↦ hh x he⟩).trans
        (F.level_zero (hρ 1)).symm
  | succ m ih =>
    have h' : Binary S B (fun a t ↦ F.Level D m a t ∨
        ∃ y ∈ X, y ∈ F.vars D a t ∧ F.Level D m (ZFSet.pair a y) t) := by
      trace_def h [F.vars_ternary hD, ih]
    exact Read.of_iff h.toDomain h' fun _ hρ ↦ (F.level_succ (hρ 0)).symm

/-- Recognize a last vertex. -/
theorem last_ternary (hD : Constants V X B D) : Ternary S B (F.Last D) := by
  have h := F.alg
  have hx := F.vertices
  have hv := F.vars_ternary hD
  have hp : Ternary S B (fun a t y ↦ y ∈ F.vars D a t ∧
      ∀ x ∈ X, x ∈ F.vars D a t → F.le x y) := by
    trace_def h [hv, F.comp]
  exact Read.of_iff h.toDomain hp fun _ _ ↦ and_congr_right fun _ ↦
    ⟨fun hh x he ↦ hh x he.2.1 he, fun hh x _ he ↦ hh x he⟩

/-- Each element of `t` is a pair of sets of questions whose proposed answers conflict. -/
def Bad (S : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (a t : ZFSet.{u}) : Prop :=
  ∀ z ∈ t, ∃ p ∈ S, ∃ q ∈ S, z = ZFSet.pair p q ∧ ¬ R a p q

/-- All the conflicts in `t` persist when `y` is replaced by `d`. -/
def Persists (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (a y d t : ZFSet.{u}) : Prop :=
  ∀ p ∈ S, ∀ q ∈ S, ZFSet.pair p q ∈ t → ¬ R a (F.swap y d p) (F.swap y d q)

/-- The supply of constants realizes each finite set of substitution requirements. -/
def Prepared (D : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ S, ∀ y, F.free D a y → ∀ t, Small S t → Bad S R a t →
    ∀ z ∈ S, ∃ d ∈ D, d ∉ F.supp z ∧ F.Persists R a y d t

include F in
/-- The condition on conflicts is a test. -/
theorem bad_binary (hR : Rule S B R) : Binary S B (Bad S R) := by
  have h := F.alg
  unfold Bad
  trace_def h [hR.test]

/-- One application of the section property supplies all replacements. -/
theorem prepare (hD : Constants V X B D) (hR : Rule S B R) :
    ∃ E, Constants V X B E ∧ D ⊆ E ∧ F.Prepared E R := by
  have h := F.alg
  let P (w : ZFSet.{u}) := Bad S R (unpack w).1 (unpack (unpack w).2).1
  have hp : Unary S B P := by
    unfold P
    trace_def h [F.bad_binary hR]
  obtain ⟨E, hE, hs, hh⟩ := F.substitute D hD P hp
  refine ⟨E, hE, hs, fun a ha y hy t ht hb z hz ↦ ?_⟩
  have htm := ht.mem h.toDomain
  have htz := h.pair htm hz
  obtain ⟨d, hd, hf, hk⟩ := hh _ (h.pair ha htz) _ hy.1 hy.2.1 (by simpa [P] using hb)
  rw [F.pair ha htz, F.pair htm hz] at hf
  have hdX := hE.sub hd
  refine ⟨d, hd, fun he ↦ hf (.inr (.inr he)), fun p hp q hq he ↦ ?_⟩
  unfold P at hk
  rw [F.swap_pair hy.1 hdX ha htz, F.fixed hy.1 hdX ha hy.2.2 (fun h ↦ hf (.inl h)),
    F.swap_pair hy.1 hdX htm hz, unpack_pair, unpack_pair] at hk
  have he' : F.swap y d (ZFSet.pair p q) ∈ F.swap y d t := by
    change _ ∈ {i | i ∈ F.swap y d t}
    rw [F.image hy.1 hdX ht]
    exact Set.mem_image_of_mem _ he
  obtain ⟨p', -, q', -, heq, hno⟩ := hk _ he'
  rw [F.swap_pair hy.1 hdX hp hq] at heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact hno

end Frame

end Trace

end TopologyByExample.Forcing.Capture
