/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankBox
import TopologyByExample.Theorems.TinyBundle057

/-!
# Weak bases along a single Cantor–Bendixson step

A relatively compact set meets a closed set countably whenever the
relevant part of the next derivative is countable. The induction
principle below iterates such a step down through finitely many layers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X]

/-- Induct back through the closed layers of a space of finite rank. -/
theorem finite_rank_induction [FiniteCantorBendixsonRankSpace X] (P : Set X → Prop)
    (he : P ∅) (hs : ∀ S, IsClosed S → P (cbDerivedSet S) → P S) : P univ := by
  obtain ⟨k, hk⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  have hc (n : ℕ) : IsClosed (cbDerivedSetIter n (univ : Set X)) := by
    induction n with
    | zero => exact isClosed_univ
    | succ n ih => exact WeaklySigmaDiscreteSpace.closed_derivative ih
  have step (m n : ℕ) (h : m + n = k) : P (cbDerivedSetIter m univ) := by
    induction n generalizing m with
    | zero => rw [show m = k from h, hk]; exact he
    | succ n ih => exact hs _ (hc m) (ih (m + 1) (by omega))
  exact step 0 k (Nat.zero_add k)

/-- A compact set is way below each of its supersets. -/
theorem compact_below {K U : Set X} (hk : IsCompact K) (hs : K ⊆ U) :
    WayBelowOpen K U := by
  refine ⟨hs, fun V hv hc ↦ ?_⟩
  obtain ⟨W, hw, hf, he⟩ := hk.elim_finite_subcover_image hv
    (by simpa only [sUnion_eq_biUnion] using hs.trans hc)
  exact ⟨W, hw, hf, by simpa only [sUnion_eq_biUnion] using he⟩

variable [Weak X] [T1Space X]

/-- Count the isolated points of S in a relatively compact part of U,
assuming countably many nonisolated points in U. -/
theorem countable_trace {S U V : Set X} (hs : IsClosed S) (hu : IsOpen U)
    (hv : WayBelowOpen V U) (hc : (cbDerivedSet S ∩ U).Countable) :
    (S ∩ V).Countable := by
  obtain ⟨f, hf⟩ := isolated_bounds hs hu
  let Z := (S ∩ V) \ cbDerivedSet S
  let j (z : Z) : ((S ∩ U) \ cbDerivedSet S : Set X) :=
    ⟨z.val, ⟨z.property.1.1, hv.1 z.property.1.2⟩, z.property.2⟩
  have hz : Z.Countable := by
    have := hc.to_subtype
    apply countable_coe_iff.mp
    apply countable_of_finite_bounds (f ∘ j)
    intro g
    let A := {z | f z ≤ g}
    let D := Subtype.val '' A
    have he : IsOpen (U \ D) := hf g A Subset.rfl
    let C (x : X) := (closure (S \ {x}))ᶜ
    have hcov : U ⊆ (U \ D) ∪ ⋃ x, C x := by
      intro x hx
      by_cases h : x ∈ D
      · obtain ⟨z, _, rfl⟩ := h
        exact Or.inr (mem_iUnion.mpr ⟨z.val, fun h ↦ z.property.2 ⟨z.property.1.1, h⟩⟩)
      exact Or.inl ⟨hx, h⟩
    obtain ⟨F, hF⟩ := SatQ.exists_finset_of_wayBelowOpen hv he
      (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    refine (F.finite_toSet.preimage (Subtype.val_injective (p := (· ∈ Z))).injOn).subset ?_
    intro z hz
    have h : z.val ∈ D := ⟨j z, hz, rfl⟩
    obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp (hF ⟨z.property.1.2, fun h' ↦ h'.2 h⟩)
    have he : z.val = x := by_contra fun hn ↦ hx' (subset_closure ⟨z.property.1.1, hn⟩)
    change z.val ∈ F
    rwa [he]
  refine (hz.union hc).mono fun x hx ↦ ?_
  by_cases h : x ∈ cbDerivedSet S
  · exact Or.inr ⟨h, hv.1 hx.2⟩
  exact Or.inl ⟨hx, h⟩

end TopologyByExample.RadialMore.Weak
