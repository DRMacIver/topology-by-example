/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArensBridgeTreeLaws
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne

/-!
# Strongly connected biconnected spaces without a dispersion point

We consider the trees of Arens bridges over an arbitrary base for two index sets: the natural
numbers with a free ultrafilter, and `ω₁ × ℕ` with an ultrafilter that contains the complements of
all countable sets. Each has a semiregular version and a version with bare points, which is not
semiregular.

## Main definitions

* `TopologyByExample.ArensTree.Tree`, `ArensTree.BareTree`: the trees with countably many apexes.
* `TopologyByExample.ArensTree.UniformTree`, `ArensTree.BareUniformTree`: the trees with
  uncountably many apexes.

## Main results

* the theorems `separation`, `coverings`, `chains`, `dispersion` and `size` for each tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ArensTree

/-- The tree of Arens bridges over `B`, with one apex for each natural number. -/
def Tree (B : Type*) : Type _ := Space ArensBridge.freeNat false B

/-- The tree of Arens bridges with bare points over `B`, with one apex for each natural number. -/
def BareTree (B : Type*) : Type _ := Space ArensBridge.freeNat true B

/-- The tree of Arens bridges over `B` with uncountably many apexes. -/
def UniformTree (B : Type*) : Type _ := Space UniformUltrafilterOmegaOne.ultra false B

/-- The tree of Arens bridges with bare points over `B` with uncountably many apexes. -/
def BareUniformTree (B : Type*) : Type _ := Space UniformUltrafilterOmegaOne.ultra true B

section Topology

variable (B : Type*) [TopologicalSpace B]

instance : TopologicalSpace (Tree B) := inferInstanceAs (TopologicalSpace (Space _ false B))
instance : TopologicalSpace (BareTree B) := inferInstanceAs (TopologicalSpace (Space _ true B))
instance : TopologicalSpace (UniformTree B) := inferInstanceAs (TopologicalSpace (Space _ false B))
instance : TopologicalSpace (BareUniformTree B) :=
  inferInstanceAs (TopologicalSpace (Space _ true B))

end Topology

section Nontrivial

variable (B : Type*)

private theorem nontrivial {I : Type} (𝒰 : Ultrafilter I) (bare : Bool) :
    Nontrivial (Space 𝒰 bare B) := by
  obtain ⟨i⟩ : Nonempty I := 𝒰.neBot.nonempty
  exact ⟨Space.apex 𝒰 bare B i, Space.child 𝒰 bare B (Space.apex 𝒰 bare B i) i
    ⟨_, left_ne_right⟩, Space.apex_ne_child _ _ _ _ _ _ _⟩

instance : Nontrivial (Tree B) := nontrivial B _ _
instance : Nontrivial (BareTree B) := nontrivial B _ _
instance : Nontrivial (UniformTree B) := nontrivial B _ _
instance : Nontrivial (BareUniformTree B) := nontrivial B _ _

end Nontrivial

private theorem freeNat_free (n : ℕ) : {n}ᶜ ∈ ArensBridge.freeNat :=
  (Set.finite_singleton n).compl_mem_hyperfilter

private theorem ultra_free (i : UniformUltrafilterOmegaOne) :
    {i}ᶜ ∈ UniformUltrafilterOmegaOne.ultra :=
  UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by
    rw [compl_compl]
    exact countable_singleton i)

section Generic

variable {I : Type} {𝒰 : Ultrafilter I} (bare : Bool) (B : Type*) [TopologicalSpace B]

private theorem separation (h : ∀ i, {i}ᶜ ∈ 𝒰) :
    (T1Space B → T1Space (Space 𝒰 bare B)) ∧ (T1Space (Space 𝒰 bare B) → T1Space B) ∧
    (T2Space B → T2Space (Space 𝒰 bare B)) ∧ (T2Space (Space 𝒰 bare B) → T2Space B) ∧
    (T25Space B → T25Space (Space 𝒰 bare B)) ∧ (T25Space (Space 𝒰 bare B) → T25Space B) ∧
    ¬RegularSpace (Space 𝒰 bare B) := by
  have he : IsClosedEmbedding (Space.base 𝒰 bare B) := Space.isClosedEmbedding_base
  exact ⟨fun _ ↦ Space.t1Space h, fun _ ↦ he.isEmbedding.t1Space, fun _ ↦ Space.t2Space h,
    fun _ ↦ he.isEmbedding.t2Space, fun _ ↦ Space.t25Space h,
    fun _ ↦ T25Space.of_injective_continuous he.injective he.continuous, Space.not_regularSpace h⟩

