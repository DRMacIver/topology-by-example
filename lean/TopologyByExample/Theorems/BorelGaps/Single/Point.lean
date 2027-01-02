/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Single.Networks
public import TopologyByExample.Spaces.IdealPointDouble

/-!
# A topological test for countable separation of a Fréchet ideal

For a Fréchet ideal I on a countable set, the one-point space Z(I)
is an aleph-zero space exactly when I is countably separated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type}

/-- In the one-point space the original ideal is the ideal of sets
missing a neighbourhood of the extra point, up to relabelling. -/
theorem idealPoint_avoiding (J : IdealPoint.System X) :
    ∃ e : X ≃ ({J.star}ᶜ : Set J.Domain),
      {A | J.Small A} = transport e (avoiding J.star ({J.star}ᶜ : Set J.Domain)) := by
  let D := ({J.star}ᶜ : Set J.Domain)
  let f (x : X) : D := ⟨J.point x, J.point_ne x⟩
  have hf : Function.Bijective f := by
    refine ⟨fun _ _ h ↦ J.injective (congrArg Subtype.val h), ?_⟩
    rintro ⟨(_ | x), hx⟩
    · exact (hx rfl).elim
    exact ⟨x, Subtype.ext rfl⟩
  let e := Equiv.ofBijective f hf
  refine ⟨e, ?_⟩
  ext A
  change J.Small A ↔ e '' A ∈ avoiding J.star D
  rw [mem_avoiding_iff, ← image_comp]
  change J.Small A ↔ J.star ∉ closure (J.point '' A)
  rw [J.accumulates, not_not]

variable [Countable X]

/-- Countable cs*-character is determined entirely by the original
ideal when the one-point space is Fréchet–Urysohn. -/
theorem single_iff_idealPoint_csStar (J : IdealPoint.System X)
    [FrechetUrysohnSpace J.Domain] :
    SingleSeparated {A | J.Small A} ↔ CountableCsStar J.Domain := by
  have : Countable J.Domain := inferInstanceAs (Countable (Option X))
  obtain ⟨e, he⟩ := idealPoint_avoiding J
  rw [he, ← single_iff_transport e, countableCsStar_iff_single_avoiding]
  refine ⟨fun hs y ↦ ?_, fun h ↦ h J.star⟩
  by_cases hy : y = J.star
  · exact hy.symm ▸ hs
  refine ⟨∅, countable_empty, fun _ _ _ hb ↦ ?_⟩
  exact (hb ⟨{y}, J.isOpen_iff.mpr (fun h ↦ (hy (Eq.symm h)).elim), rfl,
    fun z _ ↦ z.property⟩).elim

variable {I : Set (Set X)}

/-- The ideal system defining the one-point space Z(I). -/
def Bipolar.system (hi : Bipolar I) : IdealPoint.System X where
  Small A := A ∈ I
  empty := hi.finite_mem finite_empty
  single d := hi.finite_mem (finite_singleton d)
  mono hs ha := hi.lower ha hs
  union := hi.union
  countable _ := to_countable _

/-- The one-point space of a Fréchet ideal is Fréchet–Urysohn. -/
theorem Bipolar.system_frechet (hi : Bipolar I) : FrechetUrysohnSpace hi.system.Domain :=
  hi.system.frechet_iff.mpr fun A ↦ by
    change A ∈ I ↔ A ∈ orth (orth I)
    rw [show orth (orth I) = I from hi]

/-- Countable separation of the ideal tested by countable cs*-character
of its one-point space. -/
theorem Bipolar.single_iff_csStar (hi : Bipolar I) :
    SingleSeparated I ↔ CountableCsStar hi.system.Domain := by
  have := hi.system_frechet
  exact single_iff_idealPoint_csStar hi.system

/-- Countable separation of the ideal tested by a countable k-network
on its one-point space. -/
theorem Bipolar.single_iff_countableKNetwork (hi : Bipolar I) :
    SingleSeparated I ↔ CountableKNetwork hi.system.Domain := by
  have : Countable hi.system.Domain := inferInstanceAs (Countable (Option X))
  exact hi.single_iff_csStar.trans countableCsStar_iff_countableKNetwork

/-- A Fréchet ideal on a countable set is countably separated precisely
when its one-point space is an aleph-zero space. -/
theorem Bipolar.single_iff_alephZero (hi : Bipolar I) :
    SingleSeparated I ↔ (RegularSpace hi.system.Domain ∧ T2Space hi.system.Domain) ∧
      CountableKNetwork hi.system.Domain := by
  rw [hi.single_iff_countableKNetwork]
  exact ⟨fun h ↦ ⟨⟨inferInstance, inferInstance⟩, h⟩, And.right⟩

end TopologyByExample.Alpha.Transversal.Separation
