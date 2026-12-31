/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethBinary
public import TopologyByExample.Theorems.AlphaProductsNoethTransfer
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The branch-closed Noetherian space fails α₂

At the one-letter word zero, sets of coded increasing words converge
exactly when each branch of increasing words meets them finitely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AlmostDisjointNoetherianNat

private theorem coded_convergence (A : Set (Finset ℕ)) :
    Alpha.Tree.Admissible A ↔
      Alpha.Converges (⟨[false]⟩ : AlmostDisjointNoetherianNat) (code '' A) := by
  constructor
  · intro ha U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    rcases isClosed_iff.mp ho.isClosed_compl with he | ⟨F, S, hf, he⟩
    · exact ((show (⟨[false]⟩ : AlmostDisjointNoetherianNat) ∈ Vᶜ by rw [he]; trivial) hx).elim
    have hfin g : (code '' A ∩ branch g).Finite := by
      refine ((ha {j | g (j + 1) = true}).image code).subset ?_
      rintro _ ⟨⟨d, hd, rfl⟩, hg⟩
      exact ⟨d, ⟨hd, ((code_on_branch _ _).mp hg).2⟩, rfl⟩
    refine (hf.union (S.finite_toSet.biUnion fun g _ ↦ hfin g)).subset fun w hw ↦ ?_
    have hw' : w ∈ Vᶜ := fun h ↦ hw.2 (hv h)
    rw [he] at hw'
    rcases hw' with h | h
    · exact .inl h
    obtain ⟨g, hg, h⟩ := mem_iUnion₂.mp h
    exact .inr (mem_iUnion₂.mpr ⟨g, hg, hw.1, h⟩)
  intro hc x
  have hclosed : IsClosed (branch (path x)) :=
    isClosed_iff.mpr (.inr ⟨∅, {path x}, finite_empty, by simp⟩)
  refine ((hc _ (hclosed.isOpen_compl.mem_nhds (path_misses x))).preimage
    code_injective.injOn).subset ?_
  exact fun d hd ↦ ⟨mem_image_of_mem _ hd.1, fun h ↦ h ((code_on_path d x).mpr hd.2)⟩

/-- The increasing-word test prevents the second property on the binary tree. -/
theorem not_alpha_two : ¬Alpha.Space .two AlmostDisjointNoetherianNat := by
  intro h
  apply Alpha.Tree.negative
  let f : Alpha.Tree.Point → AlmostDisjointNoetherianNat := code
  refine Alpha.of_convergence_test (X := Alpha.Tree.Point) h (x := (∅ : Finset ℕ))
    (y := ⟨[false]⟩) (f := f) ?_ code_injective ?_
  · exact fun z hz ho ↦ (hz (mem_singleton_iff.mp ho).symm).elim
  intro A
  exact (Alpha.Tree.converges_iff A).trans (coded_convergence A)

end TopologyByExample.AlmostDisjointNoetherianNat
