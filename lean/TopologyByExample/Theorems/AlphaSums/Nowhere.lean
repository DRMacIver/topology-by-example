/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Vendor.TallIdealPart01
public import TopologyByExample.Theorems.AlphaControl.Rank
import Mathlib.Data.List.Infix

/-!
# The nowhere dense ideal of the Baire tree

Number the nodes by the innings. A set of innings is positive if its
nodes are dense above a stem. The earlier digits of a node are written
on the right, so passing to an extension means adding a prefix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- Every stem has an extension beyond which all nodes are missing. -/
def nwd (e : ℕ ≃ List ℕ) : Set (Set ℕ) :=
  {S | ∀ v, ∃ w, v <:+ w ∧ ∀ i ∈ S, ¬ w <:+ e i}

variable (e : ℕ ≃ List ℕ)

/-- Positivity means density above some stem. -/
theorem not_mem_nwd {S : Set ℕ} :
    S ∉ nwd e ↔ ∃ v, ∀ w, v <:+ w → ∃ i ∈ S, w <:+ e i := by
  simp only [nwd, mem_ofPred_eq, not_forall, not_exists, not_and, not_not, exists_prop]

/-- The nowhere dense sets form a proper ideal containing all finite sets. -/
theorem law_nwd : Law (nwd e) where
  proper := (not_mem_nwd e).mpr ⟨[], fun w _ ↦
    ⟨e.symm w, mem_univ _, by rw [e.apply_symm_apply]⟩⟩
  lower := by
    intro s t h ht v
    obtain ⟨w, hw, hn⟩ := ht v
    exact ⟨w, hw, fun i hi ↦ hn i (h hi)⟩
  union := by
    intro s t hs ht v
    obtain ⟨w, hw, hf⟩ := hs v
    obtain ⟨u, hu, hg⟩ := ht w
    refine ⟨u, hw.trans hu, fun i hi he ↦ ?_⟩
    exact hi.elim (fun h ↦ hf i h (hu.trans he)) fun h ↦ hg i h he
  finite := by
    intro S h v
    obtain ⟨m, hm⟩ := (h.image fun i ↦ (e i).length).bddAbove
    refine ⟨List.replicate (m + 1) 0 ++ v, ⟨_, rfl⟩, fun i hi he ↦ ?_⟩
    have hle := he.length_le.trans (hm (mem_image_of_mem _ hi))
    rw [List.length_append, List.length_replicate] at hle
    exact Nat.not_succ_le_self m (le_trans (Nat.le_add_right _ _) hle)

/-- The condition of having no marked extensions of a given node is closed. -/
private theorem closed_avoid (w : List ℕ) :
    IsClosed {z : ℕ → Bool | ∀ i ∈ decode z, ¬ w <:+ e i} := by
  rw [← isOpen_compl_iff]
  have he : {z : ℕ → Bool | ∀ i ∈ decode z, ¬ w <:+ e i}ᶜ =
      ⋃ i, ⋃ (_ : w <:+ e i), {z : ℕ → Bool | z i = true} := by
    ext z
    simp only [decode, mem_compl_iff, mem_ofPred_eq, not_forall, not_not,
      mem_iUnion, exists_prop]
    exact exists_congr fun i ↦ and_comm
  rw [he]
  refine isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ?_
  change IsOpen ((fun z : ℕ → Bool ↦ z i) ⁻¹' {true})
  exact (isOpen_discrete _).preimage (continuous_apply i)

/-- The nowhere dense ideal is Fσδ. -/
theorem nwd_fSigmaDelta : Control.FSigmaDelta (codes (nwd e)) := by
  let C (i j : ℕ) := {z : ℕ → Bool | e i <:+ e j ∧ ∀ k ∈ decode z, ¬ e j <:+ e k}
  refine Control.FSigmaDelta.of_closed ⟨C, fun i j ↦ ?_, ?_⟩
  · exact (isClosed_const (p := e i <:+ e j)).inter (closed_avoid e (e j))
  ext z
  simp only [mem_iInter, mem_iUnion]
  constructor
  · intro h i
    obtain ⟨w, hw, hn⟩ := h (e i)
    refine ⟨e.symm w, ?_⟩
    simpa only [C, mem_ofPred_eq, e.apply_symm_apply] using And.intro hw hn
  intro h v
  obtain ⟨i, rfl⟩ := e.surjective v
  obtain ⟨j, hj⟩ := h i
  exact ⟨e j, hj⟩

end TopologyByExample.Alpha.Timing
