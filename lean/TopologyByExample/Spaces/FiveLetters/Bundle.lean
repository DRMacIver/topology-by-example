/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Base
public import TopologyByExample.Spaces.FiveLetters.Transport
public import TopologyByExample.Spaces.FiveLetters.Lift
public import TopologyByExample.Spaces.FiveLetters.Extension

/-!
# A flat bundle of ten surfaces over the octagon

The opposite fundamental group of the octagon acts through the five
letters, carrying each surface factor to the factor indexed by the
image triple. The action lifts to the product of the path covers, and
acts compatibly on the ten surface groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Equiv

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon

/-- The product of ten closed surfaces. -/
abbrev Fibre := Triple → Surface

/-- The product of their universal covers. -/
abbrev Tower := Triple → Plane

/-- The product of the deck groups in the fibre. -/
abbrev Kernel := Triple → SurfaceGroup

/-- The monodromy of the surface product. -/
def fibreAction : BaseGroup →* Perm Fibre := (tuple surfaceAction).comp action

/-- Its lift to the product of the path covers. -/
def towerAction : BaseGroup →* Perm Tower := (tuple planeAction).comp action

/-- The corresponding automorphisms of the product of the surface groups. -/
def conjugation : BaseGroup →* MulAut Kernel := (tupleAut groupAction).comp action

instance : MulAction BaseGroup Fibre where
  smul g := fibreAction g
  one_smul x := congrArg (fun k : Perm Fibre ↦ k x) (map_one fibreAction)
  mul_smul g h x := congrArg (fun k : Perm Fibre ↦ k x) (map_mul fibreAction g h)

instance : MulAction BaseGroup Tower where
  smul g := towerAction g
  one_smul x := congrArg (fun k : Perm Tower ↦ k x) (map_one towerAction)
  mul_smul g h x := congrArg (fun k : Perm Tower ↦ k x) (map_mul towerAction g h)

instance : ContinuousConstSMul BaseGroup Fibre where
  continuous_const_smul g :=
    tuple_continuous surfaceAction (action g) fun u ↦ (change u).continuous

instance : ContinuousConstSMul BaseGroup Tower where
  continuous_const_smul g :=
    tuple_continuous planeAction (action g) fun u ↦ (onPlane u).continuous

theorem fibre_smul (g : BaseGroup) (x : Fibre) (s : Triple) :
    (g • x) (blocks (action g) s) = change (shuffle (action g) s) (x s) :=
  tuple_apply surfaceAction _ _ _

theorem tower_smul (g : BaseGroup) (x : Tower) (s : Triple) :
    (g • x) (blocks (action g) s) = planeAction (shuffle (action g) s) (x s) :=
  tuple_apply planeAction _ _ _

theorem conjugation_apply (g : BaseGroup) (n : Kernel) (s : Triple) :
    conjugation g n (blocks (action g) s) = groupAction (shuffle (action g) s) (n s) :=
  tupleAut_apply _ _ _ _

theorem conjugation_single (g : BaseGroup) (s : Triple) (n : SurfaceGroup) :
    conjugation g (Pi.mulSingle s n) =
      Pi.mulSingle (blocks (action g) s) (groupAction (shuffle (action g) s) n) :=
  tupleAut_single _ _ _ _

theorem compatible (g : BaseGroup) (n : Kernel) (v : Tower) :
    g • n • v = conjugation g n • g • v := by
  funext t
  obtain ⟨s, rfl⟩ := (blocks (action g)).surjective t
  change (g • n • v) _ = conjugation g n _ • (g • v) _
  rw [tower_smul, conjugation_apply, tower_smul]
  exact planeAction_smul _ _ _

/-- Projection from the product of universal covers to the fibre. -/
def fibreProj : Tower → Fibre := Pi.map fun _ ↦ PathCover.proj

theorem project_equivariant (g : BaseGroup) (v : Tower) :
    fibreProj (g • v) = g • fibreProj v := by
  funext t
  obtain ⟨s, rfl⟩ := (blocks (action g)).surjective t
  rw [fibre_smul]
  change ((g • v) (blocks (action g) s)).proj = _
  rw [tower_smul]
  rfl

/-- The fundamental group of the total space, presented as a split extension. -/
abbrev Deck := Kernel ⋊[conjugation] BaseGroup

/-- The total space of the flat bundle. -/
abbrev Space := FlatBundle.Total BaseGroup (PathCover base) Fibre

end TopologyByExample.FiveLetters
