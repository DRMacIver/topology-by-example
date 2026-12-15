/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# An anticompact Lindelöf space of weight greater than `𝔠` (TBE-OP-10546)

The witness is the cocountable topology on `Set ℝ`, a set of cardinality `2 ^ 𝔠`. It is
anticompact and Lindelöf for every underlying set. Its weight exceeds `𝔠`: given a base `B`,
every point `x` is missed by some nonempty member of `B` contained in the open set `{x}ᶜ`, and the
complement of a nonempty open set is countable, so the space is covered by `#B` countable sets.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10546

/-- The cocountable topology on a set of cardinality `2 ^ 𝔠`. -/
abbrev Space : Type := CocountableTopology (Set ℝ)

/-- Every base of the cocountable topology on a space with at least two points covers the space
by the complements of its nonempty members. -/
theorem card_le_of_isTopologicalBasis {X : Type} [Nontrivial X]
    {B : Set (Set (CocountableTopology X))}
    (hB : IsTopologicalBasis B) : #(CocountableTopology X) ≤ #B * ℵ₀ := by
  classical
  let f : B → Set (CocountableTopology X) := fun b ↦
    if (b : Set (CocountableTopology X)).Nonempty then (b : Set (CocountableTopology X))ᶜ else ∅
  have hcover : (univ : Set (CocountableTopology X)) ⊆ ⋃ b, f b := by
    intro x _
    obtain ⟨y, hyx⟩ := exists_ne x
    obtain ⟨b, hbB, hyb, hbx⟩ :=
      hB.exists_subset_of_mem_open (a := y) (u := {x}ᶜ) hyx isOpen_compl_singleton
    refine mem_iUnion.2 ⟨⟨b, hbB⟩, ?_⟩
    have hb : b.Nonempty := ⟨y, hyb⟩
    simp only [f, hb, ↓reduceIte, mem_compl_iff]
    exact fun hxb ↦ hbx hxb rfl
  have hf : ∀ b, #(f b) ≤ ℵ₀ := by
    intro b
    by_cases hb : (b : Set (CocountableTopology X)).Nonempty
    · simp only [f, hb, ↓reduceIte]
      exact mk_le_aleph0_iff.2
        ((CocountableTopology.isOpen_iff.1 (hB.isOpen b.property)) hb).to_subtype
    · simp [f, hb]
  calc #(CocountableTopology X) = #(univ : Set (CocountableTopology X)) := mk_univ.symm
    _ ≤ #(⋃ b, f b) := mk_le_mk_of_subset hcover
    _ ≤ #B * ⨆ b, #(f b) := mk_iUnion_le f
    _ ≤ #B * ℵ₀ := by
        gcongr
        exact ciSup_le' hf

/-- The cocountable topology on `Set ℝ` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hcard⟩
  have h := card_le_of_isTopologicalBasis hB
  have h2 : #Space ≤ 𝔠 := by
    refine h.trans (le_trans ?_ continuum_mul_aleph0.le)
    gcongr
  have h3 : #Space = 2 ^ 𝔠 := by
    rw [← mk_congr (CocountableTopology.of (X := Set ℝ)), mk_set, mk_real]
  rw [h3] at h2
  exact (cantor 𝔠).not_ge h2

/-- Resolution of `TBE-OP-10546`: the cocountable topology on `Set ℝ` is anticompact and Lindelöf
and does not have weight at most `𝔠`. -/
theorem curated100Frontier10546 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10546 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10546
