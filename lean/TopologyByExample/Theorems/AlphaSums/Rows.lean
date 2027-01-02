/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Selection
public import TopologyByExample.Theorems.AlphaChoice.Static
public import TopologyByExample.Theorems.AlphaSupports
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# Infinite selections from rows and static point choices

The restricted ultrafilter condition implies α₃ on the support. In the
presence of a sufficiently regular parametrization of the tests, this
is equivalent to α₄. Both conclusions persist with any iterated timing
ideal containing the finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal TopologicalSpace

namespace TopologyByExample.Alpha

open Timing Choice

variable {X P : Type*} [TopologicalSpace X] {x : X} {D : Set X} {s : ℕ → Set X}
  {J : Set (Set ℕ)}

/-- The basic rule of infinitely many replies is a single P⁺ stage. -/
theorem Timing.iterated_finite : Iterated {I | I.Finite} := by
  have h : Law {I : Set ℕ | I.Finite} :=
    ⟨infinite_univ, fun he hs ↦ Set.Finite.subset hs he, Set.Finite.union, id⟩
  apply iterated_of_pPlus h
  rw [pPlus_iff h]
  intro U _ hu
  obtain ⟨g, hg, hm⟩ := choose_distinct U hu
  refine ⟨fun i ↦ {g i}, fun _ ↦ finite_singleton _, fun i ↦ singleton_subset_iff.mpr (hm i), ?_⟩
  refine (infinite_range_of_injective hg).mono ?_
  rintro _ ⟨i, rfl⟩
  exact mem_iUnion.mpr ⟨i, mem_singleton _⟩

/-- The conclusion for an ordinary matrix, retaining infinite intersections. -/
theorem BisequentialOn.infinite (h : BisequentialOn x D) (hj : Iterated J)
    (hs : Rows x s) (hd : ∀ n, s n ⊆ D) :
    ∃ A ⊆ ⋃ n, s n, Converges x A ∧ {i | (s i ∩ A).Infinite} ∉ J := by
  have hv : available x D s (⋃ n, s n) ∉ J := by
    refine fun hm ↦ hj.law.proper (hj.law.lower ?_ hm)
    intro i _
    exact Tests.not_mem_iff.mpr ⟨s i, fun _ hz ↦
      ⟨hd i hz, hz, mem_iUnion.mpr ⟨i, hz⟩⟩, hs i⟩
  obtain ⟨A, ha, ht⟩ := hj.selection h s _ hv
  exact ⟨A, ha.trans inter_subset_right, ht⟩

/-- Even ordinary infinite timing gives α₃. -/
theorem BisequentialOn.three (h : BisequentialOn x D) : SelectsOn .three x D := by
  intro s hs hd _
  obtain ⟨A, ha, ht, he⟩ := h.infinite iterated_finite hs hd
  have hi : {i | (s i ∩ A).Infinite}.Infinite := he
  obtain ⟨i, hm⟩ := hi.nonempty
  exact ⟨A, ha, (countable_iUnion fun i ↦ (hs i).1).mono ha, hm.mono inter_subset_right, ht, hi⟩

/-- With regular parameters the restricted ultrafilter condition is
equivalent to α₄. -/
theorem TestedBy.four_iff_bisequentialOn [TopologicalSpace P] [SecondCountableTopology P]
    {B : P → Set X} (hb : TestedBy x D B) (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p})
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) :
    SelectsOn .four x D ↔ BisequentialOn x D :=
  ⟨hb.bisequentialOn ho baire, fun h ↦ h.three.weaken (by decide)⟩

/-- A countable list of tests is a special case. -/
theorem CountablyTested.bisequentialOn (h : CountablyTested x D) : BisequentialOn x D := by
  obtain ⟨B, hb⟩ := h
  exact hb.bisequentialOn (fun _ _ ↦ isOpen_discrete _) (fun _ _ ↦ inferInstance)
    (CountablyTested.selectsOn ⟨B, hb⟩ |>.weaken (by decide))

/-- The static choice conclusion needs the ultrafilter condition only
on countable supports. -/
theorem static_of_bisequentialOn (h : ∀ D : Set X, D.Countable → BisequentialOn x D)
    (hj : Iterated J) : Static x (· ∉ J) := by
  apply (static_iff hj.law.proper).mpr
  intro s hs _
  obtain ⟨A, -, ha, hi⟩ := (h _ (countable_iUnion fun i ↦ (hs i).1)).infinite
    hj hs (subset_iUnion s)
  exact ⟨_, rowIdeal.infinite_subset ⟨A, ha, fun _ h ↦ h⟩, hi⟩

/-- Bisequential spaces pass all the iterated timing tests. -/
theorem Bisequential.static (h : Bisequential X) (x : X) (hj : Iterated J) :
    Static x (· ∉ J) :=
  static_of_bisequentialOn (fun D _ ↦ h.on x D) hj

end TopologyByExample.Alpha
