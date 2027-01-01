/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Spectrum
public import TopologyByExample.Theorems.AlphaTiming.Local
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Which global spectra of timing rules occur?

For a final Fubini factor of Fin, every downward closed collection
in the Katětov order is the exact spectrum on some space when 𝔭 = 𝔠.
Each excluded ideal contributes one countable component which excludes
precisely its upper set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

/-- Downward closure among the proper ideals containing Fin. -/
def Downward (F : Set (Set (Set ℕ))) : Prop :=
  ∀ I J, Law I → Law J → Below I J → J ∈ F → I ∈ F

private theorem four_sum {ι : Type} {Z : ι → Type} [∀ i, TopologicalSpace (Z i)]
    (h : ∀ i, Space .four (Z i)) : Space .four (Σ i, Z i) := by
  constructor
  intro y
  apply static_infinite.mp
  exact (static_sum infinite_univ).mpr (fun i z ↦ static_infinite.mpr ((h i).out z)) y

private theorem sum_models {ι : Type} (i₀ : ι) (h : pseudoIntersectionNumber = 𝔠)
    (G : ι → Set (Set ℕ)) (hg : ∀ i, Law (G i)) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ T2Space X ∧ Space .four X ∧
      ∀ J, Law J → ((∀ x : X, Static x (· ∉ fubini J)) ↔ ∀ i, ¬ Below (G i) J) := by
  choose Z t x hx h₄ hs using fun i ↦ spectrum h (hg i)
  let _ : ∀ i, TopologicalSpace (Z i) := t
  have : ∀ i, T2Space (Z i) := fun i ↦ (hx i).hausdorff
  refine ⟨Σ i, Z i, inferInstance, ⟨⟨i₀, x i₀⟩⟩, inferInstance, four_sum h₄, fun J hj ↦ ?_⟩
  rw [static_sum (law_fubini hj).proper]
  exact forall_congr' fun i ↦ hs i J hj

private theorem finite_static {P : Set ℕ → Prop} (hp : P univ) (x : Unit) :
    Static x P := by
  refine (Choice.static_iff hp).mpr fun _ hs _ ↦ ?_
  exact ((hs 0).2.1 (Set.toFinite _)).elim

/-- The possible global spectra of the infinite-intersection principles
are precisely the Katětov lower sets. All can be realized on nonempty
Hausdorff α₄ spaces. -/
theorem global_iff (h : pseudoIntersectionNumber = 𝔠) (F : Set (Set (Set ℕ))) :
    Downward F ↔ ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ Space .four X ∧
        ∀ J, Law J → (J ∈ F ↔ ∀ x : X, Static x (· ∉ fubini J)) := by
  constructor
  · intro hd
    by_cases he : ∃ I, Law I ∧ I ∉ F
    · obtain ⟨I, hi⟩ := he
      let ι := {J // Law J ∧ J ∉ F}
      obtain ⟨X, t, hx, ht, h₄, hs⟩ := sum_models (⟨I, hi⟩ : ι) h Subtype.val
        fun i ↦ i.property.1
      refine ⟨X, t, hx, ht, h₄, fun J hj ↦ ?_⟩
      rw [hs J hj]
      exact ⟨fun hJ i hb ↦ i.property.2 (hd _ J i.property.1 hj hb hJ),
        fun hn ↦ by_contra fun h ↦ hn ⟨J, hj, h⟩ (Below.refl J)⟩
    refine ⟨Unit, inferInstance, inferInstance, inferInstance, ⟨fun x ↦ ?_⟩, fun J hj ↦ ?_⟩
    · exact static_infinite.mp (finite_static infinite_univ x)
    exact ⟨fun _ ↦ finite_static (law_fubini hj).proper, fun _ ↦ by_contra fun h ↦ he ⟨J, hj, h⟩⟩
  rintro ⟨X, t, -, -, -, hs⟩ I J hi hj hb hJ
  exact (hs I hi).mpr fun x ↦ static_of_below (law_fubini hi) (law_fubini hj) hb.fubini
    ((hs J hj).mp hJ x)

end TopologyByExample.Alpha.Timing
