/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Prepared
public import TopologyByExample.Forcing.HechlerQSet.Separate

/-!
# The generic family of stems

At the relevant coordinate we have a directed family meeting all old
dense sets. Every old assignment can be incorporated, and any two
conditions with the same stem have a common strengthening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

/-- A coordinate generic for the avoiding order associated to I. -/
structure Run (V : Set ZFSet.{u}) [TransitiveModel V] (I O R e H : ZFSet.{u}) : Prop where
  ideal : IdealIn V I
  imem : I ∈ V
  omem : O ∈ V
  rmem : R ∈ V
  emem : e ∈ V
  sub : R ⊆ ZFSet.prod O O
  copy : Avoid.IsCopy (assignments V I) R O e
  carrier : H ⊆ O
  directed : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R
  generic : ∀ U ∈ V, (∀ p ∈ O, ∃ q ∈ U, q ∈ O ∧ ZFSet.pair q p ∈ R) → ∃ q ∈ H, q ∈ U

/-- A table of positive decisions, increasing under strengthening. -/
def Reads (R H X Y : ZFSet.{u}) : Prop :=
  (∀ p q i, ZFSet.pair q p ∈ R → ZFSet.pair p i ∈ Y → ZFSet.pair q i ∈ Y) ∧
  ∀ i ∈ ZFSet.omega, i ∈ X ↔ ∃ p ∈ H, ZFSet.pair p i ∈ Y

/-- Conditions p with stem s and assignment φ. -/
def Entry (F e p s φ : ZFSet.{u}) : Prop :=
  s ∈ natSeqs.{u} ∧ φ ∈ F ∧ ZFSet.pair p (ZFSet.pair s φ) ∈ e

namespace Run

variable (g : Run V I O R e H)

include g

theorem both (h : ZFSet.pair p q ∈ R) : p ∈ O ∧ q ∈ O :=
  ZFSet.pair_mem_prod.mp (g.sub h)

theorem compose (h : ZFSet.pair p q ∈ R) (h' : ZFSet.pair q r ∈ R) :
    ZFSet.pair p r ∈ R := g.copy.trans (g.both h).1 (g.both h).2 (g.both h').2 h h'

theorem decode (hp : p ∈ O) : ∃ s φ, Entry (assignments V I) e p s φ := by
  obtain ⟨s, hs, φ, hφ, he⟩ := g.copy.total p hp
  exact ⟨s, φ, hs, hφ, he⟩

theorem below (hp : p ∈ O) (hq : q ∈ O)
    (h : Entry (assignments V I) e p s φ) (h' : Entry (assignments V I) e q t ψ) :
    ZFSet.pair p q ∈ R ↔ ALe s φ t ψ :=
  g.copy.le_iff p hp q hq s h.1 t h'.1 φ h.2.1 ψ h'.2.1 h.2.2 h'.2.2

theorem common (hp : p ∈ O) (hq : q ∈ O) (h : Entry (assignments V I) e p s φ)
    (h' : Entry (assignments V I) e q s ψ) :
    ∃ r ∈ O, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R := by
  have hu := union_assignments g.ideal h.2.1 h'.2.1
  obtain ⟨r, hr, hru⟩ := g.copy.surj s h.1 _ hu
  have hh : Entry (assignments V I) e r s (φ ∪ ψ) := ⟨h.1, hu, hru⟩
  exact ⟨r, hr, (g.below hr hp hh h).mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
    (g.below hr hq hh h').mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

theorem extend (hp : p ∈ O) (h : Entry (assignments V I) e p s φ)
    (hk : k ∈ ZFSet.omega) (havoid : ZFSet.pair s k ∉ φ) :
    ∃ q ∈ O, ZFSet.pair q p ∈ R ∧ Entry (assignments V I) e q (snoc s k) φ := by
  have hs := snoc_mem_finSeqs h.1 hk
  obtain ⟨q, hq, he⟩ := g.copy.surj _ hs _ h.2.1
  have hh : Entry (assignments V I) e q (snoc s k) φ := ⟨hs, h.2.1, he⟩
  exact ⟨q, hq, (g.below hq hp hh h).mpr (.step h.1 hk havoid), hh⟩

theorem decides (hd : D ∈ V) (hmiss : ∀ q ∈ H, q ∉ D) :
    ∃ p ∈ H, ∀ q ∈ O, ZFSet.pair q p ∈ R → q ∉ D := by
  have hr := g.rmem
  have ho := g.omem
  let U := ZFSet.sep (fun p ↦ p ∈ D ∨ ∀ q ∈ O, ZFSet.pair q p ∈ R → q ∉ D) O
  obtain ⟨p, hp, hu⟩ := g.generic U (sep_mem_of_definable (by zfdef) ho) fun p hp ↦ by
    by_cases h : ∃ q ∈ O, ZFSet.pair q p ∈ R ∧ q ∈ D
    · obtain ⟨q, hq, hl, hd⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hd⟩, hq, hl⟩
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp,
      .inr fun q hq hl hd ↦ h ⟨q, hq, hl, hd⟩⟩, hp, g.copy.refl hp⟩
  exact ⟨p, hp, (ZFSet.mem_sep.mp hu).2.resolve_left (hmiss p hp)⟩

theorem add_assignment (hψ : ψ ∈ assignments V I) :
    ∃ p ∈ H, ∃ s φ, Entry (assignments V I) e p s φ ∧ ψ ⊆ φ := by
  have hs : natSeqs.{u} ∈ V := natSeqs_mem
  have hf := assignments_mem g.imem
  have he := g.emem
  have hm := trans hf hψ
  let U := ZFSet.sep (fun p ↦ ∃ s ∈ natSeqs, ∃ φ ∈ assignments V I,
    ZFSet.pair p (ZFSet.pair s φ) ∈ e ∧ ψ ⊆ φ) O
  obtain ⟨p, hp, hu⟩ := g.generic U (sep_mem_of_definable (by zfdef) g.omem) fun p hp ↦ by
    obtain ⟨s, φ, h⟩ := g.decode hp
    have hnew := union_assignments g.ideal h.2.1 hψ
    obtain ⟨q, hq, hc⟩ := g.copy.surj s h.1 _ hnew
    have hh : Entry (assignments V I) e q s (φ ∪ ψ) := ⟨h.1, hnew, hc⟩
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, s, h.1, _, hnew, hc, fun _ h ↦ ZFSet.mem_union.mpr
      (.inr h)⟩, hq, (g.below hq hp hh h).mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩
  obtain ⟨-, s, hs', φ, hφ, he', hψ'⟩ := ZFSet.mem_sep.mp hu
  exact ⟨p, hp, s, φ, ⟨hs', hφ, he'⟩, hψ'⟩

end Run

end TopologyByExample.Forcing.Malykhin
