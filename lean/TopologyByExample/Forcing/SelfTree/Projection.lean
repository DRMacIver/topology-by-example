/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SelfTree.Halves

/-!
# Trees projecting onto themselves

We ask that the odd half of every node of even length be a node, and that any
extension of the odd half lift to an extension of the node. All of this, as well
as closure under replacing prefixes, passes to models with the same `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}

/-- The result of replacing the initial segment of `y` by `x`. -/
@[expose] def patch (x y : ZFSet.{u}) := splice (dom x) x y

/-- Prefix replacement is definable. -/
theorem definable_patch : Definable3 M fun x y z ↦ z = patch x y := by
  have h : Definable3 M fun x y z ↦ x ⊆ z ∧
      (∀ p ∈ z, p ∈ x ∨ (p ∈ y ∧ ¬ ∃ ξ ∈ dom x, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair ξ b)) ∧
      ∀ p ∈ y, (¬ ∃ ξ ∈ dom x, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair ξ b) → p ∈ z := by zfdef
  apply h.of_iff
  intro ρ _
  constructor
  · rintro ⟨hx, h, hy⟩
    ext p
    rw [patch, splice, ZFSet.mem_union, ZFSet.mem_sdiff, mem_restrictBin]
    constructor
    · intro hp
      exact (h _ hp).imp id fun ⟨h₁, h₂⟩ ↦ ⟨h₁, fun h ↦ h₂ h.2⟩
    exact fun hp ↦ hp.elim (fun h ↦ hx h) fun h ↦ hy _ h.1 fun e ↦ h.2 ⟨h.1, e⟩
  intro he
  rw [he]
  refine ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun p hp ↦ ?_, fun p hp h ↦ ?_⟩
  · rw [patch, splice, ZFSet.mem_union, ZFSet.mem_sdiff, mem_restrictBin] at hp
    exact hp.imp id fun h ↦ ⟨h.1, fun e ↦ h.2 ⟨h.1, e⟩⟩
  rw [patch, splice, ZFSet.mem_union, ZFSet.mem_sdiff, mem_restrictBin]
  exact .inr ⟨hp, fun e ↦ h e.2⟩

/-- Binary sequences with a replaced prefix remain binary. -/
theorem patch_bin (hx : Bin α x) (hy : Bin β y) (hs : α ⊆ β) : Bin β (patch x y) := by
  rw [patch, hx.dom_eq]
  exact splice_bin hx hy hs

/-- A replacement extends the prescribed prefix. -/
theorem subset_patch (x y : ZFSet.{u}) : x ⊆ patch x y := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- Replacement with a fixed prefix respects inclusion. -/
theorem patch_mono (hx : Bin α x) (hy : Bin β y) (hz : Bin γ z) (hs : α ⊆ β) (h : y ⊆ z) :
    patch x y ⊆ patch x z := by
  intro p hp
  obtain ⟨ξ, -, b, -, rfl⟩ := (patch_bin hx hy hs).cases hp
  exact (mem_splice hz).mpr (((mem_splice hy).mp hp).imp id fun e ↦ ⟨h e.1, e.2⟩)

/-- If the replacement of `y` is extended to `z`, the old prefix can be restored on `z`. -/
theorem restore (hx : Bin α x) (hy : Bin β y) (hz : Bin γ z) (hs : α ⊆ β)
    (h : patch x y ⊆ z) :
    y ⊆ patch (restrictBin y α) z ∧ patch x (patch (restrictBin y α) z) = z := by
  have hr : Bin α (restrictBin y α) := restrictBin_isFunc hs hy
  have hαγ := hx.dom_subset hz (fun _ hp ↦ h (subset_patch x y hp))
  have hv := patch_bin hr hz hαγ
  constructor
  · intro p hp
    obtain ⟨ξ, -, b, -, rfl⟩ := hy.cases hp
    by_cases hξ : ξ ∈ α
    · exact subset_patch _ _ ((mem_cut hy).mpr ⟨hp, hξ⟩)
    exact (mem_splice hz).mpr (.inr ⟨h ((mem_splice hy).mpr
      (.inr ⟨hp, hx.dom_eq.symm ▸ hξ⟩)), hr.dom_eq.symm ▸ hξ⟩)
  apply eq_of_sub (patch_bin hx hv hαγ) hz
  intro p hp
  obtain ⟨ξ, -, b, -, rfl⟩ := (patch_bin hx hv hαγ).cases hp
  rcases (mem_splice hv).mp hp with hp | ⟨hp, he⟩
  · exact h (subset_patch _ _ hp)
  rcases (mem_splice hz).mp hp with hp | hp
  · exact (he (hx.dom_eq.symm ▸ hr.idx hp)).elim
  exact hp.1

/-- Closure under replacing an initial segment by any node of its length. -/
@[expose] def Patching (P : ZFSet.{u}) : Prop :=
  ∀ x ∈ P, ∀ y ∈ P, dom x ⊆ dom y → patch x y ∈ P

/-- Projection onto the odd digits, with extension lifting. -/
structure Projects (M : Set ZFSet.{u}) [TransitiveModel M] (P : ZFSet.{u}) : Prop where
  /-- Every even length node projects to a node. -/
  project : ∀ y ∈ P, ∀ α ∈ aleph1In M, Bin (double M α) y → ∃ x ∈ P, Reads M x y
  /-- Extensions of a projection lift to extensions in the tree. -/
  lift : ∀ x ∈ P, ∀ q ∈ P, Reads M x q → ∀ y ∈ P, x ⊆ y → ∃ r ∈ P, q ⊆ r ∧ Reads M y r

/-- The odd-half relation is absolute when `ω₁` is unchanged. -/
theorem reads_iff {N : Set ZFSet.{u}} [TransitiveModel N] (h : aleph1In N = aleph1In M) :
    Reads N x y ↔ Reads M x y := by
  unfold Reads Half odd
  rw [h, double_eq_of_aleph1In_eq h]

/-- Projection and lifting are absolute when `ω₁` is unchanged. -/
theorem Projects.mono {N : Set ZFSet.{u}} [TransitiveModel N] (H : Projects M P)
    (h : aleph1In N = aleph1In M) : Projects N P where
  project y hy α hα hb := by
    rw [h] at hα
    rw [double_eq_of_aleph1In_eq h] at hb
    obtain ⟨x, hx, hr⟩ := H.project y hy α hα hb
    exact ⟨x, hx, (reads_iff h).mpr hr⟩
  lift x hx q hq hr y hy hs := by
    obtain ⟨r, hr, he, hl⟩ := H.lift x hx q hq ((reads_iff h).mp hr) y hy hs
    exact ⟨r, hr, he, (reads_iff h).mpr hl⟩

/-- The projection of a node of length `2·α` has length `α`. -/
theorem Half.length {h} (H : Half M h x y) (ha : α ∈ aleph1In M)
    (hy : Bin (double M α) y) : Bin α x := by
  obtain ⟨β, hβ, hx, hb, -⟩ := H
  exact double_inj hβ ha (hb.dom_eq.symm.trans hy.dom_eq) ▸ hx

/-- The node projecting to a node of length `α` has length `2·α`. -/
theorem Half.length' {h} (H : Half M h x y) (hx : Bin α x) : Bin (double M α) y := by
  obtain ⟨β, -, hb, hy, -⟩ := H
  exact hb.dom_eq.symm.trans hx.dom_eq ▸ hy

/-- The root, viewed as a binary sequence. -/
theorem empty_bin : Bin ∅ (∅ : ZFSet.{u}) :=
  ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The empty node projects to itself. -/
theorem empty_reads : Reads M ∅ ∅ :=
  ⟨∅, zero_mem, empty_bin, (double_eq (zero_mem (M := M))
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)).symm ▸ empty_bin,
    fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

end TopologyByExample.Forcing.SelfTree
