/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Fibres over Gδ points

In a P-space these fibres are open. A weakly Lindelöf space permits only
countably many open fibres of a map. In a pseudocompact space with an open
partition there are only finitely many nonempty cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X]

/-- A weakly Lindelöf domain permits only countably many open fibres. -/
theorem WeaklyLindelofSpace.countable_range [WeaklyLindelofSpace X] {f : X → Y}
    (h : IsLocallyConstant f) : (range f).Countable := by
  have ho := IsLocallyConstant.iff_isOpen_fiber.mp h
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim (fun y ↦ f ⁻¹' {y}) ho (fun x ↦ ⟨f x, rfl⟩)
  refine hs.mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨z, hz, hu⟩ := hd.inter_open_nonempty _ (ho (f x)) ⟨x, rfl⟩
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp hu
  exact (show f x = y from (show f z = f x from hz).symm.trans he).symm ▸ hy

/-- A locally constant map on a pseudocompact domain has finite range. -/
theorem PseudocompactSpace.finite_range [PseudocompactSpace X] {f : X → Y}
    (h : IsLocallyConstant f) : (range f).Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding (range f) hi
  let u : ℕ → Y := Subtype.val ∘ e
  have hu : Injective u := Subtype.val_injective.comp e.injective
  let g (y : Y) : ℝ := (invFun u y : ℕ)
  let F : C(X, ℝ) := ⟨g ∘ f, (h.comp g).continuous⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range F).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨x, hx⟩ := (e n).property
  refine hn.not_ge (hM ⟨x, ?_⟩)
  change ((invFun u (f x) : ℕ) : ℝ) = n
  rw [show f x = u n from hx, leftInverse_invFun hu n]

variable [PSpace X]

/-- Gδ points in the target suffice for local constancy on a P-space. -/
theorem PSpace.locallyConstant [TopologicalSpace Y] (hG : ∀ y : Y, IsGδ ({y} : Set Y))
    {f : X → Y} (hf : Continuous f) : IsLocallyConstant f :=
  IsLocallyConstant.iff_isOpen_fiber.mpr fun y ↦
    TopologyByExample.isOpen_of_isGδ ((hG y).preimage hf)

/-- A weakly Lindelöf P-space is functionally countable. -/
theorem FunctionallyCountable.of_pSpace_weaklyLindelof [WeaklyLindelofSpace X] :
    FunctionallyCountable X :=
  fun _ hf ↦ WeaklyLindelofSpace.countable_range (PSpace.locallyConstant IsGδ.singleton hf)

/-- A pseudocompact P-space is functionally countable. -/
theorem FunctionallyCountable.of_pSpace_pseudocompact [PseudocompactSpace X] :
    FunctionallyCountable X :=
  fun _ hf ↦ (PseudocompactSpace.finite_range (PSpace.locallyConstant IsGδ.singleton hf)).countable

end TopologyByExample
