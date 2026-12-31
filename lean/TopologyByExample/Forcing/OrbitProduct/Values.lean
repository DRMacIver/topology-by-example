/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Action

/-!
# Shift-invariant labelling by single ordinals

Send an array with finite support to the supremum of its entries, still
a countable ordinal. Every countable ordinal occurs on an array supported
by a single coordinate. Permuting the entries never changes the label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e i : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

private theorem Codes.sup_mem (h : Codes V e) (hi : i ∈ W) :
    ZFSet.sUnion (ran (apply e i)) ∈ W := by
  have sub (x) (hx : x ∈ ran (apply e i)) : x ∈ W := by
    obtain ⟨d, hd⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (h.sub hi hd)).2
  have hf : {x | x ∈ ran (apply e i)}.Finite := by
    refine ((h.finite hi).image (apply (apply e i))).subset fun x hx ↦ ?_
    obtain ⟨d, hd⟩ := mem_ran.mp hx
    exact ⟨d, mem_dom.mpr ⟨x, hd⟩, apply_eq_of_mem (h.fn hi) hd⟩
  obtain ⟨β, hβ, hb⟩ := exists_bound_finite isOrdinal_aleph1In zero_mem_aleph1
    (fun _ hy ↦ ⟨_, succ_mem_aleph1 hy, ZFSet.mem_insert _ _⟩) hf sub
  have ho := isOrdinal_sUnion fun x hx ↦ isOrdinal_aleph1In.mem (sub x hx)
  refine ho.mem_of_subset_of_mem isOrdinal_aleph1In ?_ hβ
  intro x hx
  obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
  exact (isOrdinal_aleph1In.mem hβ).isTransitive _ (hb y hy) hxy

/-- A surjection onto the width of the product fixing zero and constant on
each orbit under shifts. -/
theorem Codes.exists_array_values (h : Codes V e) :
    ∃ w ∈ V, ZFSet.IsFunc W W w ∧ apply w ∅ = ∅ ∧ (∀ i ∈ W, ∃ j ∈ W, apply w j = i) ∧
      ∀ g ∈ Γ, ∀ i ∈ W, apply w (apply (shift W Γ e g) i) = apply w i := by
  classical
  have hw := aleph1In_mem (M := V)
  have hΓ := finSubsetsIn_mem hw
  have h₀ := zero_mem_aleph1 (M := V)
  let P (i t : ZFSet.{u}) := ∀ a ∈ W, a ∈ t ↔ ∃ d ∈ Γ, a ∈ apply (apply e i) d
  have he := h.mem
  obtain ⟨w, hm, hf, hp⟩ := exists_selector_of_definable hw hw
    (P := P) (by unfold P; zfdef) fun i hi ↦ by
      refine ⟨_, h.sup_mem hi, fun a _ ↦ ⟨?_, ?_⟩⟩
      · intro ha
        obtain ⟨b, hb, hab⟩ := ZFSet.mem_sUnion.mp ha
        obtain ⟨d, hd⟩ := mem_ran.mp hb
        exact ⟨d, (ZFSet.pair_mem_prod.mp (h.sub hi hd)).1,
          by rwa [apply_eq_of_mem (h.fn hi) hd]⟩
      rintro ⟨d, -, hd⟩
      by_cases hdi : d ∈ dom (apply e i)
      · exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨d, pair_apply_mem (h.fn hi) hdi⟩, hd⟩
      rw [apply_eq_empty_of_notMem_dom hdi] at hd
      exact (ZFSet.notMem_empty _ hd).elim
  have iff (i) (hi : i ∈ W) (a) : a ∈ apply w i ↔ ∃ d ∈ Γ, a ∈ apply (apply e i) d := by
    by_cases ha : a ∈ W
    · exact hp i hi a ha
    refine iff_of_false (fun hh ↦ ha
      (isOrdinal_aleph1In.isTransitive _ (apply_mem_codomain hf hi) hh)) ?_
    rintro ⟨d, -, hd⟩
    exact ha (isOrdinal_aleph1In.isTransitive _ (h.value hi d) hd)
  refine ⟨w, hm, hf, ?_, ?_, ?_⟩
  · refine ZFSet.ext fun a ↦ iff_of_false ?_ (ZFSet.notMem_empty _)
    intro ha
    obtain ⟨d, -, hd⟩ := (iff _ h₀ a).mp ha
    rw [h.zero, apply_eq_empty_of_notMem_dom (by simp)] at hd
    exact ZFSet.notMem_empty _ hd
  · intro i hi
    let f (d : ZFSet.{u}) := if d = ∅ then i else ∅
    obtain ⟨j, hj, hv⟩ := h.exists_values (Set.finite_singleton ∅)
      (by rintro _ rfl; exact empty_mem_finSubsetsIn hw) f
      (by rintro _ rfl; simpa [f] using hi) (fun d hd ↦ ite_eq_right hd)
    refine ⟨j, hj, ZFSet.ext fun a ↦ (iff j hj a).trans ⟨?_, fun ha ↦
      ⟨∅, empty_mem_finSubsetsIn hw, by simpa [hv, f] using ha⟩⟩⟩
    rintro ⟨d, -, hd⟩
    rw [hv] at hd
    unfold f at hd
    split at hd
    · exact hd
    exact (ZFSet.notMem_empty _ hd).elim
  intro g hg i hi
  ext a
  rw [iff _ (apply_mem_codomain (h.func hg) hi), iff _ hi]
  constructor
  · rintro ⟨d, hd, ha⟩
    rw [h.shift_value hg hi hd] at ha
    exact ⟨_, add_fin hw hd hg, ha⟩
  rintro ⟨d, hd, ha⟩
  refine ⟨_, add_fin hw hd hg, ?_⟩
  rwa [h.shift_value hg hi (add_fin hw hd hg), Orbit.add_right_cancel]

end TopologyByExample.Forcing.OrbitProduct
