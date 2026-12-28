/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.PullOps
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Logical operations on earlier tests

The finite operations used for combining old requirements and changing
their parameters preserve all the earlier codes on a club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices CaptureFrame CaptureGuides Program Filter

variable {f g z x y t l E r : ZFSet.{u}} {p q : ZFSet.{u} → ZFSet.{u}}

/-- The operations needed for combining requests at a single level. -/
structure Ops (S B E : ZFSet.{u}) : Prop where
  /-- Earlier codes are tests. -/
  sub : E ⊆ B
  /-- The whole domain is available. -/
  full : S ∈ E
  /-- The natural numbers are available. -/
  nat : ZFSet.omega ∈ E
  /-- Finite unions. -/
  union : ∀ x ∈ E, ∀ y ∈ E, x ∪ y ∈ E
  /-- Finite intersections. -/
  inter : ∀ x ∈ E, ∀ y ∈ E, x ∩ y ∈ E
  /-- Using the first parameter in a pair. -/
  left : Pulls S B E (fun z ↦ (unpack z).1) id
  /-- Using the second parameter in a pair. -/
  right : Pulls S B E (fun z ↦ (unpack z).2) id
  /-- The test for any array agreeing with a constant. -/
  scalar : ∀ f ∈ E, Array S B f → ∃ g ∈ E, ∀ t ∈ S, ∀ z ∈ S, ∀ l ∈ ZFSet.omega,
    row g (ZFSet.pair t z) l ↔ atLetter f t l = z
  /-- The test for any two arrays agreeing. -/
  equal : ∀ f ∈ E, Array S B f → ∀ g ∈ E, Array S B g → ∃ h ∈ E,
    ∀ t ∈ S, ∀ z ∈ S, ∀ l ∈ ZFSet.omega,
      row h (ZFSet.pair t z) l ↔ atLetter f t l = atLetter g z l

