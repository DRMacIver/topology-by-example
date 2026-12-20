/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.ProductTransfers
import Mathlib.Tactic.TypeStar

/-!
# Two extensions of countable weak bases

For a closed extension, adjoin the new point to each old basic set
and give the new point its singleton. For a product with an indiscrete
space, use the cylinders over the original weak base.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology
namespace TopologyByExample.RadialMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed extension preserves weak first countability. -/
theorem weak_closedExtension [h : Weak X] : Weak (ClosedExtension X) := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  let C : ClosedExtension X → ℕ → Set (ClosedExtension X)
    | .none, _ => {ClosedExtension.point}
    | .some x, n => insert ClosedExtension.point (ClosedExtension.some '' B x n)
  refine ⟨C, ?_, ?_, fun U ↦ ?_⟩
  · rintro (_ | x) n
    · exact rfl
    exact Or.inr (mem_image_of_mem _ (hr x n))
  · rintro (_ | x) i j hij
    · exact Subset.rfl
    exact insert_subset_insert (image_mono (ha x hij))
  rw [ClosedExtension.isOpen_iff, ho]
  constructor
  · rintro ⟨hu, hp⟩ (_ | x) hx
    · exact ⟨0, singleton_subset_iff.mpr hx⟩
    obtain ⟨n, hn⟩ := hu x hx
    exact ⟨n, insert_subset (hp ⟨_, hx⟩) (image_subset_iff.mpr hn)⟩
  intro hU
  constructor
  · intro x hx
    obtain ⟨n, hn⟩ := hU (ClosedExtension.some x) hx
    exact ⟨n, fun _ hy ↦ hn (Or.inr (mem_image_of_mem _ hy))⟩
  · rintro ⟨x, hx⟩
    obtain ⟨n, hn⟩ := hU x hx
    apply hn
    cases x
    · exact rfl
    exact Or.inl rfl

/-- A product with an indiscrete factor preserves weak first countability. -/
theorem weak_prod_indiscrete [h : Weak X] [IndiscreteTopology Y] [Nonempty Y] :
    Weak (X × Y) := by
  obtain ⟨B, hr, ha, ho⟩ := h.out
  refine ⟨fun p n ↦ B p.1 n ×ˢ univ, fun p n ↦ ⟨hr _ _, trivial⟩,
    fun _ _ _ e ↦ prod_mono (ha _ e) Subset.rfl, fun U ↦ ?_⟩
  rw [isOpen_prod_iff_of_indiscreteTopology]
  constructor
  · rintro ⟨V, hv, rfl⟩ ⟨x,y⟩ hx
    obtain ⟨n, hn⟩ := (ho V).mp hv x hx.1
    exact ⟨n, prod_mono hn Subset.rfl⟩
  intro hu
  let V := Prod.fst '' U
  have hs (x : X) (hx : x ∈ V) : ∃ n, B x n ×ˢ (univ : Set Y) ⊆ U := by
    obtain ⟨p, hp, rfl⟩ := hx
    exact hu p hp
  refine ⟨V, (ho V).mpr ?_, Subset.antisymm (fun p hp ↦ ⟨mem_image_of_mem _ hp, trivial⟩) ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := hs x hx
    exact ⟨n, fun z hz ↦ ⟨(z, Classical.arbitrary Y), hn ⟨hz, trivial⟩, rfl⟩⟩
  rintro ⟨x,y⟩ ⟨hx, _⟩
  obtain ⟨n, hn⟩ := hs x hx
  exact hn ⟨hr x n, trivial⟩

end TopologyByExample.RadialMore
