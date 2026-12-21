/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Profile
public import TopologyByExample.Theorems.ClassOdd

/-!
# Inseparability classes of two wings with paired poles

The closed base and the open wings are T₀, so only poles can have
inseparable companions. The two poles on each side share the same
least neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

private theorem pole_class (b i : Bool) :
    Nat.card ↥{z : Space q | Inseparable z (pole b i)} = 2 := by
  let f : Bool → ↥{z : Space q | Inseparable z (pole b i)} := fun j ↦
    ⟨pole b j, (spec_pole (pole_mem_cap.mpr rfl) i).antisymm
      (spec_pole (pole_mem_cap.mpr rfl) j)⟩
  have hf : Function.Bijective f := by
    refine ⟨fun _ _ h ↦ (pole.inj (congrArg Subtype.val h)).2, ?_⟩
    rintro ⟨z, hz⟩
    have hc := (hz.mem_open_iff (cap_open b)).mpr (pole_mem_cap.mpr rfl)
    rcases hc with ⟨x, rfl⟩ | ⟨j, rfl⟩
    · have h := (hz.mem_open_iff (wing_emb b).isOpen_range).mp (mem_range_self x)
      obtain ⟨y, hy⟩ := h
      cases hy
    · exact ⟨j, rfl⟩
  rw [← Nat.card_eq_of_bijective f hf, Nat.card_eq_fintype_card, Fintype.card_bool]

/-- With T₀ base and wings, every class has at most two elements. -/
theorem few [T0Space X] [T0Space W] : ClassSize.Few (Space q) := by
  rintro (x | ⟨b, x⟩ | ⟨b, i⟩)
  · left
    refine Nat.card_eq_one_iff_exists.mpr ⟨⟨base x, Inseparable.rfl⟩, ?_⟩
    rintro ⟨z, hz⟩
    obtain ⟨y, rfl⟩ := (hz.mem_closed_iff base_emb.isClosed_range).mpr (mem_range_self x)
    exact Subtype.ext (congrArg base (base_emb.isInducing.inseparable_iff.mp hz).eq)
  · left
    refine Nat.card_eq_one_iff_exists.mpr ⟨⟨wing b x, Inseparable.rfl⟩, ?_⟩
    rintro ⟨z, hz⟩
    obtain ⟨y, rfl⟩ := (hz.mem_open_iff (wing_emb b).isOpen_range).mpr (mem_range_self x)
    exact Subtype.ext (congrArg (wing b) ((wing_emb b).isInducing.inseparable_iff.mp hz).eq)
  · exact .inr (pole_class b i)

/-- Over the long ray, only the pairs of poles have nonsingleton classes. -/
theorem Long.few : ClassSize.Few (Space (Link.refl LongRay)) := DoubleRay.few

end TopologyByExample.DoubleRay
