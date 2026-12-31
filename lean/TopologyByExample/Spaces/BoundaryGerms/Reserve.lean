/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Operators.PairedSpace

/-!
# Reserving distinct points in the Cantor set

For each countable set with uncountable closure, prescribe
continuum many fresh points of that closure at each countable
ordinal. A further continuum of points is left unused.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open Cardinal

/-- The ordinary Cantor space. -/
abbrev Bits := ℕ → Bool

/-- A sequence whose closure is uncountable. -/
abbrev Test := {s : ℕ → Bits // ¬ (closure (range s)).Countable}

/-- The ordinal is the rank at which the request is made.
The last coordinate supplies continuum many repetitions. -/
abbrev Request := Test × OmegaOne × Bits

theorem size : #Bits = 𝔠 := by
  rw [show Bits = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat]
  rfl

private theorem small : #(Request ⊕ Bits) ≤ 𝔠 := by
  have ht : #Test ≤ 𝔠 := by
    refine (mk_le_of_injective
      (show Injective (Subtype.val : Test → ℕ → Bits) from Subtype.val_injective)).trans ?_
    rw [mk_arrow, lift_id, lift_id, size, mk_nat, continuum_power_aleph0]
  have ho : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  unfold Request
  simp only [mk_sum, mk_prod, lift_id, ho, size]
  exact Cardinal.add_le_of_le aleph0_le_continuum
    (Cardinal.mul_le_of_le aleph0_le_continuum ht
      (Cardinal.mul_le_of_le aleph0_le_continuum aleph_one_le_continuum le_rfl)) le_rfl

private def room (s : Test) : Set Bits := closure (range s.val) \ range s.val

private theorem available (s : Test) : 𝔠 ≤ #(room s) := by
  have : PolishSpace Bits := {}
  obtain ⟨f, hf, -, hi⟩ :=
    isClosed_closure.exists_nat_bool_injection_of_not_countable s.property
  have hb : 𝔠 ≤ #(closure (range s.val)) := by
    rw [← size, ← mk_range_eq f hi]
    exact mk_le_mk_of_subset hf
  have hs : (closure (range s.val)).Infinite := fun h ↦ s.property h.countable
  have ht : #(range s.val) < #(closure (range s.val)) :=
    mk_range_le.trans_lt (mk_le_aleph0.trans_lt (aleph0_lt_continuum.trans_le hb))
  unfold room
  rw [mk_sdiff_eq_left hs ht]
  exact hb

/-- Distinct sites with a specified reservoir of unused points. -/
structure Assignment where
  /-- The point chosen for a request. -/
  site : Request → Bits
  /-- It lies in the closure of the requested sequence but is not one of its terms. -/
  fresh : ∀ a, site a ∈ closure (range a.1.val) \ range a.1.val
  /-- Different requests receive different points. -/
  unique : Injective site
  /-- A family of continuum many further points. -/
  spare : Bits → Bits
  /-- The further points are distinct. -/
  different : Injective spare
  /-- No further point is used for a request. -/
  unused : ∀ x, spare x ∉ range site

theorem assign : Nonempty Assignment := by
  let S : Request ⊕ Bits → Set Bits := Sum.elim
    (fun a ↦ closure (range a.1.val) \ range a.1.val) (fun _ ↦ univ)
  have h (a) : #(Request ⊕ Bits) ≤ #(S a) := by
    apply small.trans
    rcases a with a | x
    · exact available a.1
    change 𝔠 ≤ #(univ : Set Bits)
    rw [mk_univ, size]
  obtain ⟨f, hf, hg⟩ := exists_injective_choice S h
  exact ⟨f ∘ Sum.inl, (fun a ↦ hg (.inl a)), hf.comp Sum.inl_injective,
    f ∘ Sum.inr, hf.comp Sum.inr_injective, fun x ⟨a, ha⟩ ↦ Sum.inl_ne_inr (hf ha)⟩

/-- Fix one assignment. All the arguments work for any such choice. -/
def chosen : Assignment := Classical.choice assign

end TopologyByExample.BoundaryGerms
