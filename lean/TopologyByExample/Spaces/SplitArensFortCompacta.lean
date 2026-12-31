/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitArensFort
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Spaces.SplitArensFort

/-!
# Compact subspaces of the Arens–Fort space with a second limit

A compact subspace meets each row in a finite set. This leaves the
second limit as its only possible nonisolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SplitArensFort

open Space

private theorem isolated_on_compact {K : Set Space} (hk : IsCompact K)
    (x : K) (hx : x.val ≠ q) : IsOpen ({x} : Set K) := by
  let U := {z : Space | z = x.val ∨ (z ∉ K ∧ z ≠ q)}
  have hq : q ∉ U := fun h ↦ h.elim hx.symm fun h' ↦ h'.2 rfl
  have hu : IsOpen U :=
    ⟨fun _ ↦ Eventually.of_forall fun i ↦ (finite_on_rows hk i).mono
      fun _ hj ↦ .inr ⟨hj, fun h ↦ by cases h⟩, fun h ↦ (hq h).elim⟩
  have he : (Subtype.val : K → Space) ⁻¹' U = {x} := by
    ext y
    exact ⟨fun hy ↦ Subtype.ext (hy.resolve_right fun h ↦ h.1 y.property),
      fun hy ↦ .inl (congrArg Subtype.val hy)⟩
  rw [← he]
  exact hu.preimage continuous_subtypeVal

/-- Each pair of distinct points in a compact subspace includes an isolated point,
whose singleton and its complement separate the pair. -/
theorem kOneHausdorff : CompactTests.KOneHausdorff Space := by
  have : T1Space Space := t1
  refine ⟨fun K hk ↦ ⟨fun x y hxy ↦ ?_⟩⟩
  by_cases hx : x.val = q
  · have hy : y.val ≠ q := fun h ↦ hxy (Subtype.ext (hx.trans h.symm))
    exact ⟨{y}ᶜ, {y}, isClosed_singleton.isOpen_compl, isolated_on_compact hk y hy,
      hxy, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, isolated_on_compact hk x hx, isClosed_singleton.isOpen_compl,
    rfl, hxy.symm, disjoint_compl_right⟩

end TopologyByExample.SplitArensFort
