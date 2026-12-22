/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolOracle
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Stationary sets for the endpoints of the finite pools

Number the predecessors of each countable ordinal injectively by naturals.
For each fixed predecessor some number represents it on a stationary set.
One number works for uncountably many predecessors, giving disjoint
stationary sets for all endpoints and a further set of inactive stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order Cardinal

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics

private theorem disjoint_stations (hcf : Order.cof I ≠ ℵ₀) :
    ∃ S : I → Set I, (∀ x, IsStationary (S x)) ∧
      (∀ x, ∀ a ∈ S x, IsSuccLimit a) ∧
      ∀ x y a, a ∈ S x → a ∈ S y → x = y := by
  choose code hinj using fun a : I ↦ Countable.exists_injective_nat (Iio a)
  let cell (x : I) (n : ℕ) := {a : I | IsSuccLimit a ∧ ∃ h : x < a, code a ⟨x, h⟩ = n}
  have pick (x : I) : ∃ n, IsStationary (cell x n) := by
    apply (isStationary_iUnion_iff_of_countable hcf).mp
    intro C hc
    obtain ⟨a, ha, hac, hxa⟩ := isClub_limitStages.isStationary hcf (hc.inter_Ioi x)
    exact ⟨a, mem_iUnion.mpr ⟨_, ha, hxa, rfl⟩, hac⟩
  choose label hlabel using pick
  have hI : #I = ℵ₁ := by
    change #(RudinDowker.Index 0) = ℵ₁
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  obtain ⟨n, hn⟩ := Cardinal.infinite_pigeonhole label
    (by rw [hI]; exact aleph0_lt_aleph_one.le)
    (by rw [hI, mk_nat, isRegular_aleph_one.cof_ord]; exact aleph0_lt_aleph_one)
  obtain ⟨e⟩ := (show #I ≤ #(label ⁻¹' {n}) from hn.ge)
  refine ⟨fun x ↦ cell (e x).val n, fun x ↦ ?_, fun _ _ h ↦ h.1, ?_⟩
  · have hs := hlabel (e x).val
    rw [show label (e x).val = n from (e x).property] at hs
    exact hs
  rintro x y a ⟨_, hx, hxn⟩ ⟨_, hy, hyn⟩
  apply e.injective
  exact Subtype.ext (congrArg (fun z : Iio a ↦ z.val) (hinj a (hxn.trans hyn.symm)))

/-- Assign stationarily many countable limit stages to every endpoint and
keep inactive limit stages closed under any prescribed ordinal function. -/
theorem exists_stations :
    ∃ (active : Set I) (tip : I → I), (∀ a ∈ active, IsSuccLimit a) ∧
      (∀ x, IsStationary {a ∈ active | tip a = x}) ∧
      ∀ f : I → I, ∃ a, IsSuccLimit a ∧ a ∉ active ∧ ∀ b < a, f b < a := by
  classical
  let := SuccOrder.ofLinearWellFoundedLT I
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      aleph0_lt_aleph_one.ne'
  obtain ⟨S, hs, hl, hu⟩ := disjoint_stations hcf
  let active := {a | ∃ x : I, a ∈ S (succ x)}
  let tip (a : I) := if h : ∃ x : I, a ∈ S (succ x) then h.choose else ⊥
  refine ⟨active, tip, ?_, ?_, ?_⟩
  · rintro a ⟨x, hx⟩
    exact hl _ _ hx
  · intro x
    refine (hs (succ x)).mono fun a ha ↦ ?_
    have h : ∃ y : I, a ∈ S (succ y) := ⟨x, ha⟩
    exact ⟨h, (dite_eq_left h).trans (succ_injective (hu _ _ _ h.choose_spec ha))⟩
  intro f
  have hc : IsClub {a : I | ∀ b < a, f b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (f b))
  obtain ⟨a, ha, hf⟩ := hs ⊥ hc
  refine ⟨a, hl _ _ ha, ?_, hf⟩
  rintro ⟨x, hx⟩
  exact succ_ne_bot x (hu _ _ _ hx ha)

end TopologyByExample.LabelledLadders
