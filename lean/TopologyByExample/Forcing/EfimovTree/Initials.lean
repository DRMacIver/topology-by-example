/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Refine
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Families of initial segments of a branch

On a family of initial segments of one branch, no node is covered at its own length.
Indeed, its restriction to an earlier length is already in the model containing the node.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {T : Set ZFSet.{u}} [TransitiveModel T] {A s O φ u : ZFSet.{u}}

/-- Index the restrictions of `s` by their lengths in `A`. -/
theorem exists_initial_family (hO : aleph1In T = O) (hA : A ∈ T) (hAs : A ⊆ O) (hs : s ∈ T) :
    ∃ φ, IsFamily T O ∅ φ ∧ dom φ = A ∧ ∀ x ∈ A, Member φ x (s ∩ x) x := by
  subst O
  have ho := aleph1In_mem (M := T)
  have hP := powersetIn_mem ho
  let R (x p : ZFSet.{u}) := ∃ t ∈ powersetIn T (aleph1In T),
    p = ZFSet.pair t x ∧ (∀ z ∈ t, z ∈ x) ∧ ∀ z ∈ x, z ∈ t ↔ z ∈ s
  let φ := ZFSet.pairSep R A (ZFSet.prod (powersetIn T (aleph1In T)) (aleph1In T))
  have hφ : φ ∈ T := pairSep_mem (by unfold R; tvdef) hA (prod_mem hP ho)
  have hcut {x : ZFSet.{u}} (hx : x ∈ A) : s ∩ x ∈ T := inter_mem hs (trans hA hx)
  have hm (x) (hx : x ∈ A) : Member φ x (s ∩ x) x := by
    have hsub : s ∩ x ⊆ aleph1In T := fun _ h ↦ mem_aleph1_trans (ZFSet.mem_inter.mp h).2 (hAs hx)
    have hcut' := (mem_powersetIn ho).mpr ⟨hcut hx, hsub⟩
    exact pair_mem_pairSep.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hcut', hAs hx⟩, _, hcut', rfl,
      fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun _ h ↦ ZFSet.mem_inter.trans (and_iff_left h)⟩
  have hmem {x p : ZFSet.{u}} (hp : ZFSet.pair x p ∈ φ) : x ∈ A ∧ p = ZFSet.pair (s ∩ x) x := by
    obtain ⟨hx, -, t, -, rfl, ht, hh⟩ := pair_mem_pairSep.mp hp
    suffices he : t = s ∩ x from ⟨hx, by rw [he]⟩
    ext z
    rw [ZFSet.mem_inter]
    exact ⟨fun h ↦ ⟨(hh z (ht z h)).mp h, ht z h⟩, fun h ↦ (hh z h.2).mpr h.1⟩
  refine ⟨φ, ⟨hφ, fun _ _ _ hp hq ↦ (hmem hp).2.trans (hmem hq).2.symm, fun x p hp ↦ ?_,
    ZFSet.mem_insert _ _, zero_mem_aleph1⟩, ?_, hm⟩
  · obtain ⟨hx, rfl⟩ := hmem hp
    exact ⟨hAs hx, _, hcut hx, _, hAs hx, rfl, zfInter_subset_right, fun _ h _ ↦ h, .inl rfl⟩
  · ext x
    exact mem_dom.trans ⟨fun ⟨_, hp⟩ ↦ (hmem hp).1, fun hx ↦ ⟨_, hm x hx⟩⟩

theorem not_covered_initial {M : CTM.{u}} {U : BookFrame M} {B : Book M U} [Book.Ccc B]
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hφ : IsFamily (St hG B.index_top) O ∅ φ)
    (hm : ∀ x ∈ dom φ, Member φ x (s ∩ x) x) (hu : u ∈ aleph1In M.carrier) :
    ¬ Covered hG φ u (s ∩ u) u := by
  rintro ⟨w, hw, t, a, ht, ρ, hρ, σ, hσ, h₁, h₂, hρσ⟩
  obtain ⟨rfl, rfl⟩ := hφ.member_unique (hm w (mem_dom_of_member ht)) ht
  rw [inter_eq_self zfInter_subset_right] at h₁
  have hsub {x} (hx : x ∈ aleph1In M.carrier) : s ∩ x ⊆ aleph1In M.carrier :=
    fun _ h ↦ mem_aleph1_trans (ZFSet.mem_inter.mp h).2 hx
  obtain ⟨hl, hs⟩ := h₁.mem hG (hsub hu) (B.index_lt hρ)
  have hwO := mem_aleph1_trans hw hu
  have he : (s ∩ u) ∩ w = s ∩ w := by
    ext z
    simp only [ZFSet.mem_inter]
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, mem_aleph1In_trans hu h.2 hw⟩, h.2⟩⟩
  have hwN := ground_subset hG (B.index_lt hρ) (trans aleph1In_mem hwO)
  exact ((isLevel_iff hG B.index_top (B.index_lt hσ) (B.index_subset (B.index_lt hσ)) (hsub hwO)
    empty_subset_aleph1).mp h₂).2.2.2 ρ hρσ hl ⟨he ▸ inter_mem hs hwN, empty_mem _⟩

end TopologyByExample.Forcing.EfimovTree
