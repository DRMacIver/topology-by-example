/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.FirstFibres
public import TopologyByExample.Theorems.AlphaQuotients.DeleteTips
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Countable changes of a family leave strong product tests unchanged

If two almost disjoint families agree up to countably many members,
their compactifications have exactly the same strongly Fréchet
products. Pass to their common part by two proper maps, with
countable compact fibres on each side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha

/-- Proper maps from Hausdorff spaces with countable fibres automatically
have first-countable fibres. -/
theorem FirstFibres.of_countable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] {f : X → Y} (hp : IsProperMap f) (hs : Function.Surjective f)
    (hc : ∀ y, (f ⁻¹' {y}).Countable) : FirstFibres f := by
  refine ⟨hp, hs, fun y ↦ ?_⟩
  have : Countable (f ⁻¹' {y}) := hc y
  have : CompactSpace (f ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp (hp.isCompact_preimage isCompact_singleton)
  have : SecondCountableTopology (f ⁻¹' {y}) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  infer_instance

namespace Psi

variable {A B : Set (Set ℕ)}

/-- Deletion of countably many tips gives a proper presentation with
first-countable fibres. -/
theorem firstFibres (ha : IsAlmostDisjointFamily A) (hs : B ⊆ A)
    (hc : (A \ B).Countable) :
    ∃ q : OnePoint (PsiSpace A) → OnePoint (PsiSpace B), FirstFibres q := by
  have := PsiSpace.t2Space ha.finite_inter
  obtain ⟨q, hp, hq, hf⟩ := countable_deletion ha hs hc
  exact ⟨q, FirstFibres.of_countable hp hq hf⟩

/-- Changing countably many members does not affect strong Fréchet
selection after multiplication by any fixed partner. -/
theorem countable_change (ha : IsAlmostDisjointFamily A) (hb : IsAlmostDisjointFamily B)
    (hab : (A \ B).Countable) (hba : (B \ A).Countable)
    (Z : Type*) [TopologicalSpace Z] :
    StronglyFrechetUrysohn (OnePoint (PsiSpace A) × Z) ↔
      StronglyFrechetUrysohn (OnePoint (PsiSpace B) × Z) := by
  have := PsiSpace.t2Space ha.finite_inter
  have := PsiSpace.t2Space hb.finite_inter
  have hc : (A \ (A ∩ B)).Countable := by
    apply hab.mono
    exact fun _ h ↦ ⟨h.1, fun he ↦ h.2 ⟨h.1, he⟩⟩
  have hd : (B \ (A ∩ B)).Countable := by
    apply hba.mono
    exact fun _ h ↦ ⟨h.1, fun he ↦ h.2 ⟨he, h.1⟩⟩
  obtain ⟨p, hp⟩ := firstFibres ha inter_subset_left hc
  obtain ⟨q, hq⟩ := firstFibres hb inter_subset_right hd
  exact (hp.product_iff Z).trans (hq.product_iff Z).symm

end Psi

end TopologyByExample.Alpha
