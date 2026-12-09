/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0434.Tightness
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable tightness and countable character as cardinal-function bounds

The open-problem catalogue states tightness and character conditions through the cardinal
functions `topTightness` and `topCharacter`, while the library's spaces record them through the
classes `CountablyTightSpace` and `FirstCountableTopology`. This file proves that the two
formulations agree at `ℵ₀`.

## Main statements

* `topTightness_le_aleph0_iff`: `t(X) ≤ ℵ₀` exactly when `X` is countably tight.
* `topCharacterAt_le_aleph0_iff`: `χ(x, X) ≤ ℵ₀` exactly when the neighbourhood filter of `x`
  is countably generated.
* `topCharacter_le_aleph0_iff`: `χ(X) ≤ ℵ₀` exactly when `X` is first countable.
* `aleph0_lt_topCharacter_iff`: `ℵ₀ < χ(X)` exactly when `X` is not first countable.

No nonemptiness assumption is needed: the character of the empty space is `0`, and the empty
space is first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4634

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The tightness of a space is at most `ℵ₀` exactly when the space is countably tight. -/
theorem topTightness_le_aleph0_iff : topTightness X ≤ ℵ₀ ↔ CountablyTightSpace X := by
  rw [TbeOp0434.topTightness_le_iff]
  constructor
  · intro h
    refine ⟨fun A x hx => ?_⟩
    obtain ⟨B, hBA, hB, hxB⟩ := h A x hx
    exact ⟨B, hBA, le_aleph0_iff_set_countable.1 hB, hxB⟩
  · intro h A x hx
    obtain ⟨B, hBA, hB, hxB⟩ := h.out A x hx
    exact ⟨B, hBA, le_aleph0_iff_set_countable.2 hB, hxB⟩

/-- The character of a space at a point is at most `ℵ₀` exactly when the neighbourhood filter
of that point is countably generated. -/
theorem topCharacterAt_le_aleph0_iff {x : X} :
    topCharacterAt X x ≤ ℵ₀ ↔ (𝓝 x).IsCountablyGenerated := by
  set S := {κ : Cardinal.{u} | ∃ ℬ : Set (Set X),
    (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ}
  have hS : S.Nonempty :=
    ⟨_, {U | IsOpen U ∧ x ∈ U}, fun _ hU => hU, fun U hU hxU => ⟨U, ⟨hU, hxU⟩, subset_rfl⟩, rfl⟩
  constructor
  · intro hle
    obtain ⟨ℬ, hℬ, hbase, hcard⟩ := csInf_mem hS
    have hcount : ℬ.Countable :=
      le_aleph0_iff_set_countable.1 (hcard.trans_le hle)
    have hbasis : (𝓝 x).HasBasis (· ∈ ℬ) id :=
      (nhds_basis_opens x).to_hasBasis
        (fun U ⟨hxU, hU⟩ => hbase U hU hxU)
        (fun V hV => ⟨V, ⟨(hℬ V hV).2, (hℬ V hV).1⟩, subset_rfl⟩)
    exact (HasCountableBasis.mk hbasis hcount).isCountablyGenerated
  · intro _
    obtain ⟨u, hu, hanti⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    have hmem : #(range u) ∈ S := by
      refine ⟨range u, ?_, ?_, rfl⟩
      · rintro _ ⟨n, rfl⟩
        exact ⟨(hu n).2, (hu n).1⟩
      · intro U hU hxU
        obtain ⟨n, -, hn⟩ := hanti.toHasBasis.mem_iff.1 (hU.mem_nhds hxU)
        exact ⟨u n, mem_range_self n, hn⟩
    exact (csInf_le' hmem).trans (le_aleph0_iff_set_countable.2 (countable_range u))

/-- The character of a space is at most `ℵ₀` exactly when the space is first countable. -/
theorem topCharacter_le_aleph0_iff : topCharacter X ≤ ℵ₀ ↔ FirstCountableTopology X := by
  rw [topCharacter, ciSup_le_iff' bddAbove_of_small]
  simp only [topCharacterAt_le_aleph0_iff]
  exact ⟨fun h => ⟨h⟩, fun h => h.nhds_generated_countable⟩

/-- The character of a space is uncountable exactly when the space is not first countable. -/
theorem aleph0_lt_topCharacter_iff : ℵ₀ < topCharacter X ↔ ¬ FirstCountableTopology X := by
  rw [← topCharacter_le_aleph0_iff, not_le]

end TopologyByExample.OpenProblems.Solutions.TbeOp4634
