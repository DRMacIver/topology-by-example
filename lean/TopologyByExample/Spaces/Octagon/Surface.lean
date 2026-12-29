/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.CircleTopology
public import TopologyByExample.Spaces.Octagon.HomologySum
import TopologyByExample.Theorems.TinyBundle013

/-!
# The doubled pair of pants

Join two theta graphs by three annuli, each attached by the corresponding
two-edge circuit on both sides. Folding the two graphs together supplies
the two retractions needed for the asphericity criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel Bridge

theorem summand_surjective {ι X : Type} [TopologicalSpace X] (i : ι) (x : X) :
    Surjective (FundamentalGroup.map (summand (fun _ : ι ↦ X) i) x) := by
  let r := collect fun _ : ι ↦ ContinuousMap.id X
  let j := summand (fun _ : ι ↦ X) i
  let k := collect fun a : ι ↦ ContinuousMap.const X (⟨a, ()⟩ : Labels ι)
  intro a
  refine ⟨FundamentalGroup.map r (j x) a, ?_⟩
  erw [← FundamentalSections.map_comp j r]
  obtain ⟨p, hp⟩ := Quotient.mk_surjective a.toPath
  have he : FundamentalGroup.fromPath ⟦p⟧ = a := congrArg FundamentalGroup.fromPath hp
  rw [← he]
  change FundamentalGroup.fromPath (.mk (p.map (j.comp r).continuous)) =
    FundamentalGroup.fromPath (.mk p)
  apply congrArg (fun w ↦ FundamentalGroup.fromPath (.mk w))
  apply Path.ext
  funext t
  have h := (k.continuous.comp p.continuous).isConst_of_preconnectedSpace t 0
  rw [comp_apply, comp_apply, p.source] at h
  have hi : (p t).1 = i := congrArg Sigma.fst h
  change j (r (p t)) = p t
  generalize p t = y at *
  rcases y with ⟨l, y⟩
  obtain rfl : l = i := hi
  rfl

theorem Incompressible.collect_const {ι X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {f : ι → C(X, Z)} (hf : ∀ i, Incompressible (f i)) :
    Incompressible (collect f) := by
  rintro ⟨i, x⟩ a b h
  obtain ⟨a, rfl⟩ := summand_surjective i x a
  obtain ⟨b, rfl⟩ := summand_surjective i x b
  erw [← FundamentalSections.map_comp, ← FundamentalSections.map_comp] at h
  exact congrArg _ (hf i x h)

/-- Three boundary circles. -/
abbrev Cuffs := Σ _ : Fin 3, Turn

/-- Dimensions on the three circles. -/
def cuffLevel : Cuffs → ℕ := sumLevel fun _ ↦ circleLevel

/-- All three circuits of the theta graph. -/
def attach : C(Cuffs, Theta) := collect gamma

theorem attach_level (x : Cuffs) : dim _ (attach x) = cuffLevel x := gamma_level _ _

theorem attach_incompressible : Incompressible attach :=
  .collect_const gamma_incompressible

/-- A closed genus-two surface. -/
abbrev Surface := Bridge attach attach

namespace Surface

/-- Two graphs joined by three annuli. -/
def degree : Surface → ℕ := level cuffLevel (dim _) (dim _)

theorem paved : Paved degree :=
  Bridge.paved (fun x ↦ (attach_level x).le) (fun x ↦ (attach_level x).le)
    (.sigma fun _ ↦ circle_paved) (Parallel.paved _) (Parallel.paved _)

set_option synthInstance.maxSize 512 in
instance : T2Space Surface := inferInstanceAs (T2Space (Bridge attach attach))

theorem cw : CWComplexSpace Surface := paved.cw

/-- Collapse the annuli, identifying both copies of the graph. -/
def fold : C(Surface, Theta) :=
  desc _ _ (.id _) (.id _) (attach.comp .snd) (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem aspherical : AsphericalSpace Surface := by
  have : AsphericalSpace (Turn ⊕ Turn ⊕ Turn) :=
    CWComplexes.sum_aspherical_iff.mpr ⟨circle_aspherical,
      CWComplexes.sum_aspherical_iff.mpr ⟨circle_aspherical, circle_aspherical⟩⟩
  have : AsphericalSpace Cuffs := asphericalSpace_of_homeomorph (three fun _ ↦ Turn)
  have := Parallel.aspherical (Fin 3)
  have := cw
  exact Bridge.aspherical attach_incompressible (.retract fold fun _ ↦ rfl)
    (.retract fold fun _ ↦ rfl)

end Surface

end TopologyByExample.CWOctagon
