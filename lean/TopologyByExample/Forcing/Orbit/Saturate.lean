/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Preorder
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# The generic extension by the orbit preorder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {I A g h p q C : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- All translates by finite subsets of the specified set of positions. -/
@[expose] def saturation (P : ForcingPoset V) (I A C : ZFSet.{u})
    (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | ∃ g ∈ finSubsetsIn V I, g ⊆ C ∧ p ∈ move P A g G}

/-- The same union as a term applied to the generic set. -/
@[expose] def hull (X J A C F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ g ∈ J, g ⊆ C ∧ apply (apply A g) p ∈ F) X

theorem hull_mem {X J F : ZFSet.{u}} (hx : X ∈ V) (hj : J ∈ V) (ha : A ∈ V)
    (hc : C ∈ V) (hf : F ∈ V) : hull X J A C F ∈ V :=
  sep_mem_of_definable (by zfdef) hx

namespace Action

theorem sub_sat (a : Action P I A) (hG : IsGeneric P G) :
    G ⊆ saturation P I A C G := fun _ hp ↦
  ⟨∅, empty_mem_finSubsetsIn a.indices, ZFSet.empty_subset _, by rwa [a.move_empty hG]⟩

theorem sat_generic (a : Action P I A) (hc : C ∈ V) (hG : IsGeneric P G) :
    IsGeneric (a.preorder hc) (saturation P I A C G) := by
  refine ⟨⟨?_, a.sub_sat hG hG.one_mem, ?_, ?_⟩, ?_⟩
  · rintro p ⟨g, hg, -, h⟩
    exact (a.generic hg hG).subset h
  · rintro p q ⟨g, hg, hgc, hp⟩ _ h
    obtain ⟨-, hq, f, hf, hfc, hle⟩ := a.le_iff.mp h
    have h' := (a.generic hg hG).upward hp (a.point f hf _ hq) hle
    exact ⟨_, add_fin a.indices hf hg, add_sub hfc hgc, by
      rw [← a.move_mul hf hg]
      exact ⟨hq, h'⟩⟩
  · rintro p q ⟨g, hg, hgc, hp, hp'⟩ ⟨f, hf, hfc, hq, hq'⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp' hq'
    exact ⟨r, a.sub_sat hG hr, a.le_iff.mpr ⟨hG.subset hr, hp, g, hg, hgc, hrp⟩,
      a.le_iff.mpr ⟨hG.subset hr, hq, f, hf, hfc, hrq⟩⟩
  intro D hd hD
  obtain ⟨p, hp, h⟩ := hG.meets_dense _
    (hull_mem P.P_mem (finSubsetsIn_mem a.indices) a.table hc hd) (by
      intro p hp
      obtain ⟨q, hq, h⟩ := hD p hp
      obtain ⟨hq', -, g, hg, hgc, hle⟩ := a.le_iff.mp h
      refine ⟨_, ZFSet.mem_sep.mpr ⟨a.point g hg _ hq', g, hg, hgc, ?_⟩, ?_⟩
      · rwa [a.twice hg hq']
      · simpa only [a.twice hg hp] using a.mono g hg _ _ hle)
  obtain ⟨-, g, hg, hgc, h'⟩ := ZFSet.mem_sep.mp h
  exact ⟨_, ⟨g, hg, hgc, (a.back hg (hG.subset hp)).mpr hp⟩, h'⟩

theorem sat_set (a : Action P I A) (hc : C ∈ V) (hG : IsGeneric P G) :
    genericSet (a.preorder hc) (saturation P I A C G) =
      hull P.P (finSubsetsIn V I) A C (genericSet P G) := by
  refine ZFSet.ext fun p ↦ ?_
  rw [mem_genericSet (a.sat_generic hc hG).subset, hull, ZFSet.mem_sep]
  constructor
  · rintro ⟨g, hg, hgc, hp, h⟩
    exact ⟨hp, g, hg, hgc, (mem_genericSet hG.subset).mpr h⟩
  rintro ⟨hp, g, hg, hgc, h⟩
  exact ⟨g, hg, hgc, hp, (mem_genericSet hG.subset).mp h⟩

theorem sat_sub {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (a : Action Q I A) (hc : C ∈ M.carrier) (hG : IsGeneric Q G) :
    (M.extend _ (a.sat_generic hc hG)).carrier ⊆ (M.extend Q hG).carrier := by
  have hs : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension _ hG.one_mem
  refine genericExtension_subset_of_mem _ (a.sat_generic hc hG).subset hs ?_
  rw [a.sat_set hc hG]
  exact hull_mem (hs Q.P_mem) (hs (finSubsetsIn_mem a.indices)) (hs a.table) (hs hc)
    (genericSet_mem_genericExtension _ hG.toIsFilter)

end Action

end TopologyByExample.Forcing.Orbit
