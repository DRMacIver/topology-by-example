/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Step

/-!
# Assembling levels of a normal tree

The requirements on individual levels give closure under restrictions, arbitrary
extensions and replacements of initial segments. At a height closed under successors
the tree is normal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}

/-- The levels below height `δ` satisfy the structural requirements. -/
structure Built (M : Set ZFSet.{u}) [TransitiveModel M] (δ P : ZFSet.{u}) : Prop where
  /-- The height is an ordinal. -/
  ord : ZFSet.IsOrdinal δ
  /-- All levels have countable indices. -/
  sub : δ ⊆ aleph1In M
  /-- The tree is in the model. -/
  mem : P ∈ M
  /-- Every node has length below the height. -/
  height : ∀ {p}, p ∈ P → dom p ∈ δ
  /-- The tree is the sequence of levels satisfying the requirements. -/
  level : ∀ α ∈ δ, ∃ T L, (∀ q, q ∈ T ↔ q ∈ P ∧ dom q ∈ α) ∧
    (∀ q, q ∈ L ↔ q ∈ P ∧ dom q = α) ∧ Shape M α T L

namespace Built

variable (H : Built M δ P)
include H

/-- Every node is a binary sequence. -/
theorem bin (hp : p ∈ P) : Bin (dom p) p := by
  obtain ⟨_, _, -, hl, h⟩ := H.level _ (H.height hp)
  exact (h.2.2.1 _ ((hl _).mpr ⟨hp, rfl⟩)).1

/-- Every prescribed level has a node. -/
theorem node (hα : α ∈ δ) : ∃ x ∈ P, Bin α x := by
  obtain ⟨_, L, -, hl, h⟩ := H.level _ hα
  have hex : ∃ x, x ∈ L := by
    by_contra hh
    push Not at hh
    exact h.2.1 (ZFSet.ext fun z ↦ by simp only [hh z, ZFSet.notMem_empty])
  obtain ⟨x, hx⟩ := hex
  exact ⟨x, ((hl x).mp hx).1, (h.2.2.1 x hx).1⟩

/-- The tree contains all proper initial segments. -/
theorem cut (hp : p ∈ P) (hα : α ∈ dom p) : restrictBin p α ∈ P := by
  obtain ⟨_, _, ht, hl, h⟩ := H.level _ (H.height hp)
  obtain ⟨q, hq, hb, hs⟩ := (h.2.2.1 _ ((hl _).mpr ⟨hp, rfl⟩)).2.1 _ hα
  rw [restrictBin_of_subset hb (H.bin hp) hs]
  exact ((ht q).mp hq).1

/-- The tree contains even the improper initial segment. -/
theorem cut_le (hp : p ∈ P) (hα : α ∈ δ) (hs : α ⊆ dom p) :
    restrictBin p α ∈ P := by
  rcases (H.ord.mem hα).mem_trichotomous (H.ord.mem (H.height hp)) with h | h | h
  · exact H.cut hp h
  · rwa [h, restrictBin_eq_self (H.bin hp)]
  exact (ZFSet.mem_irrefl _ (hs h)).elim

/-- The tree is closed under prefix replacement. -/
theorem patching : Patching P := by
  intro x hx y hy hs
  rcases (H.ord.mem (H.height hx)).mem_trichotomous (H.ord.mem (H.height hy)) with h | h | h
  · obtain ⟨_, _, ht, hl, hh⟩ := H.level _ (H.height hy)
    obtain ⟨z, hz, rfl⟩ := (hh.2.2.1 _ ((hl y).mpr ⟨hy, rfl⟩)).2.2 _
      ((ht x).mpr ⟨hx, h⟩)
    exact ((hl _).mp hz).1
  · have hyb : Bin (dom x) y := h.symm ▸ H.bin hy
    rwa [← eq_of_sub (H.bin hx) (patch_bin (H.bin hx) hyb subset_rfl) (subset_patch x y)]
  exact (ZFSet.mem_irrefl _ (hs h)).elim

/-- Every node extends to any prescribed longer level. -/
theorem extend (hp : p ∈ P) (hα : α ∈ δ) (hs : dom p ⊆ α) :
    ∃ x ∈ P, Bin α x ∧ p ⊆ x := by
  obtain ⟨y, hy, hb⟩ := H.node hα
  exact ⟨patch p y, H.patching _ hp _ hy (by rw [hb.dom_eq]; exact hs),
    patch_bin (H.bin hp) hb hs, subset_patch p y⟩

/-- Appending a digit gives a node if the successor level is present. -/
theorem append (hp : p ∈ P) (hb : Bin α p) (ha : a ∈ zfNat.{u} 2)
    (hα : insert α α ∈ δ) : insert (ZFSet.pair α a) p ∈ P := by
  obtain ⟨_, _, ht, hl, hh⟩ := H.level _ hα
  exact ((hl _).mp (hh.2.2.2.1 _ (ZFSet.mem_insert α α) rfl p
    ((ht p).mpr ⟨hp, hb.dom_eq.symm ▸ ZFSet.mem_insert _ _⟩) hb a ha)).1

/-- Normality at any nonzero limit height. -/
theorem normal (hl : IsLimitOrdinal δ) : NormalTree δ P := by
  obtain ⟨x, hx, -⟩ := H.node (empty_mem_of_isOrdinal hl.1 hl.2.1)
  refine ⟨fun p hp ↦ ⟨_, H.height hp, H.bin hp⟩, fun h ↦ ZFSet.notMem_empty _ (h ▸ hx),
    fun _ hp _ hα ↦ H.cut hp hα, fun _ hp _ ha ↦
      H.append hp (H.bin hp) ha (hl.2.2 _ (H.height hp)), fun p hp _ hα hs ↦ ?_⟩
  obtain ⟨q, hq, hb, h⟩ := H.extend hp hα hs
  exact ⟨q, hq, hb.dom_eq, h⟩

end Built

end TopologyByExample.Forcing.SelfTree
