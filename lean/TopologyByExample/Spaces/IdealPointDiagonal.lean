/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFibres
public import TopologyByExample.Spaces.IdealPointClosure
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Non-amalgamable sequences of labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- Distinct rows of labels coding longer and longer initial segments converge,
but every infinite partial transversal is small. -/
theorem not_alpha : ¬Alpha.Space .four family.Domain := by
  intro h
  obtain ⟨f, hf, he⟩ := make_rows (Prod.fst (α := ℕ) (β := ℕ))
  let R (n m : ℕ) := family.point (f (n, m))
  have ht (n) : Alpha.Converges family.star (range (R n)) := by
    intro U hu
    obtain ⟨V, hv, ho, hs⟩ := mem_nhds_iff.mp hu
    have hg := orthogonal_fibre (initial n) _ (family.isOpen_iff.mp ho hs)
    refine (hg.image family.point).subset ?_
    rintro _ ⟨⟨m, rfl⟩, h'⟩
    exact ⟨f (n, m), ⟨he _, fun h ↦ h' (hv h)⟩, rfl⟩
  have hi (n) : Injective (R n) :=
    fun _ _ h ↦ congrArg Prod.snd (hf (family.injective h))
  obtain ⟨A, -, -, -, hc, hd⟩ := h.out family.star (fun n ↦ range (R n))
    (fun n ↦ ⟨countable_range _, infinite_range_of_injective (hi n), ht n⟩) (by simp)
  let S := {n | (range (R n) ∩ A).Nonempty}
  have hS : S.Infinite := hd
  have : ∀ n : S, ∃ m, R n.val m ∈ A := by
    rintro ⟨n, y, ⟨m, rfl⟩, hy⟩
    exact ⟨m, hy⟩
  choose m hm using this
  let g (n : S) := f (n.val, m n)
  have hg : Injective g := fun _ _ h ↦ Subtype.ext (congrArg Prod.fst (hf h))
  have hb : family.Small (range g) := by
    refine small_of_sparse (countable_range _) (sparse_marks fun j ↦ ?_)
    have hj := (finite_Iic j).preimage (Subtype.val_injective (p := (· ∈ S))).injOn
    refine (hj.image fun n ↦ (g n).val).subset ?_
    rintro _ ⟨⟨_, ⟨n, rfl⟩, rfl⟩, hn⟩
    refine ⟨n, show n.val ≤ j from le_of_not_gt fun h ↦ hn ?_, rfl⟩
    dsimp only [g]
    rw [he]
    exact mem_image_of_mem _ (mem_Iio.mpr h)
  let := hS.to_subtype
  apply infinite_range_of_injective (family.injective.comp hg)
  refine (hc _ (family.neighbourhood hb)).subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨hm n, fun h ↦ h (mem_image_of_mem _ (mem_range_self n))⟩

end Ranked

end TopologyByExample.IdealPoint
