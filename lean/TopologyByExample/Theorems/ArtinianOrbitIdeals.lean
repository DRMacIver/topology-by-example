/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCountableFixed
public import TopologyByExample.Theorems.ArtinianIdeals
public import TopologyByExample.Theorems.InseparableActions
import all TopologyByExample.Theorems.RigidT0
import TopologyByExample.Theorems.ArtinianActions
import Mathlib.Topology.Compactness.NhdsKer

/-!
# Noncompact ultraconnected pieces under a motion

A noncompact maximal ultraconnected open set has points with no specialisation
in any prescribed compact set. Under suitable group and covering hypotheses
this prevents the open set being invariant under a fixed-point-free motion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianSpace

universe u

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X]

/-- Every nonempty open set contains points sent back into the set if the group
is abelian and there are no isolated points. -/
theorem returns_to_open [h : AbelianHomeomorphismGroup X] (hn : ¬HasIsolatedPoint X)
    (e : X ≃ₜ X) {S : Set X} (ho : IsOpen S) (hs : S.Nonempty) :
    ∃ x ∈ S, e x ∈ S := by
  classical
  have : AlexandrovDiscrete X := alexandrov
  let N (x : X) : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := ‹ArtinianSpace X›.exists_minimal (N '' S) (hs.image N)
  obtain ⟨y, hy, hne⟩ : ∃ y ∈ nhdsKer {x}, y ≠ x := by
    by_contra! h
    have he : nhdsKer {x} = {x} := subset_antisymm (fun _ hy ↦ h _ hy) subset_nhdsKer
    exact hn ⟨x, he ▸ isOpen_nhdsKer⟩
  have hys := (mem_nhdsKer_singleton.mp hy).mem_open ho hx
  have hs := specializes_iff_nhdsKer_subset.mp (mem_nhdsKer_singleton.mp hy)
  have hr := hm (mem_image_of_mem N hys) (show N y ≤ N x from hs)
  have hi : Inseparable x y := (specializes_iff_nhdsKer_subset.mpr hr).antisymm
    (mem_nhdsKer_singleton.mp hy)
  let d := RigidT0.swapHomeomorph hi
  have he : e (d x) = d (e x) := DFunLike.congr_fun (h.out d e) x
  refine ⟨x, hx, ?_⟩
  by_contra h'
  have hx' : e x ≠ x := fun he ↦ h' (he.symm ▸ hx)
  have hy' : e x ≠ y := fun he ↦ h' (he.symm ▸ hys)
  have hdx : d x = y := Equiv.swap_apply_left _ _
  have hde : d (e x) = e x := Equiv.swap_apply_of_ne_of_ne hx' hy'
  rw [hdx, hde] at he
  exact hne (e.injective he)

variable {U : Set X} [UltraconnectedSpace U]

/-- A noncompact maximal piece contains a point with no specialisation
in a given compact set. -/
theorem avoids_compact (hu : U.Nonempty) (hn : ¬IsCompact U)
    (hm : ∀ z : X, U ⊆ nhdsKer {z} → z ∈ U)
    (ho : IsOpen U) {K : Set X} (hk : IsCompact K) :
    ∃ x ∈ U, ∀ y ∈ K, ¬x ⤳ y := by
  have : AlexandrovDiscrete X := alexandrov
  let V (y : K) := nhdsKer {y.val}
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover V (fun _ ↦ isOpen_nhdsKer)
    (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, subset_nhdsKer (mem_singleton _)⟩)
  by_contra! hh
  have hc (x : X) (hx : x ∈ U) : ∃ i : s, x ∈ V i.val := by
    obtain ⟨y, hy, hxy⟩ := hh x hx
    obtain ⟨t, ht⟩ := mem_iUnion.mp (hs hy)
    obtain ⟨ht', hyt⟩ := mem_iUnion.mp ht
    exact ⟨⟨t, ht'⟩, hxy.mem_open isOpen_nhdsKer hyt⟩
  obtain ⟨i, hi⟩ := subset_of_finite_cover hu (U := fun i : s ↦ V i.val)
    (fun _ ↦ isOpen_nhdsKer) hc
  have hrev : V i.val ⊆ U :=
    fun _ he ↦ (mem_nhdsKer_singleton.mp he).mem_open ho (hm _ hi)
  exact hn ((hi.antisymm hrev).symm ▸ isCompact_singleton.nhdsKer)

omit [ArtinianSpace X] in
private theorem joint_specialization (x y : U) : ∃ z : U, x.val ⤳ z.val ∧ y.val ⤳ z.val := by
  obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x y
  exact ⟨z, (subtype_specializes_iff _ _).mp hx, (subtype_specializes_iff _ _).mp hy⟩

/-- A compact closed set misses every noncompact maximal piece. -/
theorem misses_compact_closed (hu : U.Nonempty) (hn : ¬IsCompact U)
    (hm : ∀ z : X, U ⊆ nhdsKer {z} → z ∈ U) (ho : IsOpen U)
    {K : Set X} (hk : IsCompact K) (hc : IsClosed K) : Disjoint U K := by
  obtain ⟨x, hx, ha⟩ := avoids_compact hu hn hm ho hk
  refine disjoint_left.mpr fun y hy hky ↦ ?_
  obtain ⟨z, h₁, h₂⟩ := joint_specialization (U := U) ⟨x, hx⟩ ⟨y, hy⟩
  exact ha _ (h₂.mem_closed hc hky) h₁

/-- A noncompact maximal piece must be moved by any fixed-point-free homeomorphism
under the countability and coherence hypotheses. -/
theorem moves_noncompact [CountablyCompactSpace X] [CoherentSpace X]
    [CountableHomeomorphismGroup X] (hu : U.Nonempty) (hn : ¬IsCompact U)
    (hm : ∀ z : X, U ⊆ nhdsKer {z} → z ∈ U) (ho : IsOpen U)
    {e : X ≃ₜ X} (he : ∀ x, e x ≠ x) : ¬∀ x ∈ U, e x ∈ U := by
  intro hi
  obtain ⟨x, hx, ha⟩ := avoids_compact hu hn hm ho
    HomeoGroups.finite_inseparable_points.isCompact
  choose f hf hg using fun y : U ↦ joint_specialization y ⟨e y.val, hi _ y.property⟩
  let u : ℕ → U := Nat.rec ⟨x, hx⟩ fun _ z ↦ f z
  have hmono (m n : ℕ) (h : m ≤ n) : (u m).val ⤳ (u n).val := by
    induction h with
    | refl => exact specializes_rfl
    | step h ih => exact ih.trans (hf _)
  obtain ⟨y, hy, hl⟩ := least_bound hmono
  have hs : y ⤳ e.symm y := hl _ fun n ↦ by
    have h : e (u n).val ⤳ y := (hg _).trans (hy (n + 1))
    simpa using h.map e.symm.continuous
  have hr : e y ⤳ y := by simpa using hs.map e.continuous
  exact ha y ⟨e y, he y, (reverse_specializes e y hr).antisymm hr⟩ (hy 0)

end TopologyByExample.ArtinianSpace
