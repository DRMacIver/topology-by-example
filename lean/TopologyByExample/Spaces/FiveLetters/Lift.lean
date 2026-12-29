/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Paths
public import TopologyByExample.Spaces.FiveLetters.Surface

/-!
# Lifting the relabellings to the universal cover

The action fixes the initial vertex of the first graph. It therefore
acts on the based path cover, compatibly with its action on the
surface group. On abelianisation the latter action agrees with that
on first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Equiv
open scoped ContinuousMap

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon CWOctagon.Bridge

/-- The opposite of the based fundamental group of the surface. -/
abbrev SurfaceGroup := Loops (left (left ()) : Surface)

/-- The universal cover of a surface factor. -/
abbrev Plane := PathCover (left (left ()) : Surface)

variable (g h : Perm (Fin 3))

/-- Relabel the path representing a group element. -/
def onGroup : SurfaceGroup →* SurfaceGroup :=
  (FundamentalGroup.map (change g) (left (left ()))).op

theorem onGroup_one (a : SurfaceGroup) : onGroup 1 a = a := by
  rcases a with ⟨⟨p⟩⟩
  refine Quotient.inductionOn p fun u ↦ ?_
  have he : u.map (change 1).continuous = u := Path.ext (funext fun t ↦ change_one (u t))
  exact congrArg (fun q : Path (left (left ()) : Surface) (left (left ())) ↦
    MulOpposite.op (FundamentalGroup.fromPath ⟦q⟧)) he

theorem onGroup_mul (a : SurfaceGroup) :
    onGroup (g * h) a = onGroup g (onGroup h a) := by
  rcases a with ⟨⟨p⟩⟩
  refine Quotient.inductionOn p fun u ↦ ?_
  have he : u.map (change (g * h)).continuous =
      (u.map (change h).continuous).map (change g).continuous :=
    Path.ext (funext fun t ↦ change_mul g h (u t))
  exact congrArg (fun q : Path (left (left ()) : Surface) (left (left ())) ↦
    MulOpposite.op (FundamentalGroup.fromPath ⟦q⟧)) he

/-- Action of the symmetric group on the surface group. -/
def groupAction : Perm (Fin 3) →* MulAut SurfaceGroup where
  toFun u :=
    { toEquiv := permutations (fun k ↦ onGroup k) onGroup_one onGroup_mul u
      map_mul' := map_mul (onGroup u) }
  map_one' := MulEquiv.ext onGroup_one
  map_mul' u v := MulEquiv.ext (onGroup_mul u v)

theorem period_action (a : SurfaceGroup) :
    period (groupAction g a) = hmap (change g) 1 (period a) := by
  have he := period_map (change g) (x := left (left ())) rfl a
  rw [over_rfl] at he
  exact he

/-- Relabel an arbitrary path in the universal cover. -/
def onPlane : C(Plane, Plane) := follow (change g) (left (left ()))

theorem onPlane_one (z : Plane) : onPlane 1 z = z := by
  rcases z with ⟨y, p⟩
  refine Quotient.inductionOn p fun u ↦ ?_
  exact pathCover_ext (p := u.map (change 1).continuous) (q := u) fun t ↦ change_one _

theorem onPlane_mul (z : Plane) :
    onPlane (g * h) z = onPlane g (onPlane h z) := by
  rcases z with ⟨y, p⟩
  refine Quotient.inductionOn p fun u ↦ ?_
  exact pathCover_ext (p := u.map (change (g * h)).continuous)
    (q := (u.map (change h).continuous).map (f := change g) (change g).continuous)
    fun t ↦ change_mul g h (u t)

/-- Action on the universal cover by based lifts. -/
def planeAction : Perm (Fin 3) →* Perm Plane :=
  permutations (fun k ↦ onPlane k) onPlane_one onPlane_mul

theorem planeAction_smul (a : SurfaceGroup) (z : Plane) :
    planeAction g (a • z) = groupAction g a • planeAction g z :=
  follow_smul (change g) a z

theorem planeAction_proj (z : Plane) :
    (planeAction g z).proj = surfaceAction g z.proj := rfl

end TopologyByExample.FiveLetters
