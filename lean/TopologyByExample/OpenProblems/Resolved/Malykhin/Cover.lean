/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Sprouts

/-!
# Meeting the second sequence of rows

Given a set covering the pairs from the generic set, pass to a cone
where the marks on every stem give a large relation. The uniform
bound for covering rows makes decisions in these rows dense on this
cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

namespace Run

variable (g : Run V I O R e H)

include g

variable {L W η : ZFSet.{u}}

theorem decide_in_row (hm : Marks R O (assignments V I) e Y p W)
    (hl : ∀ s ∈ natSeqs, Positive I fun a ↦ ∃ b ∈ ZFSet.omega, m ∈ b ∧
      ZFSet.pair η b ∈ L ∧ Sprout W s a b)
    (hq : q ∈ O) (hqp : ZFSet.pair q p ∈ R) :
    ∃ r ∈ O, ZFSet.pair r q ∈ R ∧
      ∃ b ∈ ZFSet.omega, m ∈ b ∧ ZFSet.pair η b ∈ L ∧ ZFSet.pair r b ∈ Y := by
  obtain ⟨s, φ, hd⟩ := g.decode hq
  obtain ⟨a, ha, -, ⟨b, hb, hmb, hbL, hm'⟩, hfree⟩ :=
    positive_often g.ideal (split_positive g.ideal (hl s hd.1)
      ((mem_assignments.mp hd.2.1).2.2 _ hd.1)) ∅ ZFSet.omega_zero
  obtain ⟨u, hu, huq, he⟩ := g.extend hq hd ha hfree
  obtain ⟨r, hr, hru, hy⟩ :=
    (hm _ he.1 b hb).mp hm' u hu φ hd.2.1 he.2.2 (g.compose huq hqp)
  exact ⟨r, hr, g.compose hru huq, b, hb, hmb, hbL, hy⟩

theorem covered_hits (ho : O = aleph1In V) (hf : f ∈ V)
    (hl : L ∈ V) (hs : Covering V I O L f) (hy : Y ∈ V) (hr : Reads R H X Y)
    (ha : Meets (values (assignments V I) e H) f X) :
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Tower.Hits L η (· ∈ X) := by
  obtain ⟨p, hp, hc⟩ := g.covers hf hy hr ha
  obtain ⟨W, hw, hm⟩ := g.marks (g.carrier hp) hy
  subst O
  obtain ⟨ξ, hξ, hh⟩ := hs.sprouts g.imem hl hw fun _ ↦ g.sprouts_large hm hc
  refine ⟨ξ, hξ, fun η hη hlt m hmw ↦ ?_⟩
  have hηV := trans g.omem hη
  have hmV := trans (omega_mem (M := V)) hmw
  let U := ZFSet.sep (fun r ↦ ∃ b ∈ ZFSet.omega, m ∈ b ∧
    ZFSet.pair η b ∈ L ∧ ZFSet.pair r b ∈ Y) (aleph1In V)
  have hu : U ∈ V := sep_mem_of_definable (by zfdef) g.omem
  by_contra hno
  obtain ⟨u, hu, hnone⟩ := g.decides hu fun r hr' h ↦ by
    obtain ⟨-, b, hb, hmb, hbl, hby⟩ := ZFSet.mem_sep.mp h
    exact hno ⟨b, hb, hmb, hbl, (hr.2 _ hb).mpr ⟨_, hr', hby⟩⟩
  obtain ⟨q, hq, hqp, hqu⟩ := g.directed _ hp _ hu
  obtain ⟨r, hro, hrq, h⟩ := g.decide_in_row hm (fun s hs ↦ hh η hη hlt s hs m hmw)
    (g.carrier hq) hqp
  exact hnone r hro (g.compose hrq hqu) (ZFSet.mem_sep.mpr ⟨hro, h⟩)

end Run

end TopologyByExample.Forcing.Malykhin
