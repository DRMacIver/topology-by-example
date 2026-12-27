/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteIncompatibility
public import Mathlib.Topology.NhdsWithin

/-!
# Cellularity and products of spaces with bounded density

Choose a point in each open set with coordinates in fixed dense sets.
The finite coordinates determining membership yield incompatible finite
assignments in the case of a pairwise disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

variable {I : Type u} {X : I → Type v} [∀ i, TopologicalSpace (X i)]

/-- An open neighborhood in a product contains every point agreeing
with its center on an appropriate finite set. -/
theorem finite_coordinates_of_mem_nhds {x : ∀ i, X i} {U : Set (∀ i, X i)}
    (h : U ∈ 𝓝 x) :
    ∃ s : Finset I, ∀ y : ∀ i, X i, (∀ i ∈ s, y i = x i) → y ∈ U := by
  rw [nhds_pi, Filter.mem_pi'] at h
  obtain ⟨s, V, hv, hs⟩ := h
  exact ⟨s, fun y hy ↦ hs fun i hi ↦ (hy i hi).symm ▸ mem_of_mem_nhds (hv i)⟩

/-- Products of spaces of density at most κ have cellularity at most κ.
There is no restriction on the number of factors. -/
theorem cellularity_pi_le {κ : Cardinal.{max u v}} (hk : ℵ₀ ≤ κ)
    (h : ∀ i, lift.{u} (density (X i)) ≤ κ) : cellularity (∀ i, X i) ≤ κ := by
  classical
  choose D hd hc using fun i ↦ exists_dense_mk_le_density (X i)
  have hh := dense_pi (s := D) Set.univ (fun i _ ↦ hd i)
  refine (cellularity_le_iff hk).mpr ?_
  intro U ho hu
  have hw (a : U) : ∃ x : ∀ i, X i, x ∈ a.val ∧ ∀ i, x i ∈ D i := by
    obtain ⟨ha, hn⟩ := ho _ a.property
    obtain ⟨x, hx, hy⟩ := hh.inter_open_nonempty a.val ha hn
    exact ⟨x, hx, fun i ↦ hy i (mem_univ _)⟩
  choose x hx hd using hw
  choose s hs using fun a ↦ finite_coordinates_of_mem_nhds
    ((ho _ a.property).1.mem_nhds (hx a))
  refine mk_le_of_finite_conflicts (D := fun i ↦ D i) hk
    (fun i ↦ (lift_le.mpr (hc i)).trans (h i))
    s (fun a i ↦ ⟨_, hd a i⟩) ?_
  intro a b hab
  by_contra! hn
  let y (i : I) := if i ∈ s a then x a i else x b i
  have ha : y ∈ a.val := hs a y fun i hi ↦ by simp [y, hi]
  have hb : y ∈ b.val := by
    apply hs b
    intro i hi
    unfold y
    split
    · exact congrArg Subtype.val (hn i ‹_› hi)
    · rfl
  exact Set.disjoint_left.mp (hu a.property b.property (fun e ↦ hab (Subtype.ext e))) ha hb

end TopologyByExample.Cardinals
