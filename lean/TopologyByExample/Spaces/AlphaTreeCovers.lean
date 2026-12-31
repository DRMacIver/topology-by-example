/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTree
public import TopologyByExample.Vendor.TallIdealPart01
import all TopologyByExample.Spaces.AlphaTwoTree

/-!
# Finite branch covers for the tree of increasing words

In the binary coding of branches, each path has a cylinder on which all
words omitted by a fixed neighbourhood of the root lie on that path.
A finite subcover gives a finite list of exceptional branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Function TallIdeal

namespace TopologyByExample.Alpha.Tree

/-- A neighbourhood of the root omits words on only finitely many branches. -/
theorem finite_branches {U : Set (Finset ℕ)} (hu : U ∈ @nhds _ tree ∅) :
    ∃ n : ℕ, ∃ g : Fin n → ℕ → Bool, ∀ d ∉ U, ∃ i, d ∈ branch (decode (g i)) := by
  choose N hN using fun z : ℕ → Bool ↦ test_inside (decode z) hu
  let V (z : ℕ → Bool) := ⋂ j ∈ Finset.range (N z), {w : ℕ → Bool | w j = z j}
  have ho (z) : IsOpen (V z) := isOpen_biInter_finset fun j _ ↦
    (isOpen_discrete ({z j} : Set Bool)).preimage
      (show Continuous (fun w : ℕ → Bool ↦ w j) from continuous_apply j)
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover V ho fun z _ ↦
    mem_iUnion.mpr ⟨z, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  let e := (Fintype.equivFin F).symm
  refine ⟨_, fun i ↦ e i, fun d hd ↦ ?_⟩
  let w (j) := decide (j ∈ d)
  obtain ⟨z, hz, hw⟩ := mem_iUnion₂.mp (hf (mem_univ w))
  refine ⟨e.symm ⟨z, hz⟩, ?_⟩
  simp only [Equiv.apply_symm_apply]
  have he (j) (hj : j < N z) : j ∈ d ↔ j ∈ decode z := by
    have h : w j = z j := mem_iInter₂.mp hw j (Finset.mem_range.mpr hj)
    change j ∈ d ↔ z j = true
    rw [← h, show w j = true ↔ j ∈ d from decide_eq_true_iff]
  by_contra hn
  refine hd (hN z ⟨hn, ?_, he⟩)
  by_contra! hl
  exact hn fun k hk j hj ↦ he j (hj.trans_lt (hl k hk))

/-- A finite list of branches can account for all the exceptions. -/
theorem open_iff_branches {U : Set (Finset ℕ)} :
    @IsOpen _ tree U ↔ (∅ : Finset ℕ) ∈ U →
      ∃ n : ℕ, ∃ g : Fin n → ℕ → Bool, ∀ d ∉ U, ∃ i, d ∈ branch (decode (g i)) := by
  let := tree
  constructor
  · exact fun h hx ↦ finite_branches (h.mem_nhds hx)
  intro h hx A ha
  obtain ⟨n, g, hg⟩ := h hx
  refine (finite_iUnion fun i : Fin n ↦ ha (decode (g i))).subset ?_
  rintro d ⟨hd, hn⟩
  obtain ⟨i, hi⟩ := hg d hn
  exact mem_iUnion.mpr ⟨i, hd, hi⟩

/-- Membership of a fixed word in a branch is closed in the parameter. -/
theorem isClosed_branch (d : Finset ℕ) : IsClosed {z | d ∈ branch (decode z)} := by
  let W (j : ℕ) := {z : ℕ → Bool | j ∈ d ↔ z j = true}
  have hw (j) : IsClosed (W j) := (isClosed_discrete {b : Bool | j ∈ d ↔ b = true}).preimage
    (show Continuous (fun w : ℕ → Bool ↦ w j) from continuous_apply j)
  have he : {z | d ∈ branch (decode z)} =
      ⋂ k ∈ d, ⋂ j ≤ k, W j := by
    ext z
    simp only [branch, decode, W, mem_iInter, mem_ofPred_eq]
  rw [he]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ hw j

end TopologyByExample.Alpha.Tree
