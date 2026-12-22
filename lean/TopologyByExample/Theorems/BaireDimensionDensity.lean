/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.TinyBundle001
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Density of countable-dimensional Baire spaces

In a Baire space covered by countably many regular subspaces, the interiors
of their closures have dense union. Each of these open sets has a dense
regular subspace to which the density bound for regular spaces applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample

open Cardinals

variable {X : Type*} [TopologicalSpace X] [CountablePiCharacter X]

/-- Countable π-character passes to a dense subspace of an open set. -/
theorem CountablePiCharacter.of_dense_in_open {s U : Set X} (ho : IsOpen U)
    (hs : s ⊆ U) (hd : U ⊆ closure s) : CountablePiCharacter s := by
  constructor
  intro x
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := CountablePiCharacter.out x.val
  have hc : {b ∈ B | b ⊆ U}.Countable := hn.mono (fun _ h ↦ h.1)
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.preimage (Subtype.val : s → X))⟩
  · rintro _ ⟨b, ⟨hbb, hsub⟩, rfl⟩
    obtain ⟨hbo, y, hy⟩ := hb b hbb
    obtain ⟨z, hz, hzs⟩ := mem_closure_iff.mp (hd (hsub hy)) b hbo hy
    exact ⟨hbo.preimage continuous_subtypeVal, ⟨z, hzs⟩, hz⟩
  · intro V hv hx
    obtain ⟨W, hw, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
    obtain ⟨b, hbb, hsub⟩ := hr (W ∩ U) (hw.inter ho) ⟨hx, hs x.property⟩
    refine ⟨_, mem_image_of_mem _ ⟨hbb, hsub.trans inter_subset_right⟩, ?_⟩
    exact preimage_mono (hsub.trans inter_subset_left)

namespace BaireDimensionDensity

variable [BaireSpace X]

/-- A countable cover by regular subspaces suffices for the regular-space density
bound in a Baire space of countable π-character satisfying the countable chain condition. -/
theorem of_regular_cover (A : ℕ → Set X) (hA : (⋃ n, A n) = univ)
    (hr : ∀ n, RegularSpace (A n))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : density X ≤ 𝔠 := by
  let U (n : ℕ) := interior (closure (A n))
  let B (n : ℕ) := A n ∩ U n
  have hcov : (⋃ n, closure (A n)) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hA x
    exact mem_iUnion.mpr ⟨n, subset_closure hn⟩
  have hdense : Dense (⋃ n, U n) :=
    dense_iUnion_interior_of_closed (fun _ ↦ isClosed_closure) hcov
  have hB (n : ℕ) : U n ⊆ closure (B n) := fun _ h ↦
    isOpen_interior.closure_inter ⟨interior_subset h, h⟩
  have hex (n : ℕ) : ∃ D : Set (B n), Dense D ∧ #D ≤ 𝔠 := by
    have ha : B n ⊆ A n := inter_subset_left
    have hu : B n ⊆ U n := inter_subset_right
    have := hr n
    have : RegularSpace (B n) := (IsEmbedding.inclusion ha).isInducing.regularSpace
    have : CountablePiCharacter (B n) :=
      CountablePiCharacter.of_dense_in_open isOpen_interior hu (hB n)
    have hi : IsDenseInducing (inclusion hu) :=
      ⟨(IsEmbedding.inclusion hu).isInducing, (denseRange_inclusion_iff hu).mpr (hB n)⟩
    exact (density_le_iff aleph0_le_continuum).mp (PiBounds.piDensity
      (ccc_of_isDenseInducing hi (ccc_of_isOpenEmbedding isOpen_interior.isOpenEmbedding_subtypeVal
        hccc)))
  choose D hd hc using hex
  let E (n : ℕ) := Subtype.val '' D n
  refine (density_le_iff aleph0_le_continuum).mpr ⟨⋃ n, E n, ?_, ?_⟩
  · refine fun x ↦ closure_minimal ?_ isClosed_closure (hdense x)
    refine iUnion_subset fun n ↦ (hB n).trans ?_
    exact closure_minimal ((Subtype.dense_iff.mp (hd n)).trans (closure_mono
      (subset_iUnion E n))) isClosed_closure
  have h := mk_iUnion_le_lift E
  simp only [lift_uzero, mk_nat, lift_aleph0] at h
  exact h.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum
    (ciSup_le' fun n ↦ mk_image_le.trans (hc n)))

/-- A countable-dimensional Baire space of countable π-character satisfying
the countable chain condition has a dense set of size at most the continuum. -/
theorem dimensional [CountableDimensionalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : density X ≤ 𝔠 := by
  obtain ⟨A, hA, hz⟩ := CountableDimensionalSpace.out (X := X)
  refine of_regular_cover A hA (fun n ↦ ?_) hccc
  have := hz n
  infer_instance

end BaireDimensionDensity
end TopologyByExample
