/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Passage
public import TopologyByExample.Theorems.CylinderHomologyIso
import TopologyByExample.Theorems.AcyclicFactor

/-!
# Homology of the two attachments

Attaching a product with an acyclic space along a section preserves
homology. In the two-ended attachment, a homology equivalence at the
first end induces one from the second end into the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset FinitePoset.DoubleCylinder CWSquare.CylinderMV

variable {R X Y H : Type}
    [PartialOrder R] [TopologicalSpace R] [Topology.IsUpperSet R]
    [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [PartialOrder H] [TopologicalSpace H] [Topology.IsUpperSet H] [hH : AcyclicSpace H]
    (f : R →o X) (l r : H)

theorem homologyIso_slice : HomologyIso ℤ (continuousMap (slice R l)) := by
  have := hH.pathConnected
  intro n
  have he : ⇑(AcyclicFactor.equiv ℤ R hH.vanish n).symm =
      ⇑(singularHomologyMap ℤ (continuousMap (slice R l)) n) :=
    funext (AcyclicFactor.equiv_symm_apply ℤ R hH.vanish n l)
  rw [← he]
  exact LinearEquiv.bijective _

theorem Band.homologyIso_collapse :
    HomologyIso ℤ (continuousMap (collapse f l)) :=
  (homologyIso_left f (slice R l) (homologyIso_slice l)).cancel_right (HomologyIso.id ℤ X)

theorem Band.acyclic [AcyclicSpace X] : AcyclicSpace (Band f l) :=
  (homologyIso_collapse f l).acyclic_iff.mpr inferInstance

theorem Band.homologyIso_tip (hf : HomologyIso ℤ (continuousMap f)) :
    HomologyIso ℤ (continuousMap (tip f l r)) :=
  (homologyIso_collapse f l).cancel_left hf

variable [PartialOrder Y] [TopologicalSpace Y] [Topology.IsUpperSet Y] (g : R →o Y)

theorem Passage.homologyIso_right (hf : HomologyIso ℤ (continuousMap f)) :
    HomologyIso ℤ (atRight (Band.tip f l r) g) :=
  CWSquare.CylinderMV.homologyIso_right _ _ (Band.homologyIso_tip f l r hf)

theorem Passage.acyclic [AcyclicSpace Y] (hf : HomologyIso ℤ (continuousMap f)) :
    AcyclicSpace (Passage f g l r) :=
  (homologyIso_right f l r g hf).acyclic_iff.mp inferInstance

end TopologyByExample.KanThurston
