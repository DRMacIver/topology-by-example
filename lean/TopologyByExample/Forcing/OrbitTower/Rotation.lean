/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Adjustment

/-!
# The group action on tower labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e r C T H ξ δ : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

private theorem inactive (h : δ ∈ H) (hξ : ξ ∈ δ) : active {δ} H ξ = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun i hi ↦ ?_
  obtain ⟨h₀, h₁⟩ := ZFSet.mem_sdiff.mp hi
  obtain rfl := ZFSet.mem_singleton.mp h₀
  refine h₁ (ZFSet.mem_sdiff.mpr ⟨h, fun hh ↦ ?_⟩)
  rcases ZFSet.mem_insert_iff.mp hh with rfl | he
  exacts [ZFSet.mem_irrefl _ hξ, ZFSet.mem_asymm hξ he]

private theorem empty_active (H ξ : ZFSet.{u}) : active ∅ H ξ = ∅ :=
  (ZFSet.eq_empty _).mpr fun _ h ↦ ZFSet.notMem_empty _ (ZFSet.mem_sdiff.mp h).1

/-- The original labels and their height bounds can be fixed before choosing
the sets of heights, hence before choosing any of the individual actions. -/
theorem Numbers.rotations (n : Numbers V e r) (ht : T ∈ V) :
    ∃ b ∈ V, ∀ C ∈ V, (∀ β ∈ T, apply C β ⊆ W) →
      ∃ Y, dom Y = T ∧ LocalAction V Y ∧ BoundedAt V Y C b ∧
        Rotates V T e C (fun g β ↦ apply (apply Y β) g) := by
  obtain ⟨b, hm, hb, he⟩ := n.bounds
  refine ⟨b, hm, fun C hc hsub ↦ ?_⟩
  obtain ⟨Y, hy, hd, ht'⟩ := n.table hc ht
  have hh (β) (h : β ∈ dom Y) := ht' _ (hd ▸ h)
  have h₀ := empty_mem_finSubsetsIn (aleph1In_mem (M := V))
  refine ⟨Y, hd, ⟨hy, fun _ h _ hg ↦ (hh _ h _ hg).1, fun _ h _ hg ↦ (hh _ h _ hg).2.1,
    fun β h i hi ↦ ?_, fun β h g hg k hk i hi ↦ ?_⟩,
    fun β h i hi ↦ ⟨hb _ hi, fun δ hδ hξ ↦ ?_⟩,
    fun β h g hg ↦ (ht' β h g hg).2.2⟩
  · by_cases h' : i = ∅
    · subst i
      exact (hh β h _ h₀).2.1
    obtain ⟨a, ha, ξ, hξ, d, hd, rfl⟩ := n.dec i hi h'
    rw [(hh β h _ h₀).2.2 a ha ξ hξ d hd, empty_active, add_empty]
  · have ha := add_fin aleph1In_mem hg hk
    by_cases h' : i = ∅
    · subst i
      rw [(hh β h _ hk).2.1, (hh β h _ hg).2.1, (hh β h _ ha).2.1]
    obtain ⟨a, ha', ξ, hξ, d, hd', rfl⟩ := n.dec i hi h'
    rw [(hh β h _ hk).2.2 _ ha' _ hξ _ hd',
      (hh β h _ hg).2.2 _ ha' _ hξ _ (add_fin aleph1In_mem hd' (active_mem hk _ _)),
      (hh β h _ ha).2.2 _ ha' _ hξ _ hd', Orbit.add_assoc, Orbit.add_comm (active k _ _)]
    simp only [active, add_sdiff]
  have hg := singleton_mem_finSubsetsIn aleph1In_mem (hsub β (hd ▸ h) hδ)
  by_cases h' : i = ∅
  · subst i
    exact (hh β h _ hg).2.1
  obtain ⟨a, ha, ζ, hζ, d, hd', rfl⟩ := n.dec i hi h'
  rw [he _ ha _ hζ _ hd'] at hξ
  rw [(hh β h _ hg).2.2 _ ha _ hζ _ hd', inactive hδ hξ, add_empty]

end TopologyByExample.Forcing.OrbitTower
