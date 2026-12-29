/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.State

/-!
# Back and forth, and excluding a prescribed map

A real splitting the domain can be sent either to a matching real or to
its complement. At least one choice disagrees infinitely often with any
given preimage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T F g x y : ZFSet.{u}}

/-- A witness that a map `g` cannot induce a completion of `F`. -/
def Rejects (V : Set ZFSet.{u}) [TransitiveModel V] (F g : ZFSet.{u}) : Prop :=
  ∃ x ∈ subsets V, ∃ y ∈ subsets V, ZFSet.pair x y ∈ F ∧
    ¬ ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i →
      (i ∈ y ↔ ∃ j ∈ x, ZFSet.pair i j ∈ g)

theorem Rejects.mono {G : ZFSet.{u}} (h : Rejects V F g) (hs : F ⊆ G) : Rejects V G g := by
  obtain ⟨x, hx, y, hy, he, hn⟩ := h
  exact ⟨_, hx, _, hy, hs he, hn⟩

variable (hT : Filtration V T) (hi : Interpolates V) (h : State V T F)

include hT hi h

/-- Add a prescribed real to both projections. -/
theorem State.cover (hx : x ∈ subsets V) :
    ∃ G, State V T G ∧ F ⊆ G ∧ x ∈ dom G ∧ x ∈ ran G := by
  obtain ⟨y, hy, hm⟩ := h.ready.exists_match hi h.mem (h.small hT).2 hx
  obtain ⟨L, hl, hs, hxy⟩ := h.adjoin hT hx hy hm
  obtain ⟨z, hz, hn⟩ := hl.ready.rev.exists_match hi (rev_mem hl.mem)
    (by rw [ran_rev]; exact (hl.small hT).1) hx
  have hZ : Matches L z x := by
    intro a b he
    obtain ⟨hp, hq⟩ := hn (mem_rev.mpr he)
    exact ⟨hp.symm, hq.symm⟩
  obtain ⟨G, hg, ht, hzx⟩ := hl.adjoin hT hz hx hZ
  exact ⟨G, hg, fun _ h ↦ ht (hs h), mem_dom.mpr ⟨y, ht hxy⟩, mem_ran.mpr ⟨z, hzx⟩⟩

private theorem split :
    ∃ x ∈ subsets V, ∀ a ∈ dom F, AlmostSubset a x ↔ AlmostSubset a (ZFSet.omega \ x) := by
  let P : ZFSet.{u} := {∅}
  have hm : P ∈ V := singleton_mem (empty_mem _)
  have hs : P ⊆ dom F := fun _ ha ↦
    (ZFSet.mem_singleton.mp ha).symm ▸ mem_dom.mpr ⟨_, h.ready.1.zero⟩
  have hc : IsCountableIn V P := isCountableIn_singleton (empty_mem _)
  have h0 : ∅ ∈ P := ZFSet.mem_singleton.mpr rfl
  have hd : ∀ a ∈ P, ∀ b ∈ P, ∃ c ∈ P, AlmostSubset (a ∪ b) c := by
    intro a ha b hb
    obtain rfl := ZFSet.mem_singleton.mp ha
    obtain rfl := ZFSet.mem_singleton.mp hb
    exact ⟨_, h0, AlmostSubset.of_subset (fun _ h ↦ (ZFSet.mem_union.mp h).elim id id)⟩
  obtain ⟨x, hx, hh⟩ := hi _ (dom_mem h.mem) h.ready.1.dom (h.small hT).1 P hm hs hc h0 hd
    P hm hs hc h0 hd fun a ha b _ ↦ by
      obtain rfl := ZFSet.mem_singleton.mp ha
      exact AlmostSubset.of_subset (ZFSet.empty_subset _)
  exact ⟨x, hx, fun a ha ↦ (hh a ha).1.trans (hh a ha).2.symm⟩

/-- Exclude the possibility that a prescribed map induces the final automorphism. -/
theorem State.reject (g : ZFSet.{u}) :
    ∃ G, State V T G ∧ F ⊆ G ∧ Rejects V G g := by
  obtain ⟨x, hx, hs⟩ := split hT hi h
  obtain ⟨y, hy, hm⟩ := h.ready.exists_match hi h.mem (h.small hT).2 hx
  have hn : Matches F x (ZFSet.omega \ y) := by
    intro a b hab
    obtain ⟨hp, hq⟩ := hm hab
    have hc := hs a (mem_dom.mpr ⟨_, hab⟩)
    have he : ZFSet.omega \ (ZFSet.omega \ y) = y := by
      ext i
      simp only [ZFSet.mem_sdiff]
      by_cases h : i ∈ y
      · simp [h, (mem_subsets.mp hy).2 h]
      · simp [h]
    rw [he]
    exact ⟨hc.trans hq, hc.symm.trans hp⟩
  by_cases hyes : ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i →
      (i ∈ y ↔ ∃ j ∈ x, ZFSet.pair i j ∈ g)
  · obtain ⟨G, hg, ht, he⟩ := h.adjoin hT hx (compl_mem hy) hn
    refine ⟨G, hg, ht, x, hx, _, compl_mem hy, he, ?_⟩
    rintro ⟨l, hl, hno⟩
    obtain ⟨k, hk, hyes⟩ := hyes
    obtain ⟨m, hm, hm'⟩ := omega_max hk hl
    have hw := ZFSet.omega_succ hm
    obtain ⟨hk', hl'⟩ := hm' _ hw (ZFSet.mem_insert _ _)
    have he' := (hyes _ hw hk').trans (hno _ hw hl').symm
    rw [ZFSet.mem_sdiff, and_iff_right hw] at he'
    tauto
  obtain ⟨G, hg, ht, he⟩ := h.adjoin hT hx hy hm
  exact ⟨G, hg, ht, x, hx, y, hy, he, hyes⟩

end TopologyByExample.Forcing.TraceAut
