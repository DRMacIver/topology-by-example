/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Components
public import TopologyByExample.Slices.Dispersion.StarInsert
public import TopologyByExample.Slices.Dispersion.FaceDisc
public import TopologyByExample.Slices.Dispersion.FiniteTorsion
public import TopologyByExample.Slices.Dispersion.SuspensionProfile
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable-dispersion bridges and sums

The noncompact inserted star frees the strong paracompactness sign.
Finite orders control torsion and first homology while preserving fixed
points. Without fixed points, a bouquet of circles also allows infinite
first homology in a subparacompact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Pilot

variable {a b z p g m s c t h w F : Prop}

private theorem starChoice (s : Prop) :
    Mix True True True True True True True s True True True True True := by
  by_cases hs : s
  · simpa only [hs] using neutral.mix
  obtain ⟨X, top, hX, -⟩ := tightStar
  exact ⟨X, top, by simpa only [hs] using hX⟩

/-- Neither covering sign now constrains the other. -/
theorem positiveBase : Mix a b z p True True True s c True True w F := by
  have u : Supply a b z p True True True c w F :=
    combine id (fun _ ↦ trivial) (chooseWeight w)
  simpa only [and_true, true_and] using u.mix.join (starChoice s)

private theorem torsionChoice (ht : ¬t → ¬c) :
    Mix a b z p True True True s c t True w F := by
  have u : Mix a b z p True True True s c True True w F := positiveBase
  by_cases e : t
  · simpa only [e] using u
  simpa only [e, ht e, and_true, and_false] using u.join PilotFiniteTorsion.mix

private theorem homologyChoice (ht : ¬t → ¬c) (hh : ¬h → ¬c ∨ ¬F) :
    Mix a b z p True True True s c t h w F := by
  have u : Mix a b z p True True True s c t True w F := torsionChoice ht
  by_cases e : h
  · simpa only [e] using u
  rcases hh e with hc | hf
  · simpa only [e, hc, and_true, and_false] using u.join faceDiscMix
  · simpa only [e, hf, and_true, and_false] using u.join circleMix

/-- Conditions sufficient for the countable-dispersion construction with both
arc signs negative. Each condition is a restriction on available pieces. -/
abbrev permits (g m c t h F C : Prop) : Prop :=
  (¬t → ¬c) ∧ (¬h → ¬c ∨ ¬F) ∧ (¬g → ¬m ∨ (¬F ∧ (¬C ∨ ¬c ∨ ¬h))) ∧ (¬C → ¬F)

private theorem withCut (ht : ¬t → ¬c) (hh : ¬h → ¬c ∨ ¬F)
    (hg : ¬g → ¬m ∨ (¬F ∧ (¬c ∨ ¬h))) :
    Mix a b z p g True m s c t h w F := by
  have u : Mix a b z p True True True s c t h w F := homologyChoice ht hh
  by_cases hm : m → g
  · simpa only [and_true, true_and] using u.join (chooseComponents hm)
  obtain ⟨hm', hn⟩ := not_imp.mp hm
  obtain ⟨hf, hc | he⟩ := (hg hn).resolve_left (not_not.mpr hm')
  · simpa only [hm', hn, hf, hc, and_true, and_false] using u.join PilotSuspension.mix
  · simpa only [hm', hn, hf, he, and_true, and_false] using u.join PilotChain.mix

/-- Join the pieces and use a disjoint summand precisely when no cut is requested. -/
theorem withDispersion {r : Signs} (hd : r.D = true) (hl : r.l = false)
    (ha : r.A = false) (v : permits r.g r.m r.c r.t r.h r.F r.C) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨ht, hh, hg, hk⟩ := v
  by_cases he : r.C
  · apply Mix.cut _ hl ha he
    simp only [hd]
    apply withCut ht hh
    intro hn
    exact (hg hn).imp_right fun h ↦ ⟨h.1, h.2.resolve_left (not_not.mpr he)⟩
  apply Mix.disjoint _ hl ha (Bool.eq_false_iff.mpr (hk he)) (Bool.eq_false_iff.mpr he)
  simp only [hd]
  exact withCut ht hh fun h ↦ (h trivial).elim

assert_standard_axioms withDispersion

end TopologyByExample.Pilot
