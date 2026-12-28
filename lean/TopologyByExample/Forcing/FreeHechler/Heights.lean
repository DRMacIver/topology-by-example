/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Submodel
public import TopologyByExample.Forcing.Unpredictable.GoodModel
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Club many elementary submodels of a finite support book

The first-order data read by the iteration can be included in a single parameter. Any
sufficiently large countable elementary submodel containing it sees the presentation names
and the forcing at all of its stages. Thus the theorem on good heights applies to these
submodels, even for stationary sets from the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Elementary CoherentNormality

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Club many heights are traces of submodels containing any finite list of extra parameters. -/
theorem HasPresentations.heights (h : B.HasPresentations A) (hg : IsGeneric (B.poset B.index_top) G)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ f ∈ (M.extend _ hg).carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f ∧
      ∀ d ∈ aleph1In M.carrier, ClosedUnder (aleph1In M.carrier) f d → ∃ θ K,
        B.Submodel A θ K ∧ (∀ i ∈ aleph1In M.carrier, i ∈ K ↔ i ∈ d) ∧ ∀ x ∈ l, x ∈ K := by
  obtain ⟨z, hz, hmodel⟩ := B.submodel_parameter h.mem l hl
  have hcc : HasAleph2CC M.carrier (B.poset B.index_top) := fun X hX ha ↦
    hasInjectionIn_trans hX omega_mem aleph1In_mem
      (fsIter_hasCCC M B.mem B.func _ B.index_top X hX ha)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨f, hf, hff, hgood⟩ := Unpredictable.exists_good_heights hcc hg
    (B.aleph1_stage B.index_top hg) (xs := [z]) (by simp [hz])
  refine ⟨f, hf, hff, fun d hd hcl ↦ ?_⟩
  obtain ⟨θ, K, hm, hk, -, -, -, hdK, -⟩ := hgood _ hd hcl
  obtain ⟨hs, hL⟩ := hmodel θ K hm (hk z (.head _))
  exact ⟨θ, K, hs, hdK, hL⟩

end TopologyByExample.Forcing.Book
