/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationSequences
public import TopologyByExample.Forcing.Logic.Cantor

/-!
# Relabel a Cantor cube when membership changes

The index set is transported once, the set of points twice,
and the open sets once more. Allow an arbitrary relabeling of
coordinates. For the usual Cantor space it suffices to use the
identity on coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Perm

open scoped Switch

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] {s : Switch M} (p : Perm M)
  {x y a b X Y A B D w U V τ σ f g : M.Domain}

open Topology

theorem agrees :
    Cube.Agrees s.model ((p.lift s).send A) ((p.lift s).send x) ((p.lift s).send y) ↔
      Cube.Agrees M A x y :=
  p.all_mem fun _ _ => iff_congr p.member p.member

theorem locallyConstant (h : s.Arithmetic w) :
    Cube.Local s.model w ((p.lift s).send A) (((p.lift s).lift s).send X)
      (((p.lift s).lift s).send U) ↔ Cube.Local M w A X U :=
  (p.lift s).all_mem fun _ _ => (p.lift s).ex fun _ =>
    and_congr (p.finitePart h) ((p.lift s).all_mem fun _ _ =>
      imp_congr p.agrees (p.lift s).member)

theorem cube (h : s.Arithmetic w) :
    Cube.Presents s.model w ((p.lift s).send A) (((p.lift s).lift s).send X)
      ((((p.lift s).lift s).lift s).send τ) ↔ Cube.Presents M w A X τ :=
  and_congr p.power (((p.lift s).lift s).all fun _ =>
    iff_congr ((p.lift s).lift s).member
      (and_congr (p.lift s).included (p.locallyConstant h)))

theorem frechet (h : s.Arithmetic w) :
    FrechetUrysohn s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      FrechetUrysohn M w X τ :=
  p.all_sub fun _ _ => p.all_mem fun _ _ => imp_congr p.adherent
    ((p.sequence s).ex fun _ =>
      and_congr (p.sequences h) (p.along h (subset_refl _)))

theorem onCantor (h : s.Arithmetic w) (hw : (p.lift s).send w = w)
    {P Q : M.Domain → M.Domain → M.Domain → Prop}
    (e : ∀ X τ, P w (((p.lift s).lift s).send X) ((((p.lift s).lift s).lift s).send τ) ↔
      Q w X τ) : OnCantor s.model P ↔ OnCantor M Q := by
  refine h.exists_naturals (((p.lift s).lift s).ex fun X =>
    (((p.lift s).lift s).lift s).ex fun τ => and_congr ?_ (e X τ))
  have hc := p.cube (A := w) (X := X) (τ := τ) h
  rwa [hw] at hc

end Perm

end TopologyByExample.Forcing.MembershipModel
