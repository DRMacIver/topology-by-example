/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Separation
public import TopologyByExample.Forcing.Boolean.Change
public import TopologyByExample.Forcing.Boolean.Poset

/-!
# Moving a cardinal calculation back to a forcing poset

An isomorphism of complete Boolean algebras gives a bijection on all
names for Baire reals. Hence a calculation using the relational systems
also holds in the regular open completion of the coded positive cone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

variable {C : Type u} [CompleteBooleanAlgebra C] {p : Targets.{u} 4}

private theorem mapReal_bijective (e : B ≃o C) :
    Function.Bijective (mapReal (e : CompleteLatticeHom B C)) := by
  refine ⟨mapReal_injective (e := (e : CompleteLatticeHom B C)) e.injective, fun y =>
    ⟨mapReal (e.symm : CompleteLatticeHom C B) y, ?_⟩⟩
  funext n
  apply NatName.ext
  funext k
  exact e.apply_symm_apply _

/-- Invariance under a complete change of presentation. -/
theorem Forces.iso (h : Forces B p) (e : B ≃o C) : Forces C p := by
  let f := (e : CompleteLatticeHom B C)
  have hf := mapReal_bijective e
  constructor
  · intro i
    refine (h.left i).map f _ _ hf.2 hf fun x y => ?_
    rw [BooleanRelation.dual, map_compl', Preparation.map_rel]
    rfl
  · exact fun i => (h.right i).map f _ _ hf.2 hf (Preparation.map_rel f i)
  · exact h.reals.map f _ _ hf.2 hf (map_realEq f)

/-- Use a ccc algebra to build a ccc poset with exactly the same calculation. -/
theorem Forces.poset [Nontrivial B] (h : Forces B p) (hc : BooleanCCC B) :
    HasCCC (Set.univ : Set ZFSet.{u}) (BooleanForcing.poset B) ∧
    Forces (BooleanForcing.poset B).SmallValues p :=
  ⟨BooleanForcing.hasCCC hc, h.iso (BooleanForcing.smallIso B).symm⟩

/-- The poset formulation for an arbitrary supply of prepared names.
This implication is independent of how the preliminary forcing is built. -/
theorem poset_of_prepared [Nontrivial B] (h : Heights p) (hc : BooleanCCC B)
    (prep : Prepared h (@bound B _) (@escape B _))
    (f : p.c.ord.ToType → RealName B) (hd : Pairwise fun i j => realEq (f i) (f j) = ⊥) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧ Forces P.SmallValues p := by
  obtain ⟨A, _, _, _, hp⟩ := subalgebra_of_prepared h hc prep f hd
  exact ⟨_, hp.poset (A.ccc hc)⟩

end Cichon

end TopologyByExample.Forcing
