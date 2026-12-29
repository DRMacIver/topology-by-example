/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Locate

/-!
# Preservation of approximation by earlier terms

For a term beyond the cut, every strengthening is itself a witness to high attachments for
its tuple. Hence a compatible matching term can be found below the cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B H R : ZFSet.{u}}

/-- The finite free set poset satisfies the criterion for matches among earlier terms. -/
theorem Good.hits_left (h : Good V B H) (hR : R ∈ V) (ht : Blocks V R) :
    Hits (poset hR) B H (fun i j ↦ j ∈ i) := by
  intro n hn J hJ hs hu f hf hff p hp hpf
  obtain ⟨δ, hδ, -, hd⟩ := (h.dense n hn).locate hR ht h.mem h.marks
    (trans omega_mem hn) hJ hs hf hp zero_mem_aleph1
  obtain ⟨i, hi, hδi⟩ := hu δ hδ
  obtain ⟨ξ, hξ, hδξ, hw⟩ := hd _ (apply_mem_codomain hff hi)
  have hiP := apply_mem_codomain hpf hi
  refine ⟨i, hi, _, hiP, .refl hiP, ξ, hξ, fun t ht hti D hD he ↦ ?_⟩
  have htf := (mem_poset.mp ht).1
  have hF : t \ δ ∈ finSubsetsIn V (aleph1In V) :=
    mem_finSubsetsIn_of_subset aleph1In_mem htf fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  have hte : t ∩ δ ∪ (t \ δ) = t := by
    ext x
    simp only [ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff]
    tauto
  have ha : Attached V R p (t ∩ δ) i (t \ δ) := by
    unfold Attached
    rw [hte]
    exact ⟨ht, (le_iff.mp hti).2.2⟩
  obtain ⟨k, hk⟩ := ((mem_finSubsetsIn aleph1In_mem).mp hF).2.2
  have hhigh (η) (hη : η ∈ δ) : i ∈ high V J (zfNat k) (Attached V R p (t ∩ δ)) η :=
    ZFSet.mem_sep.mpr ⟨hi, _, hF, fun _ hx hy ↦
      (ZFSet.mem_sdiff.mp hx).2 (mem_aleph1In_trans hδ hy hη), hk, ha⟩
  obtain ⟨j, hj, hjδ, hm, hc⟩ := hw t ht ⟨_, zfNat_mem_omega k, fun η hη ↦
    Approx.of_mem (fun _ hj ↦ hs (ZFSet.mem_sep.mp hj).1) (hhigh η hη)⟩ D hD he
  exact ⟨j, hj, mem_aleph1In_trans hξ hjδ hδξ, mem_aleph1In_trans (hs hi) hjδ hδi, hm, hc⟩

end TopologyByExample.Forcing.LabelCovers
