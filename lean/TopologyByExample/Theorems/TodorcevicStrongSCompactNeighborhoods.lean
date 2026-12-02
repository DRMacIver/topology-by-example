/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSRecursiveTopology
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Compactness of the actual recursive neighbourhoods

Ordinal induction proves compactness. An open set covering the target covers
a finite-prefix neighbourhood. All but finitely many meeting cells lie in
that prefix; the exceptional portions are closed subsets of earlier compact
neighbourhoods. Consequently the constructed topology has a compact clopen
countable neighbourhood basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS.Space

variable (u g : OmegaOne → ℕ → ℕ)

/-- Every recursively defined neighbourhood is compact in the actual constructed topology. -/
theorem isCompact_recursiveSet (hu : Function.Injective u) (b : OmegaOne) :
    IsCompact (neighborhood u g b) := by
  classical
  induction b using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h b ih =>
    apply isCompact_of_finite_subcover
    intro ι U hU hcover
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hcover (self_mem_recursiveSet u g b))
    obtain ⟨n, _, hn⟩ := (hasBasis_nhds u g b).mem_iff.1 ((hU j).mem_nhds hj)
    let S := {c | c ∈ meetingSet u g b ∧ u c ∉ PiNat.cylinder (u b) n}
    let piece (c : OmegaOne) : Set (Space u g) :=
      neighborhood u g c ∩ (fun x : Space u g ↦ u x) ⁻¹' ambientCell u g b c
    have hpiece (c : OmegaOne) (hc : c ∈ S) : IsCompact (piece c) :=
      (ih c hc.1.1).inter_right
        ((isClopen_ambientCell u g b c).isClosed.preimage (continuous_code u g))
    have hpiece_sub (c : OmegaOne) (hc : c ∈ S) : piece c ⊆ neighborhood u g b := by
      intro x hx
      exact (mem_recursiveSet u g b x).2 (Or.inr ⟨c, hc.1, hx⟩)
    have hK : IsCompact (⋃ c ∈ S, piece c) :=
      (finite_meetingSet_outside_cylinder u g hu b n).isCompact_biUnion hpiece
    have hKcover : (⋃ c ∈ S, piece c) ⊆ ⋃ i, U i := by
      intro x hx
      obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 hx
      exact hcover (hpiece_sub c hc hxc)
    obtain ⟨J, hJ⟩ := hK.elim_finite_subcover U hU hKcover
    refine ⟨insert j J, ?_⟩
    intro x hx
    by_cases hxn : u x ∈ PiNat.cylinder (u b) n
    · exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_self _ _, hn ⟨hx, hxn⟩⟩
    · rcases (mem_recursiveSet u g b x).1 hx with rfl | ⟨c, hc, hxc, hxcell⟩
      · exact False.elim (hxn (PiNat.self_mem_cylinder _ _))
      · have hcS : c ∈ S := ⟨hc, fun hcn ↦ hxn
          (ambientCell_subset_target_cylinder u g hu hc hcn hxcell)⟩
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hJ (mem_iUnion₂.2 ⟨c, hcS, hxc, hxcell⟩))
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Every finite-prefix restriction of a recursive neighbourhood is compact. -/
theorem isCompact_basic (hu : Function.Injective u) (b : Space u g) (n : ℕ) :
    IsCompact (basic u g b n) := by
  apply (isCompact_recursiveSet u g hu b).inter_right
  apply IsClosed.preimage (continuous_code u g)
  rw [PiNat.cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ ↦ isClosed_singleton

/-- The actual recursive basis consists of clopen sets. -/
theorem isClopen_basic (hu : Function.Injective u) (b : Space u g) (n : ℕ) :
    IsClopen (basic u g b n) := by
  let := t2Space u g hu
  exact ⟨(isCompact_basic u g hu b n).isClosed, isOpen_basic u g b n⟩

/-- The recursive topology is locally compact when its ambient code is injective. -/
theorem locallyCompactSpace (hu : Function.Injective u) : LocallyCompactSpace (Space u g) :=
  .of_hasBasis (hasBasis_nhds u g) (fun b n _ ↦ isCompact_basic u g hu b n)

/-- The recursive topology is zero-dimensional when its ambient code is injective. -/
theorem zeroDimensionalSpace (hu : Function.Injective u) : ZeroDimensionalSpace (Space u g) :=
  .of_isTopologicalBasis
    (by rintro _ ⟨b, n, rfl⟩; exact isClopen_basic u g hu b n)
    (isTopologicalBasis_basic u g)

end TopologyByExample.TodorcevicStrongS.Space