theorem choose_two (hr : Ranked V B r) {H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 V H) :
    ∀ᶠ δ in clubs V, ∀ x ∈ early B r δ, ∀ y ∈ early B r δ, (∃ z ∈ B, H x y z) →
      ∃ z ∈ early B r δ, H x y z := by
  have hd' : Definable2 V fun x z ↦ H (unpack x).1 (unpack x).2 z := by
    zfdef [hd, internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  filter_upwards [hr.choose (hr.growth.product hr.growth) hd'] with δ h x hx y hy
  simpa only [unpack_pair] using h _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)

omit [TransitiveModel V] in
theorem full_test (a : Algebra S B) : S ∈ B := by
  have he : ZFSet.sep (fun _ ↦ True) S = S := ZFSet.ext fun _ ↦ by simp
  rw [← show ZFSet.sep (fun _ ↦ True) S = S from he]
  exact (show Unary S B fun _ ↦ True from Read.prop a _).test

omit [TransitiveModel V] in
theorem union_test (a : Algebra S B) (hx : x ∈ B) (hy : y ∈ B) : x ∪ y ∈ B := by
  have h : Unary S B fun z ↦ z ∈ x ∨ z ∈ y := by trace_def a
  have he : ZFSet.sep (fun z ↦ z ∈ x ∨ z ∈ y) S = x ∪ y := by
    ext z
    exact ZFSet.mem_sep.trans ((and_iff_right_of_imp fun hz ↦
      hz.elim (fun e ↦ a.sub hx e) (fun e ↦ a.sub hy e)).trans ZFSet.mem_union.symm)
  rw [← he]
  exact h.test

omit [TransitiveModel V] in
theorem inter_test (a : Algebra S B) (hx : x ∈ B) (hy : y ∈ B) : x ∩ y ∈ B := by
  have h : Unary S B fun z ↦ z ∈ x ∧ z ∈ y := by trace_def a
  have he : ZFSet.sep (fun z ↦ z ∈ x ∧ z ∈ y) S = x ∩ y := by
    ext z
    exact ZFSet.mem_sep.trans ((and_iff_right_of_imp fun hz ↦ a.sub hx hz.1).trans
      ZFSet.mem_inter.symm)
  rw [← he]
  exact h.test

theorem early_pull (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r) (hq : Expr S q) :
    ∀ᶠ δ in clubs V, Pulls S B (early B r δ) q id := by
  filter_upwards [pull_closed F hs hr (Growth.nat V) hq (p := fun _ ↦ id)
    (by unfold id; zfdef)] with δ h
  exact h _ ZFSet.omega_zero (identity F)

theorem early_raise (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    {Ω π : ZFSet.{u}} (hl : Levels V Ω π) :
    ∀ᶠ δ in clubs V, ∀ α ∈ Ω, α ∈ δ → ∀ β ∈ Ω, β ∈ δ → α ⊆ β →
      Pulls S B (early B r δ) id (down π β α) := by
  have hπ := hl.mem
  filter_upwards [pull_closed F hs hr ((Growth.ord V).product (Growth.ord V)) .var
    (p := fun z ↦ apply (apply π z)) (by zfdef)] with
      δ h α hα ha β hβ hb hs'
  exact h _ (ZFSet.pair_mem_prod.mpr ⟨hb, ha⟩) (projection F hs hl hβ hα hs')

theorem ops (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r) :
    ∀ᶠ δ in clubs V, Ops S B (early B r δ) := by
  have hS := hs.domain
  have hω := omega_mem (M := V)
  have hd := definable3_operation (V := V) (· ∪ ·) (fun _ h _ h' ↦ union_mem h h')
    (by simp_rw [ZFSet.mem_union]; zfdef)
  have he := definable3_operation (V := V) (· ∩ ·) (fun _ h _ h' ↦ inter_mem h h')
    (by simp_rw [ZFSet.mem_inter]; zfdef)
  have hU : Definable3 V fun x y z ↦ z = x ∪ y := by zfdef [hd]
  have hI : Definable3 V fun x y z ↦ z = x ∩ y := by zfdef [he]
  have hC : Definable2 V fun f g ↦ ∀ t ∈ S, ∀ z ∈ S, ∀ l ∈ ZFSet.omega,
      row g (ZFSet.pair t z) l ↔ atLetter f t l = z := by
    unfold row atLetter
    zfdef
  have hE : Definable3 V fun f g h ↦ ∀ t ∈ S, ∀ z ∈ S, ∀ l ∈ ZFSet.omega,
      row h (ZFSet.pair t z) l ↔ atLetter f t l = atLetter g z l := by
    unfold row atLetter
    zfdef
  have a := F.alg
  filter_upwards [hr.appears (full_test a), hr.appears F.naturals, choose_two hr hU,
    choose_two hr hI, early_pull F hs hr (.left .var), early_pull F hs hr (.right .var),
    hr.choose hr.growth hC, choose_two hr hE] with δ h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈
  refine ⟨early_sub, h₁, h₂, ?_, ?_, h₅, h₆, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨_, h, rfl⟩ := h₃ _ hx _ hy ⟨_, union_test a (early_sub hx) (early_sub hy), rfl⟩
    exact h
  · intro x hx y hy
    obtain ⟨_, h, rfl⟩ := h₄ _ hx _ hy ⟨_, inter_test a (early_sub hx) (early_sub hy), rfl⟩
    exact h
  · intro f hf hfa
    apply h₇ _ hf
    let R (p l : ZFSet.{u}) := row f (ZFSet.pair (unpack p).1 l) (unpack p).2
    have ht : Binary S B R := by unfold R; trace_def a [binary_row a hfa.mem]
    refine ⟨_, ht.test, fun t ht z hz l hl ↦ ?_⟩
    refine (row_code (Γ := R) a.toDomain (a.pair ht hz) (a.nat hl)).trans ?_
    simp only [R, unpack_pair, hfa.at_iff ht hl]
  intro f hf hfa g hg hga
  apply h₈ _ hf _ hg
  let R (p l : ZFSet.{u}) := ∃ y ∈ S,
    row f (ZFSet.pair (unpack p).1 l) y ∧ row g (ZFSet.pair (unpack p).2 l) y
  have ht : Binary S B R := by
    unfold R
    trace_def a [binary_row a hfa.mem, binary_row a hga.mem]
  refine ⟨_, ht.test, fun t ht z hz l hl ↦ ?_⟩
  refine (row_code (Γ := R) a.toDomain (a.pair ht hz) (a.nat hl)).trans ?_
  simp only [R, unpack_pair, hfa.at_iff ht hl, hga.at_iff hz hl]
  exact ⟨fun ⟨_, _, e, e'⟩ ↦ e.trans e'.symm, fun e ↦ ⟨_, hga.name hz hl, e, rfl⟩⟩

end Germ

end TopologyByExample.Forcing.CaptureSmall
