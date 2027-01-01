/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Sequences
import all TopologyByExample.Theorems.AlphaInjection

/-!
# A sufficient condition for interchangeable factors

Read the original sequences in the replacement, and those of the
replacement in the original with a countable family of extra Boolean
tests. Add agreement on α₁.₅ and the existence of nontrivial
sequences. These conditions give identical answers at all five levels
after multiplication by any space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- Comparisons sufficient to replace X by K in products. -/
structure Replacement (X K : Type*) [TopologicalSpace X] [TopologicalSpace K] : Prop where
  /-- The forward comparison reads all convergence tests. -/
  into : Simulates X K
  /-- On the way back we allow a Cantor factor. -/
  back : Simulates K (X × (ℕ → Bool))
  /-- The one individual α-level that needs to be tested separately. -/
  half : Space .half K ↔ Space .half X
  /-- The remaining input to the α₁.₅ formula. -/
  sequence : HasNontrivialConvergentSequence K ↔ HasNontrivialConvergentSequence X

namespace Replacement

variable {X K Z : Type*} [TopologicalSpace X] [TopologicalSpace K] [TopologicalSpace Z]
  {k : Kind}

/-- The two comparisons suffice for each stable level. -/
theorem stable {E : Type} [TopologicalSpace E] (ha : Space .one E)
    (h : Simulates X K) (g : Simulates K (X × E)) (hk : k ≠ .half) :
    Space k K ↔ Space k X :=
  ⟨h.space hk, fun hx ↦ g.space hk (Companion.prod_one hk hx ha)⟩

/-- An external factor can be moved past the auxiliary coordinates. -/
theorem stable_prod {E : Type} [TopologicalSpace E] (ha : Space .one E)
    (h : Simulates X K) (g : Simulates K (X × E)) (hk : k ≠ .half) :
    Space k (Z × K) ↔ Space k (Z × X) :=
  ⟨((Simulates.refl Z).prod h).space hk, fun hx ↦ ((Simulates.refl Z).prod g).space hk
    ((space_iff (Homeomorph.prodAssoc Z X E)).mp (Companion.prod_one hk hx ha))⟩

/-- All five properties agree on a single space and its replacement. -/
theorem profile (h : Replacement X K) (k : Kind) : Space k K ↔ Space k X := by
  by_cases hk : k = .half
  · exact hk ▸ h.half
  exact stable firstCountable h.into h.back hk

/-- Replacement in a binary product with an arbitrary partner. -/
theorem binary [Nonempty X] [Nonempty K] (h : Replacement X K) (Z : Type*)
    [TopologicalSpace Z] (k : Kind) : Space k (Z × K) ↔ Space k (Z × X) := by
  by_cases hk : k = .half
  case neg => exact stable_prod firstCountable h.into h.back hk
  subst k
  rcases isEmpty_or_nonempty Z with he | he
  · exact iff_of_true ⟨fun p ↦ isEmptyElim p.1⟩ ⟨fun p ↦ isEmptyElim p.1⟩
  rw [half_prod_iff, half_prod_iff, h.profile, h.half, h.sequence]

/-- Every non-indiscrete factor has two distinct values. -/
theorem nontrivial (X : Type*) [TopologicalSpace X] [h : NontrivialTopology X] :
    Nontrivial X := by
  obtain ⟨a, b, hab⟩ := h.exists_not_inseparable
  exact ⟨a, b, fun he ↦ hab (he ▸ Inseparable.rfl)⟩

variable {I : Type*} {B C : I → Type*} [∀ i, TopologicalSpace (B i)]
  [∀ i, TopologicalSpace (C i)]

/-- Separate the two groups of coordinates. -/
theorem unzip : Simulates (∀ i, B i × C i) ((∀ i, B i) × (∀ i, C i)) := by
  intro x D hd
  refine ⟨fun p ↦ (fun i ↦ (p i).1, fun i ↦ (p i).2), fun a _ ↦ ?_⟩
  constructor
  · intro ht
    exact (tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp ht i).fst_nhds).prodMk_nhds
      (tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp ht i).snd_nhds)
  intro ht
  exact tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp ht.fst_nhds i).prodMk_nhds
    (tendsto_pi_nhds.mp ht.snd_nhds i)

/-- Move all the extra coordinates to the end. -/
theorem distribute (h : ∀ i, Replacement (B i) (C i)) :
    Simulates (∀ i, C i) ((∀ i, B i) × (I → ℕ → Bool)) :=
  (Simulates.pi fun i ↦ (h i).back).trans unzip

/-- Every subproduct agrees on the existence of nontrivial sequences. -/
theorem sequences [∀ i, NontrivialTopology (B i)] [∀ i, NontrivialTopology (C i)]
    (h : ∀ i, Replacement (B i) (C i)) :
    HasNontrivialConvergentSequence (∀ i, C i) ↔ HasNontrivialConvergentSequence (∀ i, B i) := by
  have : ∀ i, Nontrivial (B i) := fun i ↦ nontrivial _
  have : ∀ i, Nontrivial (C i) := fun i ↦ nontrivial _
  rw [sequence_product_iff, sequence_product_iff]
  exact or_congr Iff.rfl (exists_congr fun i ↦ (h i).sequence)

end Replacement

end TopologyByExample.Alpha
