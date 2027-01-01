/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Uniform

/-!
# Moving from a positive diagonal to a decision

A value of the generic real whose membership in X has been decided
can be seen together with its decision at a single condition. If
the value is new relative to a condition carrying the assignment,
some stronger stem has a positive diagonal. This gives alternative
extensions meeting a prescribed late row.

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

variable {W L η : ZFSet.{u}}

/-- Combine a decision with the occurrence of its value in a stem. -/
theorem aligned (hq : q ∈ H) (hr : Reads R H X Y) (hj : j ∈ X)
    (ha : j ∈ values (assignments V I) e H) :
    ∃ r ∈ O, ∃ t ψ, Entry (assignments V I) e r t ψ ∧ ZFSet.pair r q ∈ R ∧
      j ∈ ran t ∧ ZFSet.pair r j ∈ Y := by
  obtain ⟨hjw, p, hp, s, hs, φ, hφ, he, hjp⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨u, hu, hy⟩ := (hr.2 j hjw).mp hj
  obtain ⟨v, hv, hvu, hvp⟩ := g.directed _ hu _ hp
  obtain ⟨r, h, hrq, hrv⟩ := g.directed _ hq _ hv
  obtain ⟨t, ψ, ht⟩ := g.decode (g.carrier h)
  have hl := (g.below (g.carrier h) (g.carrier hp) ht ⟨hs, hφ, he⟩).mp (g.compose hrv hvp)
  obtain ⟨x, hx⟩ := mem_ran.mp hjp
  exact ⟨r, g.carrier h, t, ψ, ht, hrq, mem_ran.mpr ⟨x, hl.1 hx⟩, hr.1 _ _ _ (g.compose hrv hvu) hy⟩

theorem diagonal (hm : Marks R O (assignments V I) e Y ∅ W)
    (hr : Reads R H X Y) (hq : q ∈ H) (hd : Entry (assignments V I) e q s φ)
    (hb : block I W ⊆ φ) (ho : Often fun j ↦ j ∈ X ∧ j ∈ values (assignments V I) e H) :
    ∃ u ∈ natSeqs, ALe u φ s φ ∧ Positive I (Diag W u) := by
  obtain ⟨m, hmw, hbound⟩ := exists_bound_ran hd.1
  obtain ⟨j, hj, hmj, hx, ha⟩ := ho m hmw
  obtain ⟨r, h, t, ψ, ht, hrq, hjt, hy⟩ := g.aligned hq hr hx ha
  have hl := (g.below h (g.carrier hq) ht hd).mp hrq
  obtain ⟨u, hu, hsu, huj, hp⟩ := marked_extension hd.1 ht.1 hl.1
    (fun v hv k hk hsv hvt he ↦ hl.2.2 v hv k hk hsv hvt (hb he)) hjt
    (fun h ↦ ZFSet.mem_asymm hmj (hbound _ h)) (g.positive_marked hm hr h ht hj hy)
  have hut := (subset_snoc u j).trans huj
  exact ⟨u, hu, ⟨hsu, subset_rfl, fun v hv k hk hsv hvu ↦
    hl.2.2 v hv k hk hsv (hvu.trans hut)⟩, hp⟩

theorem realize (hm : Marks R O (assignments V I) e Y ∅ W) (hq : q ∈ O)
    (hd : Entry (assignments V I) e q s φ) (hu : u ∈ natSeqs) (hl : ALe u φ s φ)
    (hp : Positive I fun k ↦ Diag W u k ∧ ZFSet.pair η k ∈ L) (hn : m ∈ ZFSet.omega) :
    ∃ r ∈ O, ZFSet.pair r q ∈ R ∧ ∃ t ψ, Entry (assignments V I) e r t ψ ∧
      ∃ k ∈ ZFSet.omega, k ∈ ran t ∧ m ∈ k ∧ ZFSet.pair η k ∈ L ∧ ZFSet.pair r k ∈ Y := by
  obtain ⟨k, hk, hmk, ⟨hmk', hkL⟩, hfree⟩ := positive_often g.ideal
    (split_positive g.ideal hp ((mem_assignments.mp hd.2.1).2.2 u hu)) m hn
  obtain ⟨v, hv, he⟩ := g.copy.surj _ hu _ hd.2.1
  have hv' : Entry (assignments V I) e v u φ := ⟨hu, hd.2.1, he⟩
  obtain ⟨w, hw, hwv, hw'⟩ := g.extend hv hv' hk hfree
  obtain ⟨r, hr, hrw, hry⟩ := (hm _ hw'.1 k hk).mp hmk' w hw φ hd.2.1 hw'.2.2
    (g.copy.le_zero hw)
  obtain ⟨t, ψ, ht⟩ := g.decode hr
  have ht' := (g.below hr hw ht hw').mp hrw
  exact ⟨r, hr, g.compose (g.compose hrw hwv) ((g.below hv hq hv' hd).mpr hl), t, ψ, ht,
    k, hk, mem_ran.mpr ⟨_, ht'.1 (mem_snoc.mpr (.inl rfl))⟩, hmk, hkL, hry⟩

end Run

end TopologyByExample.Forcing.Malykhin
