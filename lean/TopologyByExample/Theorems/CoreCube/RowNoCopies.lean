/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowComponent
public import TopologyByExample.Theorems.CoreCube.RowPair
public import TopologyByExample.Theorems.CoreCube.RowSymmetry

/-!
# Separating the two attachments by their supported rows

If the base is fixed, a row can move only into an attachment at the
same site and only as a clopen component of the same branch height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T] [T0Space A.B]
  (hb : ∀ e : Space A S T ≃ₜ Space A S T, ∀ b, e (base b) = base b)

include hb

private theorem root_avoids_copy {X : Type} [TopologicalSpace X]
    {f : X → Space A S T} (hf : IsClosedEmbedding f) (hn : ∀ b, base b ∉ range f)
    {d : A.D} (hd : ∀ x, foot (f x) = d.val)
    (hc : ∀ n, IsEmpty (RowComponent X (A.code (d, n))))
    (e : Space A S T ≃ₜ Space A S T) (r : A.Index) :
    e (row r (some 0)) ∉ range f := by
  intro hm
  obtain ⟨R⟩ := component_of_root_image hf hn e (hb e) hm
  obtain ⟨x, hx⟩ := hm
  have he : d = r.1 := Subtype.ext
    ((hd x).symm.trans ((congrArg foot hx).trans (foot_image_of_base_fixed hb e _)))
  subst d
  exact (hc r.2).false R

/-- It suffices to exclude matching clopen summands at the two sites.
No conditions on specialization chains elsewhere in the attachments are needed. -/
theorem surjective_pairExtension_of_no_copies (hpq : A.p ≠ A.q)
    (hs : ∀ n, IsEmpty (RowComponent S (A.code (A.p, n))))
    (ht : ∀ n, IsEmpty (RowComponent T (A.code (A.q, n)))) :
    Surjective (pairExtension (S := S) (T := T) A) := by
  refine surjective_pairExtension_of_fixed hpq hb ?_
  intro e r i
  cases he : e (row r (some 0)) with
  | base b => cases e.injective (he.trans (hb e b).symm)
  | row s j =>
    cases j with
    | none =>
      have hl := (live_iff e _).mpr (row_live r 0)
      rw [he] at hl
      exact (leaf_not_live s hl).elim
    | some m => exact row_fixed_of_root_image e he i
  | left s => exact (root_avoids_copy hb closed_left (by simp) (fun _ ↦ rfl)
      hs e r ⟨s, he.symm⟩).elim
  | right t => exact (root_avoids_copy hb closed_right (by simp) (fun _ ↦ rfl)
      ht e r ⟨t, he.symm⟩).elim

end TopologyByExample.CoreCube.Space