private theorem coverings (h : ∀ i, {i}ᶜ ∈ 𝒰) :
    (MetacompactSpace B → MetacompactSpace (Space 𝒰 bare B)) ∧
    (MetacompactSpace (Space 𝒰 bare B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Space 𝒰 bare B)) ∧
    (CountablyMetacompactSpace (Space 𝒰 bare B) → CountablyMetacompactSpace B) ∧
    ¬CountablyParacompactSpace (Space 𝒰 bare B) ∧
    ¬CountablyCompactSpace (Space 𝒰 bare B) ∧
    (AnticompactSpace B → AnticompactSpace (Space 𝒰 bare B)) ∧
    (AnticompactSpace (Space 𝒰 bare B) → AnticompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Space 𝒰 bare B)) ∧
    (SequentiallyDiscreteSpace (Space 𝒰 bare B) → SequentiallyDiscreteSpace B) ∧
    ¬SequentialSpace (Space 𝒰 bare B) :=
  ⟨Space.metacompactSpace_iff.mpr, Space.metacompactSpace_iff.mp,
    Space.countablyMetacompactSpace_iff.mpr, Space.countablyMetacompactSpace_iff.mp,
    Space.not_countablyParacompactSpace h, Space.not_countablyCompactSpace h,
    (Space.anticompactSpace_iff h).mpr, (Space.anticompactSpace_iff h).mp,
    (Space.sequentiallyDiscreteSpace_iff h).mpr, (Space.sequentiallyDiscreteSpace_iff h).mp,
    Space.not_sequentialSpace h⟩

private theorem dispersion (h : ∀ i, {i}ᶜ ∈ 𝒰) :
    StronglyConnectedSpace (Space 𝒰 bare B) ∧
    (TotallyDisconnectedSpace B → BiconnectedSpace (Space 𝒰 bare B)) ∧
    ¬HasDispersionPoint (Space 𝒰 bare B) ∧ IsMeagre (univ : Set (Space 𝒰 bare B)) :=
  ⟨inferInstance, fun _ ↦ Space.biconnectedSpace h, Space.not_hasDispersionPoint h,
    Space.isMeagre_univ⟩

end Generic

private theorem index_le : #UniformUltrafilterOmegaOne ≤ 𝔠 := by
  change #(OmegaOne × ℕ) ≤ 𝔠
  rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_nat]
  exact (mul_le_mul' aleph_one_le_continuum aleph0_le_continuum).trans continuum_mul_self.le

section Tree

variable (B : Type*) [TopologicalSpace B]

/-- Separation axioms of the tree of Arens bridges. -/
theorem tree_separation :
    (T1Space B → T1Space (Tree B)) ∧ (T1Space (Tree B) → T1Space B) ∧
    (T2Space B → T2Space (Tree B)) ∧ (T2Space (Tree B) → T2Space B) ∧
    (T25Space B → T25Space (Tree B)) ∧ (T25Space (Tree B) → T25Space B) ∧
    ¬RegularSpace (Tree B) ∧ SemiregularSpace (Tree B) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := separation false B freeNat_free
  exact ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, Space.semiregularSpace freeNat_free⟩

/-- Covering properties and sequences in the tree of Arens bridges. -/
theorem tree_coverings :
    (MetacompactSpace B → MetacompactSpace (Tree B)) ∧
    (MetacompactSpace (Tree B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Tree B)) ∧
    (CountablyMetacompactSpace (Tree B) → CountablyMetacompactSpace B) ∧
    ¬CountablyParacompactSpace (Tree B) ∧ ¬CountablyCompactSpace (Tree B) ∧
    (AnticompactSpace B → AnticompactSpace (Tree B)) ∧
    (AnticompactSpace (Tree B) → AnticompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Tree B)) ∧
    (SequentiallyDiscreteSpace (Tree B) → SequentiallyDiscreteSpace B) ∧
    ¬SequentialSpace (Tree B) :=
  coverings false B freeNat_free

