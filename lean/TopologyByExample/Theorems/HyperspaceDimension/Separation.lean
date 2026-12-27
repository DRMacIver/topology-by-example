/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Spaces.UniversalHI.Components
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Linarith

/-!
# Separating two pairs of closed sets

To separate `A` and `B` by a function nonzero on a closed set `Z`,
it suffices that no continuum contained in `Z` meets both of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X]

/-- Values on the two prescribed sides. -/
def Sides (A B : Set X) (u : C(X, ℝ)) : Prop :=
  (∀ x ∈ A, u x = -1) ∧ ∀ x ∈ B, u x = 1

/-- No subcontinuum of `Z` connects the given two sets. -/
def Safe (A B Z : Set X) : Prop :=
  ∀ K ⊆ Z, IsCompact K → IsConnected K → (K ∩ A).Nonempty → (K ∩ B).Nonempty → False

/-- Disjoint separation for any two pairs of disjoint closed sets. -/
def PairSeparation (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B C D : Set X, IsClosed A → IsClosed B → IsClosed C → IsClosed D →
    Disjoint A B → Disjoint C D →
    ∃ u v : C(X, ℝ), Sides A B u ∧ Sides C D v ∧ ∀ x, u x = 0 → v x ≠ 0

variable [CompactSpace X] [T2Space X]
variable {A B Z : Set X}

theorem Safe.separator (h : Safe A B Z) (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (hz : IsClosed Z) :
    ∃ u : C(X, ℝ), Sides A B u ∧ ∀ x ∈ Z, u x ≠ 0 := by
  have he : Disjoint (UniversalHI.hull Z (Z ∩ A)) B := by
    apply disjoint_left.mpr
    intro x hx hxb
    obtain ⟨K, hk, hc, hp, hxk, y, hy, -, hya⟩ := UniversalHI.hull_witness hz hx
    exact h K hk hc ⟨⟨x, hxk⟩, hp⟩ ⟨y, hy, hya⟩ ⟨x, hxk, hxb⟩
  obtain ⟨U, hu, hl, hs, -, hd'⟩ := UniversalHI.exists_relative_clopen hz
    (hz.inter ha) hb inter_subset_left he
  have hdis : Disjoint (A ∪ U) (B ∪ (Z \ U)) := by
    apply disjoint_left.mpr
    rintro x (h | h) (k | k)
    · exact disjoint_left.mp hd h k
    · exact k.2 (hs ⟨k.1, h⟩)
    · exact disjoint_left.mp hd' h k
    · exact k.2 h
  obtain ⟨f, hf, hg, -⟩ :=
    exists_continuous_zero_one_of_isClosed (ha.union hu) (hb.union hl) hdis
  let u : C(X, ℝ) := ⟨fun x ↦ 2 * f x - 1, (continuous_const.mul f.continuous).sub
    continuous_const⟩
  have h₀ (x) (h : x ∈ A ∪ U) : u x = -1 := by
    change 2 * f x - 1 = -1
    rw [show f x = 0 from hf h]
    norm_num
  have h₁ (x) (h : x ∈ B ∪ (Z \ U)) : u x = 1 := by
    change 2 * f x - 1 = 1
    rw [show f x = 1 from hg h]
    norm_num
  refine ⟨u, ⟨fun x hx ↦ h₀ _ (.inl hx), fun x hx ↦ h₁ _ (.inl hx)⟩, ?_⟩
  intro x hx
  by_cases he : x ∈ U
  · rw [h₀ _ (.inr he)]
    norm_num
  · rw [h₁ _ (.inr ⟨hx, he⟩)]
    exact one_ne_zero

/-- Near a light fibre no continuum joins the two prescribed closed sets. -/
theorem safe_near_fibre {Y : Type*} [TopologicalSpace Y] [T2Space Y] (f : C(X, Y))
    (ht : ∀ y, IsTotallyDisconnected (f ⁻¹' {y}))
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) (y : Y) :
    ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ Safe A B (f ⁻¹' U) := by
  have hs : Safe A B (f ⁻¹' {y}) := by
    rintro K hk - hc ⟨x, hx, ha⟩ ⟨z, hz, hb⟩
    exact disjoint_left.mp hd ha ((ht y K hk hc.2 hx hz).symm ▸ hb)
  obtain ⟨u, hu, hn⟩ := hs.separator ha hb hd (isClosed_singleton.preimage f.continuous)
  let U := (f '' (u ⁻¹' {0}))ᶜ
  have ho : IsOpen U := (f.continuous.isClosedMap _ (isClosed_singleton.preimage
    u.continuous)).isOpen_compl
  refine ⟨U, ho, fun ⟨x, hx, e⟩ ↦ hn x e hx, ?_⟩
  rintro K hk - hc ⟨x, hx, hxa⟩ ⟨z, hz, hzb⟩
  have h₀ : (0 : ℝ) ∈ u '' K := by
    apply (hc.2.image _ u.continuous.continuousOn).Icc_subset
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hz)
    rw [hu.1 x hxa, hu.2 z hzb]
    norm_num
  obtain ⟨w, hw, e⟩ := h₀
  exact hk hw ⟨w, e, rfl⟩

end TopologyByExample.HyperspaceDimension
