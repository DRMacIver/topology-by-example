/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.DisjointOrigins
public import TopologyByExample.Slices.Dispersion.DisjointTree
public import TopologyByExample.Slices.Dispersion.PriorBridgeCone
public import TopologyByExample.Slices.Dispersion.PriorBridgeEarringProfile
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Choosing arc signs with a countable dispersion set

The meagre tree and the rational cone handle the interaction of Baireness
with local arc connectedness and fixed points. The circle, uniform bouquet
and Hawaiian earring give the three cases of nontrivial first homology.
Discrete summands allow further choices of the weight and homology signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

variable {a b p g l m s h w A F : Prop}

private theorem arcAlpha (a : Prop) :
    ArcMix a True True True True True True True True True True True True True True := by
  by_cases ha : a
  · simpa only [ha] using pointArcMix
  simpa only [ha] using weakArcMix

private theorem arcLocal (hf : F → l → b) :
    ArcMix True b True True True True l True True True True True True True F := by
  by_cases hb : b
  · by_cases hl : l
    · by_cases hF : F
      · simpa only [hF, hb, hl] using pointArcMix
      simpa only [hF, hb, hl] using lineArcMix
    by_cases hF : F
    · simpa only [hF, hb, hl] using combArcMix
    simpa only [hF, hb, hl, and_true, and_false] using combArcMix.join lineArcMix
  by_cases hF : F
  · have hl : ¬l := fun hl ↦ hb (hf hF hl)
    simpa only [hF, hb, hl] using rationalConeArcMix
  by_cases hl : l
  · simpa only [hF, hb, hl] using treeArcMix
  simpa only [hF, hb, hl, and_true, and_false] using treeArcMix.join combArcMix

private theorem arcAlgebra (hf : F → h) (hh : h → g) (hg : g → m) :
    ArcMix True True True True g True True m True True True h True True F := by
  by_cases he : h
  · by_cases hF : F
    · simpa only [hF, he, hh he, hg (hh he)] using pointArcMix
    simpa only [hF, he, hh he, hg (hh he)] using lineArcMix
  have hF : ¬F := fun f ↦ he (hf f)
  by_cases he' : g
  · simpa only [hF, he, he', hg he'] using circleArcMix
  by_cases hm : m
  · simpa only [hF, he, he', hm] using chainArcMix
  simpa only [hF, he, he', hm] using earringArcMix

private theorem arcCover (hf : F → A) (hw : ¬w → ¬s ∧ ¬A) :
    ArcMix True True True True True True True True s True True True w A F := by
  by_cases he : w
  · have u : ArcMix True True True True True True True True True True True True True A F := by
      by_cases hA : A
      · by_cases hF : F
        · simpa only [hF, hA] using pointArcMix
        simpa only [hF, hA] using lineArcMix
      have hF : ¬F := fun f ↦ hA (hf f)
      simpa only [hF, hA] using doubleArcMix
    by_cases hs : s
    · simpa only [hs, he] using u
    simpa only [hs, he, and_true, and_false] using u.join tightArcMix
  obtain ⟨hs, hA⟩ := hw he
  have hF : ¬F := fun f ↦ hA (hf f)
  simpa only [hF, hs, he, hA] using originsArcMix

/-- Fifteen controlled signs before introducing the cut point. -/
theorem arcChoices (hf : F → A ∧ h ∧ (l → b)) (hh : h → g) (hg : g → m)
    (hw : ¬w → ¬s ∧ ¬A) :
    ArcMix a b True True g True l m s True True h w A F := by
  have u := (arcAlpha a).join (arcLocal (fun f ↦ (hf f).2.2))
  have v := (arcAlgebra (fun f ↦ (hf f).2.1) hh hg).join (arcCover (fun f ↦ (hf f).1) hw)
  simpa only [and_true, true_and, and_self] using u.join v

/-- Use a discrete summand to set the degree-zero homology and π-weight
signs. The weight bound may fail on either summand. -/
theorem sumChoices (hg : g → p) (hm : ¬m → ¬g ∧ ¬h) (hw : p ∧ s → w) :
    SumMix a b True p g True l m s True True h w := by
  have hgm : g → m := fun e ↦ by_contra fun n ↦ (hm n).1 e
  have hhm : h → m := fun e ↦ by_contra fun n ↦ (hm n).2 e
  have hs : ¬(¬p ∨ w) → ¬s ∧ ¬False := by
    intro he
    exact ⟨fun hs ↦ he (.inr (hw ⟨by_contra fun np ↦ he (.inl np), hs⟩)), id⟩
  have u := arcChoices (a := a) (b := b) (l := l) (F := False) False.elim hhm id hs
  have v := chooseDiscrete (w := p ∨ w) hg Or.inl
  have ew : (¬p ∨ w) ∧ (p ∨ w) ↔ w :=
    ⟨fun e ↦ e.1.elim (fun n ↦ e.2.resolve_left n) id, fun e ↦ ⟨.inr e, .inr e⟩⟩
  have eg : m ∧ g ↔ g := ⟨And.right, fun e ↦ ⟨hgm e, e⟩⟩
  simpa only [and_true, true_and, ew, eg] using u.sumMix.add v

/-- The assignments supplied by the interval bridge family. -/
abbrev arcAccepts (r : Signs) : Prop :=
  r.z ∧ r.p ∧ r.D ∧ r.c ∧ r.t ∧ r.C ∧ (r.F → r.A ∧ r.h ∧ (r.l → r.b)) ∧
    (r.h → r.g) ∧ (r.g → r.m) ∧ (¬r.w → ¬r.s ∧ ¬r.A)

/-- The assignments supplied by the disconnected sum family. -/
abbrev sumAccepts (r : Signs) : Prop :=
  r.z ∧ r.D ∧ r.c ∧ r.t ∧ r.A = false ∧ r.F = false ∧ r.C = false ∧
    (r.g → r.p) ∧ (¬r.m → ¬r.g ∧ ¬r.h) ∧ (r.p ∧ r.s → r.w)

/-- Realize an accepted connected assignment by an interval bridge. -/
theorem arcRows {r : Signs} (h : arcAccepts r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨hz, hp, hd, hc, ht, hC, hf, hh, hg, hw⟩ := h
  apply ArcMix.cut _ hC
  simpa only [hz, hp, hd, hc, ht] using arcChoices (a := r.a) hf hh hg hw

/-- Realize an accepted disconnected assignment by a sum. -/
theorem sumRows {r : Signs} (h : sumAccepts r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨hz, hd, hc, ht, hA, hF, hC, hg, hm, hw⟩ := h
  apply SumMix.realize _ hA hF hC
  simpa only [hz, hd, hc, ht] using sumChoices (a := r.a) (b := r.b) (l := r.l) hg hm hw

assert_standard_axioms arcRows
assert_standard_axioms sumRows

end TopologyByExample.Pilot