/-- Chains of open sets and countable tightness of the tree of Arens bridges. -/
theorem tree_chains :
    (CountablyTightSpace B → CountablyTightSpace (Tree B)) ∧
    (CountablyTightSpace (Tree B) → CountablyTightSpace B) ∧
    ((∀ S : Set (Set (Tree B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Tree B) → Countable B) :=
  ⟨Space.countablyTightSpace_iff.mpr, Space.countablyTightSpace_iff.mp,
    fun h ↦ (Space.countable_of_ccc h).1,
    fun h ↦ (Space.countable_of_lindelofSpace freeNat_free h).1⟩

/-- Connectedness of the tree of Arens bridges. -/
theorem tree_dispersion :
    StronglyConnectedSpace (Tree B) ∧
    (TotallyDisconnectedSpace B → BiconnectedSpace (Tree B)) ∧
    (TotallyDisconnectedSpace B → HasCountableDispersionSet (Tree B)) ∧
    ¬HasDispersionPoint (Tree B) ∧ IsMeagre (univ : Set (Tree B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := dispersion false B freeNat_free
  exact ⟨h₁, h₂, fun _ ↦ Space.hasCountableDispersionSet freeNat_free, h₃, h₄⟩

/-- Cardinality of the tree of Arens bridges. -/
theorem tree_size (B : Type*) :
    (Countable B → Countable (Tree B)) ∧ (Countable (Tree B) → Countable B) ∧
    (#B = 𝔠 → #(Tree B) = 𝔠) ∧ (#(Tree B) = 𝔠 → #B = 𝔠) ∧
    (#B < 𝔠 → #(Tree B) < 𝔠) ∧ (#(Tree B) < 𝔠 → #B < 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(Tree B) ≤ 2 ^ 𝔠) ∧ (#(Tree B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) := by
  have h₁ : #B ≤ #(Tree B) := mk_le_of_injective (Space.base_injective _ _ _)
  have h₂ : #(Tree B) ≤ max #B ℵ₀ := (Space.mk_le _ _ _).trans
    (max_le (max_le ((lift_le_aleph0.mpr mk_le_aleph0).trans (le_max_right _ _)) (le_max_left _ _))
      (le_max_right _ _))
  have hlt (h : #B < 𝔠) : #(Tree B) < 𝔠 := h₂.trans_lt (max_lt h aleph0_lt_continuum)
  have hle {κ : Cardinal} (hκ : 𝔠 ≤ κ) (h : #B ≤ κ) : #(Tree B) ≤ κ :=
    h₂.trans (max_le h (aleph0_le_continuum.trans hκ))
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ (hle le_rfl h.le).antisymm (h ▸ h₁),
    fun h ↦ (h ▸ h₁).antisymm (not_lt.mp fun h' ↦ (hlt h').ne h), hlt, h₁.trans_lt,
    hle (cantor 𝔠).le, h₁.trans⟩
  · exact mk_le_aleph0_iff.mp (h₂.trans (max_le (mk_le_aleph0_iff.mpr h) le_rfl))
  · exact mk_le_aleph0_iff.mp (h₁.trans (mk_le_aleph0_iff.mpr h))

end Tree

section BareTree

variable (B : Type*) [TopologicalSpace B]

/-- Separation axioms of the tree of Arens bridges with bare points. -/
theorem bareTree_separation :
    (T1Space B → T1Space (BareTree B)) ∧ (T1Space (BareTree B) → T1Space B) ∧
    (T2Space B → T2Space (BareTree B)) ∧ (T2Space (BareTree B) → T2Space B) ∧
    (T25Space B → T25Space (BareTree B)) ∧ (T25Space (BareTree B) → T25Space B) ∧
    ¬RegularSpace (BareTree B) ∧ ¬SemiregularSpace (BareTree B) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := separation true B freeNat_free
  exact ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, Space.not_semiregularSpace freeNat_free⟩

/-- Covering properties and sequences in the tree of Arens bridges with bare points. -/
theorem bareTree_coverings :
    (MetacompactSpace B → MetacompactSpace (BareTree B)) ∧
    (MetacompactSpace (BareTree B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (BareTree B)) ∧
    (CountablyMetacompactSpace (BareTree B) → CountablyMetacompactSpace B) ∧
    ¬CountablyParacompactSpace (BareTree B) ∧ ¬CountablyCompactSpace (BareTree B) ∧
    (AnticompactSpace B → AnticompactSpace (BareTree B)) ∧
    (AnticompactSpace (BareTree B) → AnticompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (BareTree B)) ∧
    (SequentiallyDiscreteSpace (BareTree B) → SequentiallyDiscreteSpace B) ∧
    ¬SequentialSpace (BareTree B) :=
  coverings true B freeNat_free

/-- Chains of open sets and countable tightness of the tree of Arens bridges with bare points. -/
theorem bareTree_chains :
    (CountablyTightSpace B → CountablyTightSpace (BareTree B)) ∧
    (CountablyTightSpace (BareTree B) → CountablyTightSpace B) ∧
    ((∀ S : Set (Set (BareTree B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (BareTree B) → Countable B) :=
  ⟨Space.countablyTightSpace_iff.mpr, Space.countablyTightSpace_iff.mp,
    fun h ↦ (Space.countable_of_ccc h).1,
    fun h ↦ (Space.countable_of_lindelofSpace freeNat_free h).1⟩

/-- Connectedness of the tree of Arens bridges with bare points. -/
theorem bareTree_dispersion :
    StronglyConnectedSpace (BareTree B) ∧
    (TotallyDisconnectedSpace B → BiconnectedSpace (BareTree B)) ∧
    (TotallyDisconnectedSpace B → HasCountableDispersionSet (BareTree B)) ∧
    ¬HasDispersionPoint (BareTree B) ∧ IsMeagre (univ : Set (BareTree B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := dispersion true B freeNat_free
  exact ⟨h₁, h₂, fun _ ↦ Space.hasCountableDispersionSet freeNat_free, h₃, h₄⟩

/-- Cardinality of the tree of Arens bridges with bare points. -/
theorem bareTree_size (B : Type*) :
    (Countable B → Countable (BareTree B)) ∧ (Countable (BareTree B) → Countable B) ∧
    (#B = 𝔠 → #(BareTree B) = 𝔠) ∧ (#(BareTree B) = 𝔠 → #B = 𝔠) ∧
    (#B < 𝔠 → #(BareTree B) < 𝔠) ∧ (#(BareTree B) < 𝔠 → #B < 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(BareTree B) ≤ 2 ^ 𝔠) ∧ (#(BareTree B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) := by
  have h₁ : #B ≤ #(BareTree B) := mk_le_of_injective (Space.base_injective _ _ _)
  have h₂ : #(BareTree B) ≤ max #B ℵ₀ := (Space.mk_le _ _ _).trans
    (max_le (max_le ((lift_le_aleph0.mpr mk_le_aleph0).trans (le_max_right _ _)) (le_max_left _ _))
      (le_max_right _ _))
  have hlt (h : #B < 𝔠) : #(BareTree B) < 𝔠 := h₂.trans_lt (max_lt h aleph0_lt_continuum)
  have hle {κ : Cardinal} (hκ : 𝔠 ≤ κ) (h : #B ≤ κ) : #(BareTree B) ≤ κ :=
    h₂.trans (max_le h (aleph0_le_continuum.trans hκ))
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ (hle le_rfl h.le).antisymm (h ▸ h₁),
    fun h ↦ (h ▸ h₁).antisymm (not_lt.mp fun h' ↦ (hlt h').ne h), hlt, h₁.trans_lt,
    hle (cantor 𝔠).le, h₁.trans⟩
  · exact mk_le_aleph0_iff.mp (h₂.trans (max_le (mk_le_aleph0_iff.mpr h) le_rfl))
  · exact mk_le_aleph0_iff.mp (h₁.trans (mk_le_aleph0_iff.mpr h))

end BareTree

section UniformTree

variable (B : Type*) [TopologicalSpace B]

/-- Separation axioms of the uniform tree of Arens bridges. -/
theorem uniformTree_separation :
    (T1Space B → T1Space (UniformTree B)) ∧ (T1Space (UniformTree B) → T1Space B) ∧
    (T2Space B → T2Space (UniformTree B)) ∧ (T2Space (UniformTree B) → T2Space B) ∧
    (T25Space B → T25Space (UniformTree B)) ∧ (T25Space (UniformTree B) → T25Space B) ∧
    ¬RegularSpace (UniformTree B) ∧ SemiregularSpace (UniformTree B) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := separation false B ultra_free
  exact ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, Space.semiregularSpace ultra_free⟩

/-- Covering properties and sequences in the uniform tree of Arens bridges. -/
theorem uniformTree_coverings :
    (MetacompactSpace B → MetacompactSpace (UniformTree B)) ∧
    (MetacompactSpace (UniformTree B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (UniformTree B)) ∧
    (CountablyMetacompactSpace (UniformTree B) → CountablyMetacompactSpace B) ∧
    ¬CountablyParacompactSpace (UniformTree B) ∧ ¬CountablyCompactSpace (UniformTree B) ∧
    (AnticompactSpace B → AnticompactSpace (UniformTree B)) ∧
    (AnticompactSpace (UniformTree B) → AnticompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (UniformTree B)) ∧
    (SequentiallyDiscreteSpace (UniformTree B) → SequentiallyDiscreteSpace B) ∧
    ¬SequentialSpace (UniformTree B) :=
  coverings false B ultra_free

/-- Chains of open sets and countable tightness of the uniform tree of Arens bridges. -/
theorem uniformTree_chains :
    ¬CountablyTightSpace (UniformTree B) ∧
    ¬(∀ S : Set (Set (UniformTree B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧ ¬LindelofSpace (UniformTree B) := by
  have hI : ¬Countable UniformUltrafilterOmegaOne := fun _ ↦
    UniformUltrafilterOmegaOne.notMem_ultra_of_countable (to_countable univ) univ_mem
  exact ⟨Space.not_countablyTightSpace fun _ ↦
    UniformUltrafilterOmegaOne.notMem_ultra_of_countable,
    fun h ↦ hI (Space.countable_of_ccc h).2,
    fun h ↦ hI (Space.countable_of_lindelofSpace ultra_free h).2⟩

/-- Connectedness of the uniform tree of Arens bridges. -/
theorem uniformTree_dispersion :
    StronglyConnectedSpace (UniformTree B) ∧
    (TotallyDisconnectedSpace B → BiconnectedSpace (UniformTree B)) ∧
    ¬HasCountableDispersionSet (UniformTree B) ∧ IsMeagre (univ : Set (UniformTree B)) := by
  obtain ⟨h₁, h₂, -, h₃⟩ := dispersion false B ultra_free
  refine ⟨h₁, h₂, fun ⟨D, hc, hD⟩ ↦ Space.not_isTotallyDisconnected_compl ultra_free ?_ hD, h₃⟩
  refine UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl ?_
  refine ((hc.image Space.root).preimage (Option.some_injective _)).mono fun i hi ↦ ?_
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hi
  obtain ⟨x, hx, h⟩ := hi
  exact ⟨x, hx, h⟩

/-- Cardinality of the uniform tree of Arens bridges. -/
theorem uniformTree_size (B : Type*) :
    (#B ≤ 𝔠 → #(UniformTree B) ≤ 𝔠) ∧ (#(UniformTree B) ≤ 𝔠 → #B ≤ 𝔠) ∧
    (#B = 𝔠 → #(UniformTree B) = 𝔠) ∧
    (#(UniformTree B) < 𝔠 → #B < 𝔠) ∧ (#B ≤ 2 ^ 𝔠 → #(UniformTree B) ≤ 2 ^ 𝔠) ∧
    (#(UniformTree B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) := by
  have h₁ : #B ≤ #(UniformTree B) := mk_le_of_injective (Space.base_injective _ _ _)
  have h₂ {κ : Cardinal} (hκ : 𝔠 ≤ κ) (h : #B ≤ κ) : #(UniformTree B) ≤ κ :=
    (Space.mk_le _ _ _).trans (max_le (max_le ((lift_le_continuum.mpr index_le).trans hκ) h)
      (aleph0_le_continuum.trans hκ))
  have hc : 𝔠 ≤ 2 ^ 𝔠 := (cantor 𝔠).le
  exact ⟨h₂ le_rfl, h₁.trans, fun h ↦ (h₂ le_rfl h.le).antisymm (h ▸ h₁), h₁.trans_lt, h₂ hc,
    h₁.trans⟩

end UniformTree

section BareUniformTree

variable (B : Type*) [TopologicalSpace B]

/-- Separation axioms of the uniform tree of Arens bridges with bare points. -/
theorem bareUniformTree_separation :
    (T1Space B → T1Space (BareUniformTree B)) ∧ (T1Space (BareUniformTree B) → T1Space B) ∧
    (T2Space B → T2Space (BareUniformTree B)) ∧ (T2Space (BareUniformTree B) → T2Space B) ∧
    (T25Space B → T25Space (BareUniformTree B)) ∧ (T25Space (BareUniformTree B) → T25Space B) ∧
    ¬RegularSpace (BareUniformTree B) ∧ ¬SemiregularSpace (BareUniformTree B) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := separation true B ultra_free
  exact ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, Space.not_semiregularSpace ultra_free⟩

/-- Covering properties and sequences in the uniform tree of Arens bridges with bare points. -/
theorem bareUniformTree_coverings :
    (MetacompactSpace B → MetacompactSpace (BareUniformTree B)) ∧
    (MetacompactSpace (BareUniformTree B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (BareUniformTree B)) ∧
    (CountablyMetacompactSpace (BareUniformTree B) → CountablyMetacompactSpace B) ∧
    ¬CountablyParacompactSpace (BareUniformTree B) ∧ ¬CountablyCompactSpace (BareUniformTree B) ∧
    (AnticompactSpace B → AnticompactSpace (BareUniformTree B)) ∧
    (AnticompactSpace (BareUniformTree B) → AnticompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (BareUniformTree B)) ∧
    (SequentiallyDiscreteSpace (BareUniformTree B) → SequentiallyDiscreteSpace B) ∧
    ¬SequentialSpace (BareUniformTree B) :=
  coverings true B ultra_free

/-- Chains of open sets and countable tightness of the uniform tree of Arens bridges with bare
points. -/
theorem bareUniformTree_chains :
    ¬CountablyTightSpace (BareUniformTree B) ∧
    ¬(∀ S : Set (Set (BareUniformTree B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧ ¬LindelofSpace (BareUniformTree B) := by
  have hI : ¬Countable UniformUltrafilterOmegaOne := fun _ ↦
    UniformUltrafilterOmegaOne.notMem_ultra_of_countable (to_countable univ) univ_mem
  exact ⟨Space.not_countablyTightSpace fun _ ↦
    UniformUltrafilterOmegaOne.notMem_ultra_of_countable,
    fun h ↦ hI (Space.countable_of_ccc h).2,
    fun h ↦ hI (Space.countable_of_lindelofSpace ultra_free h).2⟩

/-- Connectedness of the uniform tree of Arens bridges with bare points. -/
theorem bareUniformTree_dispersion :
    StronglyConnectedSpace (BareUniformTree B) ∧
    (TotallyDisconnectedSpace B → BiconnectedSpace (BareUniformTree B)) ∧
    ¬HasCountableDispersionSet (BareUniformTree B) ∧ IsMeagre (univ : Set (BareUniformTree B)) := by
  obtain ⟨h₁, h₂, -, h₃⟩ := dispersion true B ultra_free
  refine ⟨h₁, h₂, fun ⟨D, hc, hD⟩ ↦ Space.not_isTotallyDisconnected_compl ultra_free ?_ hD, h₃⟩
  refine UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl ?_
  refine ((hc.image Space.root).preimage (Option.some_injective _)).mono fun i hi ↦ ?_
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hi
  obtain ⟨x, hx, h⟩ := hi
  exact ⟨x, hx, h⟩

/-- Cardinality of the uniform tree of Arens bridges with bare points. -/
theorem bareUniformTree_size (B : Type*) :
    (#B ≤ 𝔠 → #(BareUniformTree B) ≤ 𝔠) ∧ (#(BareUniformTree B) ≤ 𝔠 → #B ≤ 𝔠) ∧
    (#B = 𝔠 → #(BareUniformTree B) = 𝔠) ∧
    (#(BareUniformTree B) < 𝔠 → #B < 𝔠) ∧ (#B ≤ 2 ^ 𝔠 → #(BareUniformTree B) ≤ 2 ^ 𝔠) ∧
    (#(BareUniformTree B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) := by
  have h₁ : #B ≤ #(BareUniformTree B) := mk_le_of_injective (Space.base_injective _ _ _)
  have h₂ {κ : Cardinal} (hκ : 𝔠 ≤ κ) (h : #B ≤ κ) : #(BareUniformTree B) ≤ κ :=
    (Space.mk_le _ _ _).trans (max_le (max_le ((lift_le_continuum.mpr index_le).trans hκ) h)
      (aleph0_le_continuum.trans hκ))
  have hc : 𝔠 ≤ 2 ^ 𝔠 := (cantor 𝔠).le
  exact ⟨h₂ le_rfl, h₁.trans, fun h ↦ (h₂ le_rfl h.le).antisymm (h ▸ h₁), h₁.trans_lt, h₂ hc,
    h₁.trans⟩

end BareUniformTree

end TopologyByExample.ArensTree
