/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Analysis.Normed.Order.Lattice

/-!
# Concatenating injective paths

Two injective paths that meet only at the junction concatenate to an injective path, and a path
whose values lie in a set is a path in that subspace.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.InjectivePathConcat

/-- The concatenation of two injective paths meeting only at the junction is injective. -/
theorem injective_trans {X : Type*} [TopologicalSpace X] {x y z : X} (γ : Path x y)
    (δ : Path y z) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → s = 1 ∧ t = 0) : Function.Injective (γ.trans δ) := by
  intro s t hst
  simp only [Path.trans_apply] at hst
  split_ifs at hst with hs ht ht
  · have := congrArg Subtype.val (hγ hst)
    simp only at this
    exact Subtype.ext (by linarith)
  · obtain ⟨h1, h2⟩ := h _ _ hst
    have h1' := congrArg Subtype.val h1
    have h2' := congrArg Subtype.val h2
    simp only [Icc.coe_one, Icc.coe_zero] at h1' h2'
    exact absurd (show (t : ℝ) ≤ 1 / 2 by linarith) ht
  · obtain ⟨h1, h2⟩ := h _ _ hst.symm
    have h1' := congrArg Subtype.val h1
    have h2' := congrArg Subtype.val h2
    simp only [Icc.coe_one, Icc.coe_zero] at h1' h2'
    exact absurd (show (s : ℝ) ≤ 1 / 2 by linarith) hs
  · have := congrArg Subtype.val (hδ hst)
    simp only at this
    exact Subtype.ext (by linarith)

/-- A path whose values lie in a set, as a path in that subspace. -/
def toSub {X : Type*} [TopologicalSpace X] {S : Set X} {p q : S} (γ : Path (p : X) q)
    (h : ∀ s, γ s ∈ S) : Path p q where
  toFun s := ⟨γ s, h s⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

/-- A path into a subspace is injective when the original path is. -/
theorem toSub_injective {X : Type*} [TopologicalSpace X] {S : Set X} {p q : S}
    {γ : Path (p : X) q} (h : ∀ s, γ s ∈ S) (hγ : Function.Injective γ) :
    Function.Injective (toSub γ h) :=
  fun _ _ hst ↦ hγ (congrArg Subtype.val hst)

end TopologyByExample.InjectivePathConcat
