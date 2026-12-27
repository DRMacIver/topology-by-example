/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Local
public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Boolean.Reflector.Atoms
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# A comparison that is genuinely dense and non-surjective

An old atomic forcing acquires a new positive code for every new
subset of its atoms. This gives an exact test for all comparison maps
to be invertible and a counterexample for every proper forcing extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P : ForcingPoset M} {p : ZFSet.{u}}

open TransitiveModel

variable {A X : ZFSet.{u}}

/-- A proper subset of the atoms is already regular. Top cannot enter
the hull since it has a refinement at a missing atom. -/
theorem atomicChoice_hull (ha : A ∈ M) (hx : X ⊆ A) (hne : X ≠ A) :
    (atomicChoice ha).hull X = X := by
  ext p
  rw [mem_hull]
  constructor
  · rintro ⟨hp, hd⟩
    have hh {a} (ha' : a ∈ A) (he : (atomicChoice ha).Le a p) : a ∈ X := by
      obtain ⟨b, hb, hc⟩ := hd a he.mem_left he
      have h : a = b := by
        by_contra hn
        exact atomicChoice_incompat ha ha' (hx hb) hn hc
      exact h.symm ▸ hb
    rcases mem_insert_iff.mp hp with rfl | hp'
    · exact (hne (ZFSet.ext fun a => ⟨fun h => hx h, fun h =>
        hh h (le_one' (mem_insert_of_mem _ h))⟩)).elim
    exact hh hp' (.refl hp)
  · intro hp
    exact ⟨mem_insert_of_mem _ (hx hp), fun _ _ he => ⟨p, hp, Compat.of_le he⟩⟩

theorem new_subset_positive (h : M ⊆ N) (ha : A ∈ M) (hm : X ∈ N) (hx : X ⊆ A) (hn : X ∉ M) :
    X ∈ ((atomicChoice ha).over h).positive := by
  obtain he | ⟨p, hp⟩ := eq_empty_or_nonempty X
  · exact (hn (he.symm ▸ empty_mem M)).elim
  rw [positive, mem_sep]
  refine ⟨?_, p, mem_insert_of_mem _ (hx hp), hp⟩
  rw [mem_regularCodes]
  exact ⟨_, ((atomicChoice ha).over h).generatedValue_mem hm,
    (openCode_generatedValue _ _).trans (atomicChoice_hull ha hx (fun he => hn (he.symm ▸ ha)))⟩

/-- All the comparison maps are invertible exactly when the larger
model contains no new subsets of old sets. -/
theorem all_recompletion_isIso_iff (h : M ⊆ N) :
    (∀ P : ForcingPoset M, (P.recompletion h).IsIso) ↔
      ∀ A ∈ M, ∀ X ∈ N, X ⊆ A → X ∈ M := by
  refine ⟨fun hi A ha X hm hx => ?_,
    fun he P => P.recompletion_isIso_of_no_new_subsets h (he _ P.P_mem)⟩
  by_contra hn
  exact hn (((atomicChoice ha).recompletion_isIso_iff h).mp (hi _) X
    (new_subset_positive h ha hm hx hn))

/-- Every proper forcing extension gives a sharp example. Form the
choice forcing whose atoms are the conditions of the original forcing.
Its positive completion acquires the original generic as a new code. -/
theorem recompletion_not_isIso_of_strict {V : CTM.{u}} {P : ForcingPoset V.carrier}
    {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    (hs : V.carrier ⊂ (V.extend P hg).carrier) :
    ¬ ((atomicChoice P.P_mem).recompletion hg.base_subset).IsIso := by
  have hm := genericSet_mem_genericExtension P hg.toIsFilter
  have hn : genericSet P G ∉ V.carrier := fun he =>
    hs.2 (genericExtension_subset_of_mem P hg.subset (Set.Subset.refl V.carrier) he)
  have hx : genericSet P G ⊆ P.P := fun _ hp => hg.subset ((mem_genericSet hg.subset).mp hp)
  intro hi
  exact hn (((atomicChoice P.P_mem).recompletion_isIso_iff hg.base_subset).mp hi _
    (new_subset_positive hg.base_subset P.P_mem hm hx hn))

end TopologyByExample.Forcing.ForcingPoset
