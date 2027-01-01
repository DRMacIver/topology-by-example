/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Uniform

/-!
# A large relation on each stem

If X hits the pairs from the generic set, then below one condition
both choices can never be simultaneously excluded for a pair from
the stem. Two equal stems have a common extension, so at least one
choice is marked for each pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

/-- X meets each pair indexed by A. -/
def Meets (A f X : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ∀ b ∈ ZFSet.omega, ∀ z ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair a b) z ∈ f → b ∈ X ∨ z ∈ X

/-- The decisions for pairs from stems below p are dense. -/
def CoversBelow (R O F e f Y p : ZFSet.{u}) : Prop :=
  ∀ q ∈ O, ZFSet.pair q p ∈ R →
    ∀ s φ, Entry F e q s φ → ∀ a ∈ ran s, ∀ b ∈ ZFSet.omega, ∀ z ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair a b) z ∈ f →
        ∃ r ∈ O, ZFSet.pair r q ∈ R ∧ (ZFSet.pair r b ∈ Y ∨ ZFSet.pair r z ∈ Y)

namespace Run

variable (g : Run V I O R e H) {W : ZFSet.{u}}

include g

theorem covers (hf : f ∈ V) (hy : Y ∈ V) (hr : Reads R H X Y)
    (ha : Meets (values (assignments V I) e H) f X) :
    ∃ p ∈ H, CoversBelow R O (assignments V I) e f Y p := by
  have hF : natSeqs.{u} ∈ V := natSeqs_mem
  have hm := assignments_mem g.imem
  have he := g.emem
  have hl := g.rmem
  have ho := g.omem
  let U := ZFSet.sep (fun q ↦ ∃ s ∈ natSeqs, ∃ φ ∈ assignments V I,
    ZFSet.pair q (ZFSet.pair s φ) ∈ e ∧ ∃ a ∈ ran s, ∃ b ∈ ZFSet.omega, ∃ z ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair a b) z ∈ f ∧
        ¬ ∃ r ∈ O, ZFSet.pair r q ∈ R ∧ (ZFSet.pair r b ∈ Y ∨ ZFSet.pair r z ∈ Y)) O
  have hu : U ∈ V := sep_mem_of_definable (by zfdef) ho
  obtain ⟨p, hp, hh⟩ := g.decides hu fun q hq h ↦ by
    obtain ⟨-, s, hs, φ, hφ, he, a, has, b, hb, z, hz, hpair, hno⟩ := ZFSet.mem_sep.mp h
    obtain ⟨m, hm, hbnd⟩ := exists_bound_ran hs
    have hav : a ∈ values (assignments V I) e H :=
      ZFSet.mem_sep.mpr ⟨isOrdinal_omega.isTransitive _ hm (hbnd _ has),
        q, hq, s, hs, φ, hφ, he, has⟩
    apply hno
    rcases ha _ hav b hb z hz hpair with h | h
    · obtain ⟨u, hu, hd⟩ := (hr.2 b hb).mp h
      obtain ⟨r, hr', hrq, hru⟩ := g.directed _ hq _ hu
      exact ⟨r, g.carrier hr', hrq, .inl (hr.1 _ _ _ hru hd)⟩
    · obtain ⟨u, hu, hd⟩ := (hr.2 z hz).mp h
      obtain ⟨r, hr', hrq, hru⟩ := g.directed _ hq _ hu
      exact ⟨r, g.carrier hr', hrq, .inr (hr.1 _ _ _ hru hd)⟩
  refine ⟨p, hp, fun q hq hqp s φ hd a has b hb z hz hpair ↦ ?_⟩
  by_contra hno
  exact hh _ hq hqp (ZFSet.mem_sep.mpr ⟨hq, s, hd.1, φ, hd.2.1, hd.2.2, a, has, b, hb, z,
    hz, hpair, hno⟩)

theorem sprouts_large (hm : Marks R O (assignments V I) e Y p W)
    (hc : CoversBelow R O (assignments V I) e f Y p) (hs : s ∈ natSeqs) :
    Large f (Sprout W s) := by
  intro a ha b hb z hz hpair
  have ht := snoc_mem_finSeqs hs ha
  unfold Sprout
  rw [hm _ ht b hb, hm _ ht z hz]
  by_contra! hno
  obtain ⟨⟨q, hq, φ, hφ, he, hqp, hn⟩, r, hr, ψ, hψ, he', hrp, hn'⟩ := hno
  have hq' : Entry (assignments V I) e q (snoc s a) φ := ⟨ht, hφ, he⟩
  obtain ⟨u, hu, huq, hur⟩ := g.common hq hr hq' ⟨ht, hψ, he'⟩
  obtain ⟨t, χ, hu'⟩ := g.decode hu
  have hl := (g.below hu hq hu' hq').mp huq
  have hat : a ∈ ran t := mem_ran.mpr ⟨_, hl.1 (mem_snoc.mpr (.inl rfl))⟩
  obtain ⟨v, hv, hvu, h⟩ := hc u hu (g.compose huq hqp) t χ hu' a hat b hb z hz hpair
  exact h.elim (hn v hv (g.compose hvu huq)) (hn' v hv (g.compose hvu hur))

end Run

end TopologyByExample.Forcing.Malykhin
