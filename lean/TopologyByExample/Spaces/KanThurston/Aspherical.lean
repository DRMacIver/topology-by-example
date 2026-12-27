/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.CylinderUnion
public import TopologyByExample.Spaces.KanThurston.BandAction

/-!
# Asphericity of the two attachments

For the band, projecting onto the original target and onto the added
factor detects the two parts of a loop. For a passage through an
interval, the given common ambient order detects loops from each end.
Neither argument requires a connected overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset Cylinder

variable {X Y R H W : Type}
  [PartialOrder R] [TopologicalSpace R] [Topology.IsUpperSet R]
  [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y]
  [PartialOrder W] [TopologicalSpace W] [Topology.IsUpperSet W]
  [PartialOrder H] [TopologicalSpace H] [Topology.IsUpperSet H]
  [AsphericalSpace R] [AsphericalSpace X] [AsphericalSpace H]
  (f : R →o X) (g : R →o Y)

/-- Attaching a product by a section preserves asphericity when the
attaching map detects loops. -/
theorem Band.aspherical (b : H) (hf : Detects f) : AsphericalSpace (Band f b) := by
  have := aspherical_prod (X := R) (Y := H) inferInstance inferInstance
  apply Cylinder.aspherical f (slice R b)
  · exact (Extends.of_leftInverse (collapse f b) (fun _ ↦ rfl)).detects
  · exact Detects.of_projections (collapse f b) (project f b) hf rfl rfl
  · exact Detects.of_comp (collapse f b) hf

/-- A passage with simply connected parameter order is aspherical
if a common projection detects loops at both ends and on the overlap. -/
theorem Passage.aspherical [AsphericalSpace Y] (l r : H) (hH : Splits H)
    {u : X →o W} {v : Y →o W} (e : ∀ x, v (g x) = u (f x))
    (hu : Detects u) (hv : Detects v) (hR : Detects (u.comp f)) :
    AsphericalSpace (Passage f g l r) := by
  have := Band.aspherical f l (Detects.of_comp u hR)
  let a := desc (Band.tip f l r) g (u.comp (Band.collapse f l)) v (u.comp f)
    (fun _ ↦ le_rfl) (fun x ↦ (e x).le)
  apply Cylinder.aspherical (Band.tip f l r) g
  · exact Detects.of_comp a (hu.comp (Band.collapse_extends f hH l).detects)
  · exact Detects.of_comp a hv
  · exact Detects.of_comp a hR

end TopologyByExample.KanThurston
