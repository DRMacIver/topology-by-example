/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelConcentration
public import TopologyByExample.Spaces.MichaelDiscrete
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.CoverGames

/-!
# Lindelöf and Rothberger Michael modifications

With countably many retained points, Lindelöfness and the Rothberger
property both reduce to concentration. In an uncountable Lindelöf
example the retained points form a closed set that is not a Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open CoverGames

/-- Every space concentrated on a countable subset is Rothberger. -/
theorem rothberger_of_concentrated {Y : Type*} [TopologicalSpace Y] {D : Set Y}
    (hc : D.Countable) (ho : ∀ U : Set Y, IsOpen U → D ⊆ U → Uᶜ.Countable) :
    Wins .point .one .sequence Y := by
  classical
  rcases isEmpty_or_nonempty Y with he | he
  · exact markov_of_countable.strategic.selection
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hc
  suffices hs : ∀ U : ℕ → Set (Set Y), (∀ n, Legal .point (U n)) →
      ∃ f : ℕ → Set Y, (∀ n, f n ∈ U n) ∧ ∀ y : Y, ∃ n, y ∈ f n by
    choose! f hm hf using hs
    refine ⟨fun U n ↦ {f U n}, fun U V n h ↦ ?_, fun U h ↦ ⟨fun n ↦ ?_, ?_⟩⟩
    · rw [show U = V from funext fun i ↦ h i trivial]
    · exact ⟨singleton_subset_iff.mpr (hm U h n), _, rfl⟩
    rintro _ ⟨y, rfl⟩
    obtain ⟨n, hn⟩ := hf U h y
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
  intro U hu
  choose V hm hv using fun n (p : Y) ↦ pick p (U n) (hu n)
  let A := ⋃ n, V (2*n) (e n)
  have ha : IsOpen A := isOpen_iUnion fun _ ↦ (hu _).2.1 _ (hm _ _)
  have hd : D ⊆ A := by
    intro y hy
    obtain ⟨n, rfl⟩ := he hy
    exact mem_iUnion.mpr ⟨n, hv _ _⟩
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp (ho A ha hd)
  refine ⟨fun n ↦ V n (if n % 2 = 0 then e (n / 2) else g (n / 2)), fun n ↦ hm _ _, ?_⟩
  intro y
  by_cases hy : y ∈ A
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    refine ⟨2*n, ?_⟩
    dsimp only
    rwa [ite_eq_left (show 2*n % 2 = 0 by omega), show 2*n / 2 = n by omega]
  obtain ⟨n, rfl⟩ := hg hy
  refine ⟨2*n+1, ?_⟩
  dsimp only
  rw [ite_eq_right (show ¬(2*n+1) % 2 = 0 by omega), show (2*n+1) / 2 = n by omega]
  exact hv _ _

variable {X : Type} [TopologicalSpace X] {D L : Set X}

/-- The retained points form a closed subspace. -/
theorem closed_keep : IsClosed (range (keep L : D → _)) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun p hp hd ↦ ?_)
  exact (hp ⟨⟨out p, hd⟩, injective_out rfl⟩).elim

/-- The complement of a neighbourhood of D is closed and discrete. -/
theorem concentrated_of_lindelof [LindelofSpace (Space D L)] : Concentrated D L := by
  refine concentrated_iff.mpr fun U ho hu ↦ ?_
  apply ho.isClosed_compl.isLindelof.countable_of_isDiscrete
  apply discrete_of_subset
  exact fun p hp hd ↦ hp (hu ⟨⟨out p, hd⟩, injective_out rfl⟩)

/-- Concentration on the countable retained part gives the Rothberger property. -/
theorem rothberger (hc : D.Countable) (h : Concentrated D L) :
    Wins .point .one .sequence (Space D L) := by
  have : Countable D := hc.to_subtype
  exact rothberger_of_concentrated (countable_range _) (concentrated_iff.mp h)

/-- The ambient concentration criterion for Lindelöfness. -/
theorem lindelof_iff (hc : D.Countable) :
    LindelofSpace (Space D L) ↔ Concentrated D L :=
  ⟨fun _ ↦ concentrated_of_lindelof, fun h ↦ menger_lindelof (rothberger hc h).finite⟩

/-- With countably many retained points, Lindelöfness suffices for Rothberger. -/
theorem rothberger_iff (hc : D.Countable) :
    Wins .point .one .sequence (Space D L) ↔ LindelofSpace (Space D L) :=
  ⟨fun h ↦ menger_lindelof h.finite, fun _ ↦ rothberger hc concentrated_of_lindelof⟩

/-- The closed retained subset cannot be Gδ when its neighbourhoods have countable
complement but the subset itself does not. -/
theorem not_gdeltaSpace (hi : ¬(isolated D L).Countable) (h : Concentrated D L) :
    ¬GDeltaSpace (Space D L) := by
  intro hg
  obtain ⟨U, hu, he⟩ := (hg.out (closed_keep (D := D) (L := L))).eq_iInter_nat
  have ht := countable_iUnion fun n ↦ concentrated_iff.mp h _ (hu n)
    (he ▸ iInter_subset U n)
  rw [← compl_iInter, ← he] at ht
  refine hi (ht.mono ?_)
  rintro _ hp ⟨d, rfl⟩
  exact hp d.property

end TopologyByExample.MichaelModification
