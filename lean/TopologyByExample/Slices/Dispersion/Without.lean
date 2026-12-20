/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.ReadyChoices
public import TopologyByExample.Slices.Dispersion.FiveKlein
public import TopologyByExample.Slices.Dispersion.Fillings
public import TopologyByExample.Slices.Dispersion.Double
public import TopologyByExample.Slices.Dispersion.PetalApplications
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The family without countable dispersion sets

First assemble all the pointed pieces at one point. A sequence of insertions
removes the possible cut at that point and controls five further properties.
The restricted corner accounts for the loss of global arcs when semilocal
contractibility also fails. The doubled endpoint is used only when the
fixed-point property fails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Pilot

variable {a b z p g l m s c t h w A F : Prop}

private theorem prismReady (t h : Bool) :
    Ready True True True True True True True True True t h True True True := by
  obtain ⟨X, top, P⟩ := PilotPolyhedra.available t h
  obtain ⟨-, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw⟩ := P.summand
  refine ⟨X, top, P.root, ⟨?_, P.t1Space, P.isGδ_root, fun y _ ↦ P.punctured y,
    iff_true_intro P.locallyArcConnectedSpace, iff_true_intro P.arcConnectedSpace⟩, P.pointed_root⟩
  exact ⟨P.preconnected, ⟨P.root, P.closed_root⟩, iff_true_intro (alphaOne_iff.mpr ha),
    iff_true_intro hb, iff_true_intro hz, iff_true_intro hp, hg, hd, iff_true_intro hm,
    iff_true_intro hs, iff_true_intro hc, ht, hh, iff_true_intro hw,
    iff_true_intro P.fixedPointProperty⟩

private theorem algebraReady (g t h : Prop) :
    Ready True True True True g True True True True t h True True True := by
  classical
  have P : Ready True True True True True True True True True t h True True True := by
    simpa only [decide_eq_true_eq] using prismReady (decide t) (decide h)
  by_cases hg : g
  · simpa only [hg] using P
  simpa only [hg, true_and, and_true] using P.join PilotPetals.ready

open PilotDouble in
/-- When the base has a fixed-point-free map use the doubled endpoint
to lose global arcs while keeping local arcs. -/
theorem doubleFilling : Filling True True True True True True False :=
  ⟨PilotDouble.Space, inferInstance, nontrivial, t1Space, ⟨root, isGδ_root⟩,
    contractible, False.elim, iff_true_intro alpha, iff_true_intro dimension,
    iff_true_intro localArcs, iff_true_intro compact, iff_true_intro subparacompact,
    iff_true_intro weight, iff_false_intro not_arcConnected⟩

private theorem dimensionFilling (z : Prop) : Filling True z True True True True True := by
  by_cases hz : z
  · simpa only [hz] using intervalFilling
  simpa only [hz] using hilbertFilling

private theorem localFilling (l : Prop) : Filling True True l True True True True := by
  by_cases hl : l
  · simpa only [hl] using intervalFilling
  simpa only [hl] using combFilling

private theorem coverFilling (c : Prop) : Filling True True True True c True True := by
  by_cases hc : c
  · simpa only [hc] using intervalFilling
  simpa only [hc] using coneFilling

private theorem strongFilling (s : Prop) : Filling True True True s True True True := by
  by_cases hs : s
  · simpa only [hs] using intervalFilling
  simpa only [hs] using PilotPetals.filling

private theorem weightFilling (w : Prop) : Filling True True True True True w True := by
  by_cases hw : w
  · simpa only [hw] using intervalFilling
  simpa only [hw] using largeFilling

private theorem initialWhole (hm : m → A) :
    Whole a b z p g True m True True t h True A F := by
  have u : Ready a b True p True True m True True True True True A F := readyChoices hm
  have v := u.join (algebraReady g t h)
  simpa only [true_and, and_true] using v.insert (dimensionFilling z) (fun _ ↦ trivial)

private theorem globalWhole (hf : m → F → A) :
    Whole a b z p g True m True True t h True A F := by
  by_cases hm : m → A
  · exact initialWhole hm
  obtain ⟨he, hn⟩ := not_imp.mp hm
  have u : Whole a b z p g True m True True t h True True F :=
    initialWhole (fun _ ↦ trivial)
  simpa only [true_and, and_true, hn] using u.insert doubleFilling (fun f ↦ hn (hf he f))

/-- The four remaining insertions independently control local arcs, the two
covering signs and the weight bound. -/
theorem wholeChoices (hf : m → F → A) : Whole a b z p g l m s c t h w A F := by
  have u : Whole a b z p g True m True True t h True A F := globalWhole hf
  have v := (u.insert (localFilling l) (fun _ ↦ trivial)).insert
    (coverFilling c) (fun _ ↦ trivial)
  have r := (v.insert (strongFilling s) (fun _ ↦ trivial)).insert
    (weightFilling w) (fun _ ↦ trivial)
  simpa only [true_and, and_true] using r

/-- With both arc signs negative we may use the product or the hub on an
otherwise unrestricted connected example. -/
private theorem withoutArcs {r : Signs} (hd : r.D = false) (hl : r.l = false)
    (ha : r.A = false) : ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  have u : Whole r.a r.b r.z r.p r.g True r.m r.s r.c r.t r.h r.w True r.F :=
    wholeChoices (fun _ _ ↦ trivial)
  obtain ⟨X, top, x, hu, -⟩ := u
  have v : Mix r.a r.b r.z r.p r.g False r.m r.s r.c r.t r.h r.w r.F :=
    ⟨X, top, hu.part⟩
  cases hk : r.C
  · exact v.noCut hd hl ha hk
  · apply Mix.cut _ hl ha hk
    simpa only [hd, Bool.false_eq_true] using v

/-- All 30,720 rows of the negative dispersion experiment are realised.
The implication in the hypothesis is a limitation of the construction. -/
theorem withoutDispersion {r : Signs} (hd : r.D = false)
    (hf : r.l → r.m → r.F → r.A) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  by_cases h : r.m → r.F → r.A
  · exact (wholeChoices h).realize hd
  have hl : ¬r.l := fun e ↦ h (hf e)
  have ha : ¬r.A := fun e ↦ h (fun _ _ ↦ e)
  exact withoutArcs hd (Bool.eq_false_iff.mpr hl) (Bool.eq_false_iff.mpr ha)

assert_standard_axioms withoutDispersion

end TopologyByExample.Pilot
