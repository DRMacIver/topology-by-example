/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Small dispersion sets in hereditarily Lindelöf spaces

An intersection of closed Gδ sets in a hereditarily Lindelöf space
is again a closed Gδ. The least such set containing a given point
is connected. On deleting a countable dispersion set, this gives
Gδ points, so the countable spread bound applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.DispersionCardinality

variable {X : Type*} [TopologicalSpace X] [HereditarilyLindelofSpace X]

/-- Every point of a hereditarily Lindelöf space belongs to a connected closed Gδ set. -/
theorem connected_gdelta (x : X) :
    ∃ F : Set X, x ∈ F ∧ IsClosed F ∧ IsGδ F ∧ IsConnected F := by
  let I := {S : Set X // x ∈ S ∧ IsClosed S ∧ IsGδ S}
  have : Nonempty I := ⟨⟨univ, mem_univ x, isClosed_univ, isOpen_univ.isGδ⟩⟩
  let F := ⋂ i : I, i.val
  have hx : x ∈ F := mem_iInter.mpr fun i ↦ i.property.1
  have hc : IsClosed F := isClosed_iInter fun i ↦ i.property.2.1
  have hg : IsGδ F := by
    have hcov : Fᶜ ⊆ ⋃ i : I, i.valᶜ := by simp [F]
    obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof Fᶜ).indexed_countable_subcover
      (fun i : I ↦ i.valᶜ) (fun i ↦ i.property.2.1.isOpen_compl) hcov
    have he : F = ⋂ n, (f n).val := by
      refine Subset.antisymm (subset_iInter fun n ↦ iInter_subset _ (f n)) fun y hy ↦ ?_
      by_contra hn
      obtain ⟨n, h⟩ := mem_iUnion.mp (hf hn)
      exact h (mem_iInter.mp hy n)
    rw [he]
    exact IsGδ.iInter fun n ↦ (f n).property.2.2
  refine ⟨F, hx, hc, hg, ⟨x, hx⟩, ?_⟩
  intro U V hu hv hs hU hV
  by_contra hn
  have shrink (U V : Set X) (hu : IsOpen U) (hv : IsOpen V) (hs : F ⊆ U ∪ V)
      (he : ¬ (F ∩ (U ∩ V)).Nonempty) (h : x ∈ U) (hne : (F ∩ V).Nonempty) : False := by
    have hclosed : IsClosed (F ∩ U) := by
      have heq : F ∩ U = F ∩ Vᶜ := Subset.antisymm
        (fun y hy ↦ ⟨hy.1, fun hv ↦ he ⟨y, hy.1, hy.2, hv⟩⟩)
        (fun _ hy ↦ ⟨hy.1, (hs hy.1).resolve_right hy.2⟩)
      exact heq.symm ▸ hc.inter hv.isClosed_compl
    obtain ⟨y, hy, hyv⟩ := hne
    exact he ⟨y, hy, (mem_iInter.mp hy ⟨F ∩ U, ⟨hx, h⟩, hclosed, hg.inter hu.isGδ⟩).2, hyv⟩
  rcases hs hx with h | h
  · exact shrink U V hu hv hs hn h hV
  · exact shrink V U hv hu (by rwa [union_comm]) (by rwa [inter_comm V U]) h hU

/-- Points of hereditarily Lindelöf totally disconnected spaces are Gδ. -/
theorem gdelta [TotallyDisconnectedSpace X] (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨F, hx, -, hg, h⟩ := connected_gdelta x
  rwa [← h.isPreconnected.subsingleton.eq_singleton_of_mem hx]

/-- A countable dispersion set gives the continuum bound under hereditary Lindelöfness. -/
theorem cardinality [HasCountableDispersionSet X] : #X ≤ 𝔠 := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : TotallyDisconnectedSpace (Dᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr ht
  have : CountableSpread (Dᶜ : Set X) := countableSpread_of_hereditarilyLindelof
  have hsize : #(Dᶜ : Set X) ≤ 𝔠 := PiBounds.spread gdelta
  have h := mk_union_le D Dᶜ
  rw [union_compl_self, mk_univ] at h
  exact h.trans ((add_le_add ((le_aleph0_iff_set_countable.mpr hd).trans aleph0_le_continuum)
    hsize).trans_eq (add_eq_self aleph0_le_continuum))

end TopologyByExample.DispersionCardinality
