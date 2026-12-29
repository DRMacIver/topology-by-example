/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Parameters
import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.Capture.Steps.Branch.Bijection
import TopologyByExample.Forcing.Definability.Choice

/-!
# Numbering triples and recovering the height of a label

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e r : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

theorem exists_numbers : ∃ e r, Numbers V e r := by
  let X := ZFSet.prod W (ZFSet.prod W Γ)
  let Y := W \ {∅}
  have hw := aleph1In_mem (M := V)
  have hg := finSubsetsIn_mem hw
  have hx : X ∈ V := prod_mem hw (prod_mem hw hg)
  have hy : Y ∈ V := sdiff_mem hw (singleton_mem (empty_mem V))
  have hi := hasInjectionIn_refl hw
  have hc := isCardinalIn_aleph1In (M := V)
  have hs := omega_subset_aleph1In (M := V)
  have h0 := hs ZFSet.omega_zero
  have hd := empty_mem_finSubsetsIn hw
  have hl : HasInjectionIn V X W := hasInjectionIn_prod_of_bounds hw hc hs hw
    (prod_mem hw hg) hi (hasInjectionIn_prod_of_bounds hw hc hs hw hg hi
      (hasInjectionIn_finSubsetsIn hw hw hc hs hi))
  have hu : HasInjectionIn V W Y := by
    refine hasInjectionIn_of_selector (P := fun i y ↦ y = insert i i) hw hy (by zfdef)
      (fun i h ↦ ⟨_, ZFSet.mem_sdiff.mpr ⟨succ_mem_aleph1 h, ?_⟩, rfl⟩)
      (fun _ _ _ _ _ _ h h' ↦ insert_self_inj (h.symm.trans h'))
    intro he
    exact ZFSet.notMem_empty i (ZFSet.mem_singleton.mp he ▸ ZFSet.mem_insert i i)
  have hr : HasInjectionIn V Y X := by
    refine hasInjectionIn_of_selector (P := fun y x ↦ x = ZFSet.pair y (ZFSet.pair ∅ ∅)) hy hx
      (by zfdef) (fun _ h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sdiff.mp h).1,
        ZFSet.pair_mem_prod.mpr ⟨h0, hd⟩⟩, rfl⟩) ?_
    exact fun _ _ _ _ _ _ h h' ↦ (ZFSet.pair_inj.mp (h.symm.trans h')).1
  obtain ⟨e, he, h, _, hsurj⟩ := CaptureBranch.bijection_of_injections hx hy
    (hasInjectionIn_trans hx hw hy hl hu) hr
  obtain ⟨r, hm, hrf, hval⟩ := exists_selector_of_definable hy hx
    (P := fun y x ↦ ZFSet.pair x y ∈ e) (by zfdef) hsurj
  refine ⟨e, r, he, hm, fun a ha ξ hξ d hd ↦ ?_, fun i hi hn ↦ ?_⟩
  · have ht : ZFSet.pair a (ZFSet.pair ξ d) ∈ X :=
      ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hξ, hd⟩⟩
    have hy' := apply_mem_codomain h.1 ht
    obtain ⟨hw', hn⟩ := ZFSet.mem_sdiff.mp hy'
    exact ⟨hw', fun e ↦ hn (ZFSet.mem_singleton.mpr e), h.apply_inj
      (apply_mem_codomain hrf hy') ht (apply_eq_of_mem (isFunction_of_isFunc h.1) (hval _ hy'))⟩
  obtain ⟨x, hx, he⟩ := hsurj i (ZFSet.mem_sdiff.mpr ⟨hi, fun h ↦ hn (ZFSet.mem_singleton.mp h)⟩)
  obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨ξ, hξ, d, hd, rfl⟩ := ZFSet.mem_prod.mp hy
  exact ⟨_, ha, _, hξ, _, hd, apply_eq_of_mem (isFunction_of_isFunc h.1) he⟩

/-- A single ground function gives the bound at all tower stages. -/
theorem Numbers.bounds (n : Numbers V e r) :
    ∃ b ∈ V, (∀ i ∈ W, apply b i ∈ W) ∧
      ∀ a ∈ W, ∀ ξ ∈ W, ∀ d ∈ Γ, apply b (apply e (ZFSet.pair a (ZFSet.pair ξ d))) = ξ := by
  have hw := aleph1In_mem (M := V)
  have hg := finSubsetsIn_mem hw
  have hr := n.read
  let P (i ξ : ZFSet.{u}) := i ≠ ∅ → ∃ a ∈ W, ∃ d ∈ Γ,
    apply r i = ZFSet.pair a (ZFSet.pair ξ d)
  have hp (i) (hi : i ∈ W) : ∃ ξ ∈ W, P i ξ := by
    by_cases h : i = ∅
    · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h' ↦ (h' h).elim⟩
    obtain ⟨a, ha, ξ, hξ, d, hd, rfl⟩ := n.dec i hi h
    exact ⟨_, hξ, fun _ ↦ ⟨_, ha, _, hd, (n.enc _ ha _ hξ _ hd).2.2⟩⟩
  obtain ⟨b, hb, hf, hc⟩ := exists_selector_of_definable hw hw (P := P) (by zfdef) hp
  refine ⟨b, hb, fun _ hi ↦ apply_mem_codomain hf hi, fun _ ha _ hξ _ hd ↦ ?_⟩
  obtain ⟨hi, hn, he⟩ := n.enc _ ha _ hξ _ hd
  obtain ⟨_, _, _, _, h⟩ := hc _ hi hn
  exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h.symm.trans he)).2).1

end TopologyByExample.Forcing.OrbitTower
