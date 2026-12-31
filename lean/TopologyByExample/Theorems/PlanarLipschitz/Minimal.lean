/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Order.Zorn

/-!
# Minimal forward invariant compact sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.PlanarLipschitz

variable {X : Type*} [TopologicalSpace X] [T2Space X] {S : Set X} {f : X → X}

/-- Every nonempty forward invariant compact set of a continuous map
contains one on which the map is onto and every forward orbit is dense. -/
theorem minimal_invariant (hc : IsCompact S) (hne : S.Nonempty)
    (hf : ContinuousOn f S) (hm : MapsTo f S S) :
    ∃ M ⊆ S, M.Nonempty ∧ IsCompact M ∧ MapsTo f M M ∧ f '' M = M ∧
      ∀ x ∈ M, closure (range fun n : ℕ ↦ f^[n] x) = M := by
  let P := {A : Set X | A.Nonempty ∧ IsCompact A ∧ MapsTo f A A}
  have hs : S ∈ P := ⟨hne, hc, hm⟩
  have hl (c : Set (Set X)) (h : c ⊆ P) (hch : IsChain (· ⊆ ·) c) (hn : c.Nonempty) :
      ∃ A ∈ P, ∀ B ∈ c, A ⊆ B := by
    have : Nonempty c := hn.to_subtype
    have hk (A : Set X) (ha : A ∈ c) : IsCompact A := (h ha).2.1
    have he := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      (show IsChain (· ⊇ ·) c from hch.symm).directedOn (fun _ ha ↦ (h ha).1)
      hk (fun A ha ↦ (hk A ha).isClosed)
    obtain ⟨B, hb⟩ := hn
    have hcl := isClosed_sInter fun A ha ↦ (hk A ha).isClosed
    have hco := (hk B hb).of_isClosed_subset hcl (sInter_subset_of_mem hb)
    refine ⟨⋂₀ c, ⟨he, hco, ?_⟩, fun _ ha ↦ sInter_subset_of_mem ha⟩
    intro x hx
    exact mem_sInter.mpr fun A ha ↦ (h ha).2.2 (mem_sInter.mp hx A ha)
  obtain ⟨M, hsub, hmin⟩ := zorn_superset_nonempty P hl S hs
  obtain ⟨hn, hk, hi⟩ := hmin.prop
  refine ⟨M, hsub, hn, hk, hi, ?_, ?_⟩
  · refine Subset.antisymm hi.image_subset (hmin.2 ?_ hi.image_subset)
    refine ⟨hn.image _, hk.image_of_continuousOn (hf.mono hsub), ?_⟩
    exact fun _ h ↦ mem_image_of_mem _ (hi.image_subset h)
  · intro x hx
    let A := range fun n : ℕ ↦ f^[n] x
    have ha : A ⊆ M := range_subset_iff.mpr fun n ↦ hi.iterate n hx
    have hac := closure_minimal ha hk.isClosed
    have hma : MapsTo f A A := by
      rintro _ ⟨n, rfl⟩
      exact ⟨n + 1, iterate_succ_apply' f n x⟩
    exact Subset.antisymm hac (hmin.2
      ⟨(range_nonempty _).closure, hk.of_isClosed_subset isClosed_closure hac,
        hma.closure_of_continuousOn (hf.mono (hac.trans hsub))⟩ hac)

end TopologyByExample.PlanarLipschitz
