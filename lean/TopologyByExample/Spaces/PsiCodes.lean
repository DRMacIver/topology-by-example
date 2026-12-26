/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiBranches

/-!
# Coding an almost disjoint family in the Cantor space

Characteristic functions turn a pseudonormal Ψ-space into a λ-set
and a normal Ψ-space into a Q-set, as recalled by Rodrigues, Ronchim
and Szeptycki, *Special sets of reals and weak forms of normality
on Isbell–Mrówka spaces*, Section 4.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.PsiPartitions

/-- Infinite intersection with a fixed set of integers is a Gδ test on bits. -/
theorem isGδ_of_recognition {T : Set Bits} {S : Set T} {Z : Set ℕ}
    (h : ∀ x : T, x ∈ S ↔ ({n | x.val n = true} ∩ Z).Infinite) : IsGδ S := by
  let V (n : ℕ) := {x : T | x.val n = true}
  have hv (n : ℕ) : IsOpen (V n) :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply n).comp (show Continuous (Subtype.val : T → Bits)
        from continuous_subtypeVal))
  let U (k : ℕ) := ⋃ n ∈ Z ∩ Ioi k, V n
  have hu (k : ℕ) : IsOpen (U k) := isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hv n
  refine isGδ_iff_eq_iInter_nat.mpr ⟨U, hu, ?_⟩
  ext x
  rw [h x, infinite_iff_exists_gt, mem_iInter]
  constructor
  · intro hi k
    obtain ⟨n, ⟨hn, hz⟩, hkn⟩ := hi k
    exact mem_iUnion₂.mpr ⟨n, ⟨hz, hkn⟩, hn⟩
  intro hi k
  obtain ⟨n, ⟨hz, hkn⟩, hn⟩ := mem_iUnion₂.mp (show x ∈ U k from hi k)
  exact ⟨n, ⟨hn, hz⟩, hkn⟩

namespace Data

variable {I : Type} (A : Data I)

/-- View each member of the family as a point of the Cantor space. -/
def code (i : I) (n : ℕ) : Bool := by
  classical
  exact decide (n ∈ A.trace i)

/-- Recover membership of the natural number from the corresponding bit. -/
theorem code_eq_true {i : I} {n : ℕ} : A.code i n = true ↔ n ∈ A.trace i := by
  classical
  simp [code]

/-- Characteristic functions retain all labels. -/
theorem injective_code : Injective A.code := by
  intro i j e
  apply A.injective
  ext n
  rw [← A.code_eq_true, ← A.code_eq_true, e]

/-- Code the family as a subset of the Cantor space. -/
def codes : Set Bits := range A.code

/-- The set of characteristic functions has the same cardinality as the label set. -/
theorem cardinality_codes : #A.codes = #I := mk_range_eq A.code A.injective_code

/-- Each label gives one point of the coded family. -/
def label (i : I) : A.codes := ⟨A.code i, mem_range_self i⟩

/-- Partitioners in particular recognise the chosen labels by infinite intersection. -/
theorem recognizes_of_partitions {S : Set I} {Z : Set ℕ} (h : A.Partitions S Z) (i : I) :
    i ∈ S ↔ (A.trace i ∩ Z).Infinite :=
  ⟨fun hi ↦ (A.infinite i).inter_of_finite_sdiff (h.1 i hi),
    fun hi ↦ by_contra fun hno ↦ hi (h.2 i hno)⟩

/-- A partitioner makes the corresponding subfamily relatively Gδ. -/
theorem isGδ_of_partitions {S : Set A.codes} {Z : Set ℕ}
    (h : A.Partitions (A.label ⁻¹' S) Z) : IsGδ S := by
  apply isGδ_of_recognition (Z := Z)
  rintro ⟨_, i, rfl⟩
  have he : {n | A.code i n = true} = A.trace i := Set.ext fun _ ↦ A.code_eq_true
  change A.label i ∈ S ↔ ({n | A.code i n = true} ∩ Z).Infinite
  rw [he]
  exact A.recognizes_of_partitions h i

/-- Countable partitions produce a λ-set of characteristic functions. -/
theorem lambdaSet (h : A.CountablySeparated) : LambdaSet A.codes := by
  intro S hs
  have hi : Injective A.label := fun _ _ he ↦ A.injective_code (congrArg Subtype.val he)
  obtain ⟨_, hz⟩ := h _ (hs.preimage hi)
  exact A.isGδ_of_partitions hz

/-- Normality produces a Q-set of characteristic functions. -/
theorem qSet (h : NormalSpace A.Space) : QSet A.codes := by
  intro S
  obtain ⟨_, hz⟩ := A.normalSpace_iff.mp h (A.label ⁻¹' S)
  exact A.isGδ_of_partitions hz

end Data

end TopologyByExample.PsiPartitions
