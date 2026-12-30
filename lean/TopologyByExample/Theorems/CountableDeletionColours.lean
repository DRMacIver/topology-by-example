/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.OmegaResolvable
import TopologyByExample.Spaces.OmittingAlephTwo.Recursion

/-!
# Disjoint dense sets after countable deletions

In a second-countable space with no nonempty countable open set, assign distinct points
to requests indexed by a basic open set, a colour and a countable ordinal. Every colour
survives all countable deletions in each nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CountableDeletion

open OmittingAlephTwo

variable {X : Type} [TopologicalSpace X]

/-- The countable-deletion refinement is ω-resolvable if the original space has a countable
base and every nonempty open set is uncountable. -/
theorem omegaResolvable [SecondCountableTopology X]
    (hl : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable) :
    OmegaResolvableSpace (CountableDeletion X) := by
  let R := (countableBasis X) × ℕ × Idx
  have hr : #R ≤ ℵ₁ := mk_prod_one (mk_le_aleph0.trans (aleph0_le_aleph _))
    (mk_prod_one (mk_le_aleph0.trans (aleph0_le_aleph _)) mk_idx.le)
  obtain ⟨p, hi, hp⟩ := distinct_representatives (fun r : R ↦ r.1.val) hr fun r ↦
    hl _ (isOpen_of_mem_countableBasis r.1.property) (nonempty_of_mem_countableBasis r.1.property)
  let D (n : ℕ) : Set (CountableDeletion X) := {x | ∃ b a, p (b, n, a) = out x}
  refine ⟨D, fun n ↦ dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ ↦ ?_, ?_⟩
  · obtain ⟨V, hv, hxv, C, hc, hs⟩ := isOpenIff.mp ho x hx
    obtain ⟨B, hb, -, hbv⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hxv hv
    let b : countableBasis X := ⟨B, hb⟩
    have inj : Injective (fun a ↦ p (b, n, a)) :=
      fun _ _ e ↦ congrArg (fun r : R ↦ r.2.2) (hi e)
    obtain ⟨a, -, ha⟩ := not_subset.mp (fun h ↦ idx_uncountable ((hc.preimage inj).mono h))
    exact ⟨mk (p (b, n, a)), hs _ (hbv (hp (b, n, a))) ha, b, a, rfl⟩
  · intro n m hnm
    refine disjoint_left.mpr ?_
    rintro x ⟨b, a, he⟩ ⟨b', a', he'⟩
    exact hnm (congrArg (fun r : R ↦ r.2.1) (hi (he.trans he'.symm)))

end TopologyByExample.CountableDeletion
