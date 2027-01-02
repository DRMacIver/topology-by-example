/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Orbit
public import TopologyByExample.Forcing.Logic.WellFoundedSets

/-!
# Transitive closure by iterating union

Replacement collects the finite iterates of union. The resulting hull
is minimal among transitive supersets. The argument uses neither Power
Set nor Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {A T w : M.Domain}

/-- T is the least transitive superset of A. -/
def IsTransitiveClosure (M : MembershipModel.{u}) (A T : M.Domain) : Prop :=
  A ⊆ T ∧ M.TransitiveSet T ∧ ∀ B, A ⊆ B → M.TransitiveSet B → T ⊆ B

derive_membership IsTransitiveClosure

/-- The independent hypothesis that every set lies in a transitive set. -/
def TransitiveHulls (M : MembershipModel.{u}) : Prop :=
  ∀ A, ∃ T, A ⊆ T ∧ M.TransitiveSet T

derive_membership TransitiveHulls

variable [M.Has .extensionality]

theorem IsTransitiveClosure.unique {S : M.Domain} (h : M.IsTransitiveClosure A T)
    (k : M.IsTransitiveClosure A S) : T = S :=
  eq_of_subsets (h.2.2 _ k.1 k.2.1) (k.2.2 _ h.1 h.2.1)

variable [M.Has .union]

theorem union_definable : M.MapDef M.sUnion := by set_definable

omit [M.Has .extensionality] in
theorem sUnion_mono {B : M.Domain} (h : A ⊆ B) : M.sUnion A ⊆ M.sUnion B := by
  intro x hx
  obtain ⟨y, hy, k⟩ := mem_sUnion.mp hx
  exact mem_sUnion.mpr ⟨y, h y hy, k⟩

variable [M.Has .pairing] [M.Has .separation] [M.Has .replacement]

theorem Naturals.transitiveClosure (hw : M.Naturals w) (A : M.Domain) :
    ∃ T, M.IsTransitiveClosure A T := by
  obtain ⟨D, e⟩ := Orbit.range hw (union_definable (M := M)) A
  refine ⟨M.sUnion D, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨o, ho, hz⟩ := hw.zero
    exact mem_sUnion.mpr ⟨A, (e A).mpr ⟨o, ho, Orbit.start hz _ _ _⟩, hx⟩
  · intro x hx y hy
    obtain ⟨B, hb, hxb⟩ := mem_sUnion.mp hx
    obtain ⟨i, hi, k⟩ := (e B).mp hb
    obtain ⟨j, hj, s⟩ := hw.step _ hi
    exact mem_sUnion.mpr ⟨M.sUnion B, (e _).mpr ⟨j, hj, Orbit.step k hi s⟩,
      mem_sUnion.mpr ⟨x, hxb, hy⟩⟩
  · intro B hs ht
    have bound : ∀ i ∈ w, ∀ U, Orbit.Reaches w A M.sUnion i U → U ⊆ B := by
      apply hw.induction (P := fun i => ∀ U, Orbit.Reaches w A M.sUnion i U → U ⊆ B)
        (by set_definable)
      · intro i hz U h
        obtain rfl := Orbit.at_zero h hz (hw.toInductive.mem_zero hz)
        exact hs
      · intro i hi ih j s U h
        obtain ⟨V, hv, rfl⟩ := Orbit.previous h hw hi s
        intro x hx
        obtain ⟨y, hy, hxy⟩ := mem_sUnion.mp hx
        exact ht _ (ih _ hv _ hy) _ hxy
    intro x hx
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨i, hi, he⟩ := (e U).mp hu
    exact bound _ hi _ he _ hxu

theorem Naturals.transitiveHulls (hw : M.Naturals w) : M.TransitiveHulls := by
  intro A
  obtain ⟨T, h⟩ := hw.transitiveClosure A
  exact ⟨T, h.1, h.2.1⟩

end TopologyByExample.Forcing.MembershipModel
