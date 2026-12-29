/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitSplit.Labels

/-!
# Valid commitments on a designated set

A pair of ground labels commits to including the first set in the separator and
excluding the second on the designated set. A pair that contradicts itself there
makes no commitments. Extension preserves both kinds of commitment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OrbitSplit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U T X Y c p q r a : ZFSet.{u}}

/-- The two labels are disjoint on the designated set. -/
def Valid (X Y c p : ZFSet.{u}) : Prop :=
  ∀ m ∈ c, m ∈ apply X p → m ∉ apply Y p

theorem Valid.flip (h : Valid X Y c p) : Valid Y X c p :=
  fun m hm hy hx ↦ h m hm hx hy

/-- Read the first label of a valid pair, and disregard invalid pairs. -/
def Claims (X Y c p m : ZFSet.{u}) : Prop :=
  Valid X Y c p ∧ m ∈ apply X p

/-- Preserve the commitments on each side. -/
def Extends (X Y c p q : ZFSet.{u}) : Prop :=
  (∀ m ∈ ZFSet.omega, Claims X Y c q m → Claims X Y c p m) ∧
  ∀ m ∈ ZFSet.omega, Claims Y X c q m → Claims Y X c p m

theorem Extends.flip (h : Extends X Y c p q) : Extends Y X c p q := h.symm

theorem Extends.refl : Extends X Y c p p := ⟨fun _ _ ↦ id, fun _ _ ↦ id⟩

theorem Extends.trans (h : Extends X Y c p q) (k : Extends X Y c q r) :
    Extends X Y c p r :=
  ⟨fun m hm he ↦ h.1 m hm (k.1 m hm he), fun m hm he ↦ h.2 m hm (k.2 m hm he)⟩

theorem Extends.of_invalid (h : ¬ Valid X Y c q) : Extends X Y c p q :=
  ⟨fun _ _ he ↦ (h he.1).elim, fun _ _ he ↦ (h he.1.flip).elim⟩

theorem Valid.extends_of_sub (hp : Valid X Y c p) (hx : apply X q ⊆ apply X p)
    (hy : apply Y q ⊆ apply Y p) : Extends X Y c p q :=
  ⟨fun _ _ he ↦ ⟨hp, hx he.2⟩, fun _ _ he ↦ ⟨hp.flip, hy he.2⟩⟩

theorem Labels.top (h : Labels V U T X Y) : Extends X Y c p ∅ := by
  constructor
  · intro m _ he
    exact (ZFSet.notMem_empty m (h.zero.1 ▸ he.2)).elim
  · intro m _ he
    exact (ZFSet.notMem_empty m (h.zero.2 ▸ he.2)).elim

/-- Require the first label to include a tail of a prescribed set. -/
def Covers (X Y c a p : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ m ∈ a, k ∈ m → Claims X Y c p m

private theorem Labels.dense_valid (h : Labels V U T X Y) (ha : a ∈ U)
    (hq : q ∈ aleph1In V) (hv : Valid X Y c q) :
    ∃ p ∈ aleph1In V, Covers X Y c a p ∧ Extends X Y c p q := by
  have hx := apply_mem_codomain h.x_func hq
  have hy := apply_mem_codomain h.y_func hq
  have hu := h.left.union _ hx _ (h.left.diff _ ha _ (trans h.right.mem hy))
  obtain ⟨p, hp, hpx, hpy⟩ := h.onto _ hu _ hy
  have hvp : Valid X Y c p := by
    intro m hm h₁ h₂
    rw [hpx, ZFSet.mem_union] at h₁
    rw [hpy] at h₂
    exact h₁.elim (fun hq' ↦ hv m hm hq' h₂) fun hd ↦ (ZFSet.mem_sdiff.mp hd).2 h₂
  obtain ⟨k, hk, he⟩ := h.apart a ha _ hy
  refine ⟨p, hp, ⟨k, hk, fun m hm hkm ↦ ⟨hvp, ?_⟩⟩, hvp.extends_of_sub ?_ ?_⟩
  · rw [hpx, ZFSet.mem_union]
    exact .inr (ZFSet.mem_sdiff.mpr ⟨hm, fun hmy ↦ ZFSet.mem_asymm hkm (he m hm hmy)⟩)
  · rw [hpx]
    exact fun _ hm ↦ ZFSet.mem_union.mpr (.inl hm)
  · rw [hpy]

/-- Add the part of the prescribed set outside the opposite commitment.
Only finitely many elements are thereby lost. -/
theorem Labels.dense (h : Labels V U T X Y) (ha : a ∈ U) (hq : q ∈ aleph1In V) :
    ∃ p ∈ aleph1In V, Covers X Y c a p ∧ Extends X Y c p q := by
  by_cases hv : Valid X Y c q
  · exact h.dense_valid ha hq hv
  have h₀ : Valid X Y c ∅ := by
    intro m _ hm
    exact (ZFSet.notMem_empty m (h.zero.1 ▸ hm)).elim
  obtain ⟨p, hp, hc, -⟩ := h.dense_valid ha zero_mem_aleph1 h₀
  exact ⟨p, hp, hc, .of_invalid hv⟩

end TopologyByExample.Forcing.OrbitSplit
