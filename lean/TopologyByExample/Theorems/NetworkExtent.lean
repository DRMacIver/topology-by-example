/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianExceptionalPoints
public import TopologyByExample.Theorems.CountableSpreadGDelta
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.NetworkExtensions
import Mathlib.Topology.Separation.Connected
import Mathlib.Tactic.TypeStar

/-!
# Countability of locally finite families and networks

Suppose the closure of each singleton meets either the closed points or a
fixed countable set. In a space of countable extent, these points witness
that locally finite families of nonempty sets must be countable.
Countable spread suffices without any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a space of countable extent, suppose each singleton closure contains a closed
point or meets a fixed countable set. Then a locally finite family of nonempty sets
is countable. In particular this holds in T₁ spaces of countable extent. -/
theorem countable_of_locallyFinite_of_countableExtent
    {D : Set X} (hd : D.Countable)
    (ht : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ D)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s))
    {ι : Type*} {f : ι → Set X} (hf : LocallyFinite f) (hne : ∀ i, (f i).Nonempty) :
    Countable ι := by
  choose a ha using hne
  choose p hp hor using fun i ↦ ht (a i)
  have hp' (i : ι) : p i ∈ closure (f i) :=
    closure_mono (singleton_subset_iff.mpr (ha i)) (hp i)
  let I := {i | IsClosed ({p i} : Set X)}
  let P := range (fun i : I ↦ p i)
  have hc : P.Countable := by
    by_contra h
    obtain ⟨x, hx⟩ := he _ h
    have hl : LocallyFinite (fun i : I ↦ ({p i} : Set X)) :=
      (hf.closure.comp_injective Subtype.val_injective).subset fun i ↦
        singleton_subset_iff.mpr (hp' i)
    obtain ⟨y, ⟨hy, i, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx _
      (hl.iInter_compl_mem_nhds (fun i ↦ i.property) x)
    exact mem_iInter₂.mp hy i hne.symm rfl
  refine countable_univ_iff.mp (((hd.union hc).biUnion fun x _ ↦
    (hf.closure.point_finite x).countable).mono ?_)
  intro i _
  refine mem_iUnion₂.mpr ⟨p i, ?_, hp' i⟩
  exact (hor i).symm.imp_right fun hi ↦ ⟨⟨i, hi⟩, rfl⟩

namespace SigmaLocallyFiniteNetwork

variable [SigmaLocallyFiniteNetwork X]

private theorem of_countable_families (hc : ∀ {ι : Type u} {f : ι → Set X},
    LocallyFinite f → (∀ i, (f i).Nonempty) → Countable ι) : CountableNetwork X := by
  obtain ⟨B, hn, hf⟩ := out (X := X)
  refine ⟨⟨_, countable_iUnion fun n ↦ ?_, hn⟩⟩
  let I := {A : B n | (A : Set X).Nonempty}
  have hl : LocallyFinite (fun i : I ↦ i.val.val) :=
    (hf n).comp_injective Subtype.val_injective
  have : Countable I := hc hl (fun i ↦ i.property)
  refine ((countable_range fun i : I ↦ i.val.val).insert ∅).mono fun A ha ↦ ?_
  rcases A.eq_empty_or_nonempty with rfl | h
  · exact mem_insert _ _
  · exact Or.inr ⟨⟨⟨A, ha⟩, h⟩, rfl⟩

/-- Under countable spread the conclusion holds without a separation hypothesis. -/
theorem countable_of_countableSpread [CountableSpread X] : CountableNetwork X :=
  of_countable_families SatG.countable_of_locallyFinite

/-- Countable extent and the closed point test make a σ-locally finite network countable. -/
theorem countable_of_closedPoints {D : Set X} (hd : D.Countable)
    (ht : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ D)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  of_countable_families (countable_of_locallyFinite_of_countableExtent hd ht he)

/-- A countable dispersion set ensures a T₁ complement, so the closed point test applies. -/
theorem countable_of_dispersion [HasCountableDispersionSet X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : TotallyDisconnectedSpace (Dᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr hd
  refine countable_of_closedPoints hc (fun x ↦ ?_) he
  by_cases h : (D ∩ closure ({x} : Set X)).Nonempty
  · obtain ⟨y, hd, hy⟩ := h
    exact ⟨y, hy, Or.inr hd⟩
  have hsub : closure ({x} : Set X) ⊆ Dᶜ := fun y hy hD ↦ h ⟨y, hD, hy⟩
  have hx := subset_closure (mem_singleton x)
  refine ⟨x, hx, Or.inl (isClosed_of_closure_subset ?_)⟩
  intro y hy
  have hs : (⟨x, hsub hx⟩ : (Dᶜ : Set X)) ⤳ ⟨y, hsub hy⟩ :=
    (subtype_specializes_iff _ _).mpr (specializes_iff_mem_closure.mpr hy)
  exact congrArg Subtype.val hs.eq.symm

/-- Countably compact point closures are compact in a space with a σ-locally finite
network, so countable metacompactness suffices. -/
theorem compact_point_closure [CountablyMetacompactSpace X] (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  let K := closure ({x} : Set X)
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
  have : SigmaLocallyFiniteNetwork K := of_isInducing (X := X) .subtypeVal
  have : CountableNetwork K := countable_of_countablyCompact
  have : HereditarilyLindelofSpace K := CountableNetwork.hereditarilyLindelof
  exact isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace

/-- Compact point closures and countably many points with an indistinguishable
partner suffice for the closed point test. -/
theorem countable_of_compact_closures
    (hd : {x : X | ∃ y ≠ x, Inseparable x y}.Countable)
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_closedPoints hd (fun x ↦ ExceptionalClosedPoints.test
    (E := {x : X | ∃ y ≠ x, Inseparable x y})
    (fun _ b ha _ h ↦ Classical.byContradiction fun hn ↦ ha ⟨b, Ne.symm hn, h⟩) x (hc x)) he

section CountableGroup

variable [CountableHomeomorphismGroup X]

/-- Countable homeomorphism group and R₀ separation. -/
theorem countable_of_group_r0 [R0Space X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_compact_closures HomeoGroups.finite_inseparable_points.countable
    (fun _ ↦ isCompact_closure_singleton) he

/-- Countable homeomorphism group and local relative compactness. -/
theorem countable_of_group_local [LocallyRelativelyCompactSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_compact_closures HomeoGroups.finite_inseparable_points.countable
    isCompact_closure_singleton_of_locallyRelativelyCompact he

/-- Countable homeomorphism group and countable metacompactness. -/
theorem countable_of_group_countablyMetacompact [CountablyMetacompactSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_compact_closures HomeoGroups.finite_inseparable_points.countable
    compact_point_closure he

end CountableGroup

section AbelianGroup

variable [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

/-- Abelian homeomorphism group with finitely many orbits and R₀ separation. -/
theorem countable_of_abelian_r0 [R0Space X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_compact_closures AbelianExceptionalPoints.finite_inseparable_points.countable
    (fun _ ↦ isCompact_closure_singleton) he

/-- Abelian homeomorphism group with finitely many orbits and local relative compactness. -/
theorem countable_of_abelian_local [LocallyRelativelyCompactSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_compact_closures AbelianExceptionalPoints.finite_inseparable_points.countable
    isCompact_closure_singleton_of_locallyRelativelyCompact he

/-- Abelian homeomorphism group with finitely many orbits and countable metacompactness. -/
theorem countable_of_abelian_countablyMetacompact [CountablyMetacompactSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  countable_of_compact_closures AbelianExceptionalPoints.finite_inseparable_points.countable
    compact_point_closure he

end AbelianGroup

end SigmaLocallyFiniteNetwork

end TopologyByExample
