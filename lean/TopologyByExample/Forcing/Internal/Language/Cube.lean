/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Topology
public import TopologyByExample.Forcing.Internal.Frechet
public import TopologyByExample.Forcing.Internal.Language.Operations
public import TopologyByExample.Forcing.Logic.Cantor

/-!
# Interpreting binary cubes in transitive models of ZF

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

variable {I F : Obj M}

/-- The topology of the cube as an object of the model. -/
abbrev cubeOpens (I : Obj M) : Obj M :=
  ⟨InternalCube.opens M I.val, InternalCube.opens_mem I.property⟩

theorem agrees : Cube.Agrees (view M) F x y ↔ InternalCube.Agrees F.val x.val y.val :=
  all_mem fun _ _ ↦ iff_congr mem mem

theorem local_cube :
    U ⊆ power I ∧ Cube.Local (view M) (omega M) I (power I) U ↔ U ∈ cubeOpens I := by
  refine Iff.trans ?_ (InternalCube.mem_opens I.property).symm
  refine and_congr (included.trans (and_iff_right U.property).symm) ?_
  exact all_mem fun _ _ ↦ ex_finite fun _ _ ↦ all_mem (a := power I) fun _ _ ↦
    imp_congr agrees mem

theorem cube_iff :
    Cube.Presents (view M) (omega M) I X τ ↔ X = power I ∧ τ = cubeOpens I := by
  constructor
  · rintro ⟨h, he⟩
    obtain rfl := power_iff.mp h
    exact ⟨rfl, ext fun U ↦ (he U).trans local_cube⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨power_iff.mpr rfl, fun _ ↦ local_cube.symm⟩

theorem frechet :
    FrechetUrysohn (view M) (omega M) X τ ↔ Internal.FrechetUrysohn M X.val τ.val :=
  all_sub fun A _ ↦ all_mem fun _ _ ↦ imp_congr adherent
    (ex_maps (a := omega M) (b := A) fun _ hf ↦ along hf (fun _ h ↦ h))

theorem onCantor {P : Obj M → Obj M → Obj M → Prop} :
    OnCantor (view M) P ↔ P (omega M) (power (omega M)) (cubeOpens (omega M)) := by
  refine exists_naturals.trans ?_
  constructor
  · rintro ⟨X, τ, h, hp⟩
    obtain ⟨rfl, rfl⟩ := cube_iff.mp h
    exact hp
  · exact fun h ↦ ⟨_, _, cube_iff.mpr ⟨rfl, rfl⟩, h⟩

theorem cantorTight :
    CantorTight (view M) ↔
      Internal.CountablyTight M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) :=
  onCantor.trans countablyTight

theorem cantorSequential :
    CantorSequential (view M) ↔
      Internal.Sequential M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) :=
  onCantor.trans sequential

theorem cantorSeqCompact :
    CantorSeqCompact (view M) ↔
      Internal.SeqCompact M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) :=
  onCantor.trans seqCompact

theorem cantorFrechet :
    CantorFrechet (view M) ↔
      Internal.FrechetUrysohn M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) :=
  onCantor.trans frechet

theorem cantorCompact :
    CantorCompact (view M) ↔
      Internal.Compact M (powersetIn M ZFSet.omega) (InternalCube.opens M ZFSet.omega) :=
  onCantor.trans compact

end TopologyByExample.Forcing.Language
