/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceQuasi
public import TopologyByExample.Spaces.MooreTraceSmall

/-!
# Thinning the open families of a quasi-development

Keep only sets with a private point at their level. Each receives a
distinct element of a prescribed base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] {B D : Set (Set X)} {κ : Cardinal}

/-- The members of an open family with a point in none of the others. -/
def privateMembers (D : Set (Set X)) : Set (Set X) :=
  {V ∈ D | ∃ x ∈ V, ∀ W ∈ D, x ∈ W → W = V}

theorem private_le (hb : IsTopologicalBasis B) (hd : ∀ V ∈ D, IsOpen V) :
    #(privateMembers D) ≤ #B := by
  choose x hx hp using fun p : privateMembers D ↦ p.property.2
  choose V hv hy hs using fun p ↦ hb.exists_subset_of_mem_open (hx p) (hd _ p.property.1)
  let f : privateMembers D → B := fun p ↦ ⟨V p, hv p⟩
  refine mk_le_of_injective (f := f) ?_
  intro p q he
  have he' : V p = V q := congrArg Subtype.val he
  exact Subtype.ext (hp q p.val p.property.1 (hs p (he'.symm ▸ hy q)))

theorem QuasiDevelopable.small (h : QuasiDevelopable X) (hb : IsTopologicalBasis B)
    (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ) :
    ∃ E : ℕ → Set (Set X), UniqueLevels E ∧ #(⋃ n, E n) ≤ κ := by
  obtain ⟨D, ho, hu⟩ := h.unique
  let E := fun n ↦ privateMembers (D n)
  refine ⟨E, ⟨fun n _ hv ↦ ho n _ hv.1, ?_⟩, (mk_iUnion_le E).trans ?_⟩
  · intro x U hU hx
    obtain ⟨n, V, hv, hy, ht, hp⟩ := hu x U hU hx
    exact ⟨n, V, ⟨hv, x, hy, hp⟩, hy, ht, fun W hw ↦ hp W hw.1⟩
  rw [mk_nat]
  exact mul_le_of_le hk hk (ciSup_le fun n ↦ (private_le hb (ho n)).trans hs)

end TopologyByExample.MooreTraces
