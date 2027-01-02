/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Projection
public import TopologyByExample.Theorems.AlphaRigidity.Compression
public import TopologyByExample.Theorems.AlphaRigidity.Slots

/-!
# Simultaneous sections through the derivative

All zero-floor traces contain a height-zero marker at every level.
Representing an entire finite level on each sufficiently late block
provides a section through every tip. An injective enumeration inside
one fixed vertical column supplies the section through infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha.PrefixIntervals

open Ellentuck PsiPartitions Orthogonal

variable {I : Type} {T : Set Bits} (e : I ↪ T) (f : I → ℕ → ℕ) {r : ℕ → ℕ}

/-- Copying each ground point finitely often preserves the extension
of the branch labels to a continuous injection. -/
theorem expanded_injection (q : Copies) (hr : ∀ k, r k ≤ k) :
    ∃ g : (q.expand (family e f hr)).Space → Bits × Bits, Continuous g ∧ Injective g := by
  apply (q.expand (family e f hr)).continuous_injection_of_labels
    (u := groundLabel ∘ q.base) (Subtype.val_injective.comp e.injective)
  exact fun i U ho h ↦ Fibres.finite_preimage q.finite (limit_groundLabel e f hr i U ho h)

/-- A finite set of markers at level n. -/
private def markers (n : ℕ) := (fun p ↦ Nat.pair p 0) '' codes n

private theorem finite_markers (n : ℕ) : (markers n).Finite :=
  (finite_codes n).image _

private theorem disjoint_markers : Pairwise (Disjoint on markers) := by
  have h (n) : markers n ⊆ level n := by
    rintro _ ⟨p, hp, rfl⟩
    simpa only [level, mem_ofPred_eq, Nat.unpair_pair] using hp
  exact fun i j hij ↦ (disjoint_levels hij).mono (h i) (h j)

/-- For the zero-floor family choose finite expansions on which the
prescribed block sizes give sections through the entire derivative. -/
theorem exists_sections [Infinite I] (hr : Tendsto r atTop atTop) :
    let A := family e f (r := fun _ ↦ 0) Nat.zero_le
    let p := Copies.weighted r
    ∃ q : Copies, ∀ z, p.toSequence (q.expand A) z = ∞ →
      ∃ s : OnePoint ℕ → (q.expand A).compactum,
        Continuous s ∧ RightInverse s (p.toSequence (q.expand A)) ∧ s ∞ = z := by
  intro A p
  let t := (infinite_level 0).natEmbedding _
  have ht : Injective (Subtype.val ∘ t) := Subtype.val_injective.comp t.injective
  obtain ⟨q, k, -, h⟩ := Copies.blocks hr finite_markers disjoint_markers ht
  let D := q.base ⁻¹' level 0
  refine ⟨q, p.sections (q.expand A) ?_ (D := D) ?_ ?_⟩
  · intro i
    filter_upwards [h] with n hn
    obtain ⟨a, ha, he⟩ := hn (Nat.pair (prefixCode (e i).val (k n)) 0)
      (.inr (mem_image_of_mem _ (mem_range_self (e i).val)))
    refine ⟨a, ?_, ha⟩
    change q.base a ∈ A.trace i
    rw [he]
    exact mem_iUnion.mpr ⟨k n, 0, ⟨le_rfl, Nat.zero_le _⟩, rfl⟩
  · rintro _ ⟨i, rfl⟩
    exact Fibres.finite_preimage q.finite
      (avoids_level e f (r := fun _ ↦ 0) 0 _ (mem_range_self i))
  filter_upwards [h] with n hn
  obtain ⟨a, ha, he⟩ := hn _ (mem_insert _ _)
  exact ⟨a, show q.base a ∈ level 0 by rw [he]; exact (t n).property, ha⟩

end TopologyByExample.Alpha.PrefixIntervals
