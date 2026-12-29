/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Flips
public import TopologyByExample.Forcing.Poset.Generic
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# Finite changes of a generic filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {I A g h p q C : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A table of actions on conditions, with the finite subsets of `I` as indices. -/
structure Action (P : ForcingPoset V) (I A : ZFSet.{u}) : Prop where
  indices : I ∈ V
  table : A ∈ V
  point : ∀ g ∈ finSubsetsIn V I, ∀ p ∈ P.P, apply (apply A g) p ∈ P.P
  one : ∀ g ∈ finSubsetsIn V I, apply (apply A g) P.one = P.one
  id : ∀ p ∈ P.P, apply (apply A ∅) p = p
  mul : ∀ g ∈ finSubsetsIn V I, ∀ h ∈ finSubsetsIn V I, ∀ p ∈ P.P,
    apply (apply A g) (apply (apply A h) p) = apply (apply A (add g h)) p
  mono : ∀ g ∈ finSubsetsIn V I, ∀ p q, P.Le p q →
    P.Le (apply (apply A g) p) (apply (apply A g) q)

/-- The value of the translated filter as a set inside a model. -/
@[expose] def translate (X A g F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ apply (apply A g) p ∈ F) X

theorem translate_mem {X F : ZFSet.{u}} (hx : X ∈ V) (ha : A ∈ V)
    (hg : g ∈ V) (hf : F ∈ V) : translate X A g F ∈ V :=
  sep_mem_of_definable (by zfdef) hx

/-- Inverse image of a generic filter under the indicated flip. -/
@[expose] def move (P : ForcingPoset V) (A g : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ P.P ∧ apply (apply A g) p ∈ G}

namespace Action

theorem twice (a : Action P I A) (hg : g ∈ finSubsetsIn V I) (hp : p ∈ P.P) :
    apply (apply A g) (apply (apply A g) p) = p := by
  rw [a.mul g hg g hg p hp, add_self, a.id p hp]

theorem back (a : Action P I A) (hg : g ∈ finSubsetsIn V I) (hp : p ∈ P.P) :
    apply (apply A g) p ∈ move P A g G ↔ p ∈ G := by
  simp only [move, Set.mem_ofPred_eq, a.twice hg hp, a.point g hg p hp, true_and]

theorem generic (a : Action P I A) (hg : g ∈ finSubsetsIn V I) (hG : IsGeneric P G) :
    IsGeneric P (move P A g G) := by
  refine ⟨⟨fun _ h ↦ h.1, ⟨P.one_mem_P, by rw [a.one g hg]; exact hG.one_mem⟩,
    fun _ _ h hq h' ↦ ⟨hq, hG.upward h.2 (a.point g hg _ hq) (a.mono g hg _ _ h')⟩,
    ?_⟩, ?_⟩
  · intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp.2 hq.2
    refine ⟨_, (a.back hg (hG.subset hr)).mpr hr, ?_, ?_⟩
    · simpa only [a.twice hg hp.1] using a.mono g hg _ _ hrp
    · simpa only [a.twice hg hq.1] using a.mono g hg _ _ hrq
  intro D hd hD
  obtain ⟨p, hp, hp'⟩ := hG.meets_dense _
    (translate_mem P.P_mem a.table (mem_of_mem_finSubsetsIn a.indices hg) hd) (by
      intro p hp
      obtain ⟨q, hq, h⟩ := hD _ (a.point g hg _ hp)
      refine ⟨_, ZFSet.mem_sep.mpr ⟨a.point g hg _ h.mem_left, ?_⟩, ?_⟩
      · rwa [a.twice hg h.mem_left]
      · simpa only [a.twice hg hp] using a.mono g hg _ _ h)
  exact ⟨_, (a.back hg (hG.subset hp)).mpr hp, (ZFSet.mem_sep.mp hp').2⟩

theorem set_eq (a : Action P I A) (hg : g ∈ finSubsetsIn V I) (hG : IsGeneric P G) :
    genericSet P (move P A g G) = translate P.P A g (genericSet P G) := by
  refine ZFSet.ext fun p ↦ ?_
  rw [mem_genericSet (a.generic hg hG).subset, translate, ZFSet.mem_sep, mem_genericSet hG.subset]
  rfl

theorem move_mul (a : Action P I A) (hg : g ∈ finSubsetsIn V I)
    (hh : h ∈ finSubsetsIn V I) :
    move P A g (move P A h G) = move P A (add g h) G := by
  refine Set.ext fun p ↦ ?_
  constructor
  · rintro ⟨hp, -, h'⟩
    exact ⟨hp, by rwa [add_comm, ← a.mul h hh g hg p hp]⟩
  · rintro ⟨hp, h'⟩
    exact ⟨hp, a.point g hg p hp, by rwa [a.mul h hh g hg p hp, add_comm]⟩

theorem move_empty (a : Action P I A) (hG : IsGeneric P G) : move P A ∅ G = G := by
  refine Set.ext fun p ↦ ?_
  constructor
  · rintro ⟨hp, h'⟩
    rwa [a.id _ hp] at h'
  exact fun hp ↦ ⟨hG.subset hp, by rwa [a.id _ (hG.subset hp)]⟩

theorem extension_sub {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (a : Action Q I A) (hg : g ∈ finSubsetsIn M.carrier I) (hG : IsGeneric Q G) :
    genericExtension M.carrier Q.P (move Q A g G) ⊆ (M.extend Q hG).carrier := by
  have hs : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension _ hG.one_mem
  refine genericExtension_subset_of_mem Q (a.generic hg hG).subset hs ?_
  rw [a.set_eq hg hG]
  exact translate_mem (hs Q.P_mem) (hs a.table) (hs (mem_of_mem_finSubsetsIn a.indices hg))
    (genericSet_mem_genericExtension _ hG.toIsFilter)

theorem extension_eq {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (a : Action Q I A) (hg : g ∈ finSubsetsIn M.carrier I) (hG : IsGeneric Q G) :
    (M.extend Q (a.generic hg hG)).carrier = (M.extend Q hG).carrier := by
  refine (a.extension_sub hg hG).antisymm ?_
  have h := a.extension_sub hg (a.generic hg hG)
  rwa [a.move_mul hg hg, add_self, a.move_empty hG] at h

end Action

end TopologyByExample.Forcing.Orbit
