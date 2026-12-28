/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Block
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Trial
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Trigger

/-!
# Tests supplied by the selected tickets

Constant positions on the ticket include the positions fixed on the
whole fibre. On any monomial covered by the initial list for the ticket,
their normalized indicators have the same coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

open Walsh Filter

variable {β γ κ : Type*} [Fintype β] [Fintype γ] [DecidableEq κ]
  {L : ZFSet.{u}} {R : ZFSet.{u} → Prop} {q D j k d t : ℕ}
  {x : ZFSet.{u} → β → κ} {g : β → κ} {e : β → Bool} {A : Finset β} {u : Ticket q j}
  {F : ZFSet.{u} → γ → Series κ} {C ε δ : ℝ}

/-- All the earlier demands, the signs and the tolerances hold. -/
def Pass (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ) (e : β → Bool)
    (F : ZFSet.{u} → γ → Series κ) (δ : ℝ) (z : κ → Bool) (l : ZFSet.{u}) : Prop :=
  R l ∧ (∀ i, z (x l i) = e i) ∧ ∀ a, |value (F l a) z| < δ

/-- The initial list contains all entries which the monomial can use. -/
def Covered (x : ZFSet.{u} → β → κ) (k : ℕ) (a : Finset κ) : Prop :=
  ∀ l ∈ ZFSet.omega, ∀ i, x l i ∈ a → x l i ∈ past x k

theorem eventually_covered (x : ZFSet.{u} → β → κ) (a : Finset κ) :
    ∀ᶠ k in atTop, Covered x k a := by
  have he : ∀ᶠ k in atTop, ∀ y ∈ a, (∃ l ∈ ZFSet.omega, ∃ i, x l i = y) → y ∈ past x k := by
    refine a.finite_toSet.eventually_all.mpr fun y _ ↦ ?_
    by_cases h : ∃ l ∈ ZFSet.omega, ∃ i, x l i = y
    · obtain ⟨l, hl, i, he⟩ := h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
      exact (eventually_gt_atTop n).mono fun _ hh _ ↦ mem_past.mpr ⟨n, hh, i, he⟩
    exact .of_forall fun _ h' ↦ (h h').elim
  exact he.mono fun _ hk l hl i hi ↦ hk _ hi ⟨l, hl, i, rfl⟩

/-- The bounds and implications of one simultaneous test. -/
structure Prepared (L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → β → κ)
    (A : Finset β) (g : β → κ) (e : β → Bool) (F : ZFSet.{u} → γ → Series κ)
    (D k d t : ℕ) (C ε δ : ℝ) (u : Ticket q j) (H E B : Series κ) : Prop where
  /-- Bounded indicator. -/
  main : Weight H (Fintype.card β) 1
  /-- Stabilization on covered monomials. -/
  agrees : ∀ a, Covered x k a → H a = trigger A g e a
  /-- Energy cost. -/
  energy : Weight E (length q D * Fintype.card β + length q D * Fintype.card β)
    (2 ^ length q D * 2 ^ length q D)
  /-- Coefficients of the energy tend to zero in the block index. -/
  small : ∀ i, |E i| ≤ decay (Fintype.card β) q D j
  /-- Weight of the residual penalty. -/
  residual : Weight B (d+d) (charge δ (Fintype.card γ) C C)
  /-- Coefficients of the residual penalty are small in the outer index. -/
  bounded : ∀ i, |B i| ≤ charge δ (Fintype.card γ) C ε
  /-- Simultaneous demands on the letters. -/
  many : ∀ z, 0 < score (quota (Fintype.card β) t) (length q D) H E B z →
    ∀ S : Finset (Col j), S.card ≤ t → Disjoint S u.exc → ∀ N ⊆ S,
    Code.Many u.live (2 ^ (Fintype.card β + t + 3)) fun i ↦
      u.toCode.Fits S N i ∧ Pass R x e F δ z (letter L j (u.row i))

omit [TransitiveModel V] in
theorem Trial.prepare (h : Trial L R x A g D k u) (hl : Letters V L)
    (hj : D ≤ j) (hq : q ≤ j) (hj' : 4 ≤ j) (ht : t ≤ q)
    (hx : ∀ l, R l → Function.Injective (x l))
    (hf : ∀ l, R l → ∀ a, Weight (F l a) d C)
    (hb : ∀ l, R l → ∀ a i, |F l a i| ≤ ε)
    (he : 0 ≤ ε) (hδ : 0 < δ) (e : β → Bool) :
    ∃ H E B, Prepared L R x A g e F D k d t C ε δ u H E B := by
  classical
  obtain ⟨s, hs, hst, hlt⟩ := h.pruned
  let w i := letter L j (u.row i)
  have hw i (hi : i ∈ u.live) : R (w i) := (h.keeps i hi).1
  have hd := Code.spare (ι := Col j) (Fintype.card_fin _) hq hj' h.valid.bound
  obtain ⟨E, B, hE, hE', hB, hB', hpos⟩ := h.valid.good.block
    h.valid.regular hd hj (x := u.labels L x) (F := fun i ↦ F (w i))
    (fun i hi ↦ (hx _ (hw i hi)).injOn) (hlt.bound h.valid.good.nonempty)
    (fun i hi ↦ hf _ (hw i hi)) (fun i hi ↦ hb _ (hw i hi)) he hδ
    (Finset.card_le_univ _) ht e
  obtain ⟨a, ha⟩ := h.valid.good.nonempty
  let T := Finset.univ \ s
  let H := trigger T (x (w a)) e
  have hinj : Set.InjOn (x (w a)) T := (hx _ (hw a ha)).injOn
  refine ⟨H, E, B, weight_trigger .., ?_, hE, hE', hB, hB', ?_⟩
  · intro I hi
    have hsub : A ⊆ T := fun _ hm ↦ Finset.mem_sdiff.mpr
      ⟨Finset.mem_univ _, Finset.disjoint_right.mp hs hm⟩
    refine trigger_extend A g e hsub hinj (h.keeps a ha).2 I ?_
    intro i _ hi'
    by_contra hnot
    exact h.avoids a ha i hnot (hi _ (hl.nat _) i hi')
  intro z hz S hS hdis N hN
  have hh := (le_abs_self _).trans ((weight_trigger T (x (w a)) e).bound z)
  obtain ⟨hm, J, hJ, hcard, hJ'⟩ := hpos H z hh hz S hS hdis N hN
  have hsign := (trigger_pos _ _ _ hinj z).mp hm
  refine ⟨J, hJ, hcard, fun i hi ↦ ?_⟩
  obtain ⟨h₁, h₂, h₃⟩ := hJ' i hi
  refine ⟨h₁, hw i (hJ hi), fun b ↦ ?_, h₃⟩
  by_cases hbs : b ∈ s
  · exact h₂ _ hbs
  exact (congrArg z (hst b hbs i (hJ hi) a ha)).trans
    (hsign b (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hbs⟩))

end TopologyByExample.Forcing.CaptureSmall
