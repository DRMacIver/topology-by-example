/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Saturated
public import TopologyByExample.Theorems.CofiniteTorus.Invariant
import TopologyByExample.Theorems.CofiniteTorus.Projection
import TopologyByExample.Theorems.CofiniteTopology
import Mathlib.Topology.LocalAtTarget

/-!
# Deletion in cofinite mapping tori

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v w

variable {X : Type u} [TopologicalSpace X] [NowhereLocallyCompactSpace X] {g : X ≃ₜ X}
  {ι : Type v} [Infinite ι] {K S : Set (Space g ι)}

omit [Infinite ι] in
/-- Every subspace with infinite vertical traces remains nowhere locally compact. -/
theorem nowhere_of_vertical (h : ∀ x, {t | fold g ι (x, t) ∈ S}.Infinite) :
    NowhereLocallyCompactSpace S := by
  have : NowhereLocallyCompactSpace (fold g ι ⁻¹' S) :=
    nowhere_source (open_fst fun x ↦ CofiniteTopology.dense_of_infinite (h x))
      (continuous_fst.comp continuous_subtypeVal)
  exact nowhere_image ((proper_fold g ι).restrictPreimage S)
    (S.restrictPreimage_surjective (surjective_fold g ι))

/-- Compact deletions cannot destroy the extension property while infinitely
many points remain in every fibre. -/
theorem extension_off_compact {Y : Type w} [TopologicalSpace Y] [T2Space Y]
    (hk : IsCompact K) (h : ∀ x, {t | fold g ι (x, t) ∉ K}.Infinite)
    {F : (Kᶜ : Set (Space g ι)) → Y} (hf : Continuous F) :
    ∃! G : Space g ι → Y, Continuous G ∧ ∀ p : (Kᶜ : Set (Space g ι)), G p.val = F p := by
  have hd : Dense {x | Space.vertex x ∈ Kᶜ} := by
    refine (full_dense hk).mono ?_
    intro x hx
    exact hx start
  exact extension h hd hf

omit [NowhereLocallyCompactSpace X] in
/-- A finite deletion leaves infinitely many points on each section. -/
theorem vertical_of_finite (hk : K.Finite) (x : X) :
    {t | fold g ι (x, t) ∉ K}.Infinite := by
  have hi : Injective (Space.edge (g := g) (ι := ι) x) := fun i j h ↦ (Space.edge.inj h).2
  have hm : Injective (middle (ι := ι)) := by
    intro i j h
    simpa [middle] using h
  apply ((hk.preimage hi.injOn).infinite_compl.image hm.injOn).mono
  rintro _ ⟨i, hi, rfl⟩
  exact hi

/-- Deleting any nonempty finite set destroys countable paracompactness,
provided the base also has countable closed pseudocharacter. -/
theorem not_countablyParacompact_off_finite (hc : CountableClosedPseudocharacter X)
    (hk : K.Finite) (hne : K.Nonempty) :
    ¬CountablyParacompactSpace (Kᶜ : Set (Space g ι)) := by
  intro h
  obtain ⟨p, hp⟩ := hne
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_fold g ι p
  obtain ⟨u, hu⟩ := (vertical_of_finite hk x).nonempty
  exact saturated_of_countablyParacompact hc (full_dense hk.isCompact) x u hu t hp

/-- If all continuous Hausdorff-valued maps are constant on the torus, they
stay constant after any finite deletion. -/
theorem constant_off_finite {Y : Type w} [TopologicalSpace Y] [T2Space Y]
    (hk : K.Finite) (h : ∀ G : Space g ι → Y, Continuous G → ∀ p q, G p = G q)
    {F : (Kᶜ : Set (Space g ι)) → Y} (hf : Continuous F)
    (p q : (Kᶜ : Set (Space g ι))) : F p = F q := by
  obtain ⟨G, ⟨hg, he⟩, -⟩ := extension_off_compact hk.isCompact (vertical_of_finite hk) hf
  exact (he p).symm.trans ((h G hg p.val q.val).trans (he q))

/-- A nonempty finite deletion destroys countable paracompactness, but preserves
nowhere local compactness and the unique extension of Hausdorff-valued maps. -/
theorem finite_deletion (hc : CountableClosedPseudocharacter X)
    (hk : K.Finite) (hne : K.Nonempty) :
    ¬CountablyParacompactSpace (Kᶜ : Set (Space g ι)) ∧
      NowhereLocallyCompactSpace (Kᶜ : Set (Space g ι)) ∧
      ∀ (Y : Type w) [TopologicalSpace Y] [T2Space Y] (F : (Kᶜ : Set (Space g ι)) → Y),
        Continuous F → ∃! G : Space g ι → Y,
          Continuous G ∧ ∀ p : (Kᶜ : Set (Space g ι)), G p.val = F p :=
  ⟨not_countablyParacompact_off_finite hc hk hne,
    nowhere_of_vertical (S := Kᶜ) (vertical_of_finite hk),
    fun _ _ _ _ hF ↦ extension_off_compact hk.isCompact (vertical_of_finite hk) hF⟩

end TopologyByExample.CofiniteTorus
