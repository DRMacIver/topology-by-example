/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Levels
public import TopologyByExample.Theorems.FibreInterpolation.Limit

/-!
# Approximation by homeomorphisms preserving every part of a Whitney level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension
open OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]

/-- Approximate an arbitrary homeomorphism in an open graph neighbourhood by one
preserving each part of a continuous partition into proper subcontinua. -/
theorem approximate_by_level (hn : HasNestedSubcontinua X) (hf : FineChains X)
    (u : X ≃ₜ X) {R : Set (X × X)} (ho : IsOpen R) (hu : ∀ x, (x, u x) ∈ R) :
    ∃ (v : X ≃ₜ X) (q : X → NonemptyCompacts X), Continuous q ∧
      (∀ x, x ∈ q x ∧ IsConnected (q x : Set X) ∧ (q x : Set X) ≠ univ) ∧
      (∀ x, q (v x) = q x) ∧ ∀ x, (x, v x) ∈ R := by
  obtain ⟨w, hw, hz, -, hm⟩ := exists_whitney_size X
  have hp : 0 < w ⊤ := by
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    rw [← hz x]
    exact hm (lt_of_le_not_ge le_top fun h ↦ hxy
      ((NonemptyCompacts.mem_singleton y x).mp (h (mem_univ y))).symm)
  have ft : Fibre ((⊤ : NonemptyCompacts X) : Set X) :=
    ⟨isCompact_univ, isConnected_univ, nontrivial_univ.coe_sort,
      hn.of_injective continuous_subtypeVal Subtype.val_injective, hf.restrict isConnected_univ⟩
  have ht : Admits ((⊤ : NonemptyCompacts X) : Set X)
      ((⊤ : NonemptyCompacts X) : Set X) R := by
    let e := Homeomorph.Set.univ X
    exact ⟨(e.trans u).trans e.symm, fun x ↦ hu x⟩
  obtain ⟨t, ht₀, ht₁, hlevel⟩ := high_level hw hm hp
    (ht.near ft ft ho tendsto_id tendsto_id)
  obtain ⟨q, hq, hl⟩ := exists_continuous_level hn w hw hm hz ht₀ ht₁
  obtain ⟨d, hd⟩ := projection_of_level hn hf hm hz ht₀ q hq hl
  have : CompactSpace (range q) := isCompact_iff_compactSpace.mp (isCompact_range hq)
  have he (x : X) : (d.q x).val = q x := by
    exact congrArg Subtype.val ((d.mem x (⟨q x, mem_range_self x⟩ : range q)).mp
      (by rw [hd]; exact (hl x).1))
  have all (b) : Admits (d.part b) (d.part b) R := by
    apply hlevel _ _ (d.good b) (d.good b)
    obtain ⟨_, x, rfl⟩ := b
    rw [hd]
    exact (hl x).2.2
  obtain ⟨v, hv, hr, -⟩ := d.interpolate d (Or.inl rfl) (empty_subset _) hf ho all
  refine ⟨v, q, hq, fun x ↦ ⟨(hl x).1, (hl x).2.1, ?_⟩, ?_, hr⟩
  · intro e
    have et : q x = ⊤ := SetLike.coe_injective e
    exact ht₁.ne ((hl x).2.2.symm.trans (congrArg w et))
  · intro x
    rw [← he, ← he x, hv]

omit [CompactSpace X] [Nontrivial X] in
/-- An autohomeomorphism moving points within their composants preserves each
composant setwise. -/
theorem image_composant (hn : HasNestedSubcontinua X) (u : X ≃ₜ X)
    (hu : ∀ x, u x ∈ composant x) (a : X) : u '' composant a = composant a := by
  have hi := indecomposable_of_nested hn
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact hi.mem_composant_trans hx (hu x)
  · intro hy
    obtain ⟨x, rfl⟩ := u.surjective y
    exact ⟨x, hi.mem_composant_trans hy (mem_composant_symm (hu x)), rfl⟩

end TopologyByExample.FibreInterpolation
