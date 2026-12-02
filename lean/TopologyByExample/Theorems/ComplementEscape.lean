/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SupportEnumeration

/-!
# Complementary infinite supports escaping a prescribed bound

Alternating intervals with sufficiently rapidly increasing endpoints form
an infinite set with infinite complement. At the beginning of every omitted
interval, its increasing enumeration jumps beyond the prescribed bound.
The complementary intervals give the same conclusion for its complement.
This is the explicit splitting step for the Menger/non-Hurewicz example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

/-- Coordinatewise complementation of a binary sequence. -/
def bitComplement (x : ℕ → Bool) (n : ℕ) : Bool := !(x n)

/-- Complementing a binary sequence complements its support. -/
theorem support_bitComplement (x : ℕ → Bool) : support (bitComplement x) = (support x)ᶜ := by
  ext n
  cases hx : x n <;> simp [support, bitComplement, hx]

/-- Coordinatewise complementation is continuous. -/
theorem continuous_bitComplement : Continuous bitComplement := by
  apply continuous_pi
  intro n
  exact continuous_of_discreteTopology.comp (continuous_apply n)

/-- Complementation is an involution. -/
theorem bitComplement_involutive : Function.Involutive bitComplement := by
  intro x
  funext n
  simp [bitComplement]

/-- Empty intervals in the support force jumps of the increasing enumeration. -/
theorem le_supportEnum_of_gap (x : infiniteSupport) {L R : ℕ}
    (hgap : ∀ k ∈ Ico L R, x.val k = false) : R ≤ supportEnum x L := by
  by_contra! h
  have hx := hgap _ ⟨(strictMono_supportEnum x).id_le L, h⟩
  rw [supportEnum_mem x L] at hx
  cases hx

namespace ComplementEscape

/-- Endpoints grow beyond both the previous endpoint and its prescribed bound. -/
def endpoint (s : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => max (endpoint s n + 1) (s (endpoint s n) + 1)

/-- The endpoints form a strictly increasing sequence. -/
theorem strictMono_endpoint (s : ℕ → ℕ) : StrictMono (endpoint s) :=
  strictMono_nat_of_lt_succ fun n ↦
    (Nat.lt_succ_self (endpoint s n)).trans_le (le_max_left _ _)

/-- Each next endpoint exceeds the prescribed bound at the current endpoint. -/
theorem bound_lt_endpoint (s : ℕ → ℕ) (n : ℕ) : s (endpoint s n) < endpoint s (n + 1) :=
  (Nat.lt_succ_self _).trans_le (le_max_right _ _)

/-- The union of the even numbered intervals. -/
def evenIntervals (s : ℕ → ℕ) : Set ℕ :=
  ⋃ n, Ico (endpoint s (2 * n)) (endpoint s (2 * n + 1))

/-- Its binary characteristic sequence. -/
def code (s : ℕ → ℕ) (k : ℕ) : Bool := by
  classical
  exact decide (k ∈ evenIntervals s)

/-- The characteristic sequence has exactly the chosen support. -/
theorem support_code (s : ℕ → ℕ) : support (code s) = evenIntervals s := by
  ext k
  simp [support, code]

/-- Every even interval lies in the selected support. -/
theorem mem_evenIntervals (s : ℕ → ℕ) (n : ℕ) {k : ℕ}
    (hk : k ∈ Ico (endpoint s (2 * n)) (endpoint s (2 * n + 1))) :
    k ∈ evenIntervals s := mem_iUnion.mpr ⟨n, hk⟩

/-- Every odd interval is disjoint from the selected support. -/
theorem notMem_evenIntervals (s : ℕ → ℕ) (n : ℕ) {k : ℕ}
    (hk : k ∈ Ico (endpoint s (2 * n + 1)) (endpoint s (2 * n + 2))) :
    k ∉ evenIntervals s := by
  intro h
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  change endpoint s (2 * j) ≤ k ∧ k < endpoint s (2 * j + 1) at hj
  by_cases hjn : j ≤ n
  · have he := (strictMono_endpoint s).monotone (show 2 * j + 1 ≤ 2 * n + 1 by omega)
    exact (not_lt_of_ge (he.trans hk.1)) hj.2
  · have he := (strictMono_endpoint s).monotone (show 2 * n + 2 ≤ 2 * j by omega)
    exact (not_lt_of_ge (he.trans hj.1)) hk.2

/-- Infinitely many even interval starts belong to the selected support. -/
theorem infinite_evenIntervals (s : ℕ → ℕ) : (evenIntervals s).Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (2 * n))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact mem_evenIntervals s n ⟨le_rfl, strictMono_endpoint s (by omega)⟩

/-- Infinitely many odd interval starts belong to the complementary support. -/
theorem infinite_compl_evenIntervals (s : ℕ → ℕ) : (evenIntervals s)ᶜ.Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ endpoint s (2 * n + 1))
  · exact (strictMono_endpoint s).injective.comp (fun _ _ h ↦ by omega)
  · intro n
    exact notMem_evenIntervals s n ⟨le_rfl, strictMono_endpoint s (by omega)⟩

/-- The selected binary sequence has infinite support. -/
theorem code_infiniteSupport (s : ℕ → ℕ) : code s ∈ infiniteSupport := by
  change (support (code s)).Infinite
  rw [support_code]
  exact infinite_evenIntervals s

/-- Its complement has infinite support too. -/
theorem complement_code_infiniteSupport (s : ℕ → ℕ) : bitComplement (code s) ∈ infiniteSupport := by
  change (support (bitComplement (code s))).Infinite
  rw [support_bitComplement, support_code]
  exact infinite_compl_evenIntervals s

/-- The increasing enumeration escapes s at the beginnings of the odd intervals. -/
theorem code_not_eventually_le (s : ℕ → ℕ) :
    ¬supportEnum ⟨code s, code_infiniteSupport s⟩ ≤ᶠ[atTop] s := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let L := endpoint s (2 * N + 1)
  have hNL : N ≤ L := (show N ≤ 2 * N + 1 by omega).trans ((strictMono_endpoint s).id_le _)
  have hgap : ∀ k ∈ Ico L (endpoint s (2 * N + 2)), code s k = false := by
    intro k hk
    simp only [code, decide_eq_false_iff_not]
    exact notMem_evenIntervals s N hk
  have hbound := le_supportEnum_of_gap ⟨code s, code_infiniteSupport s⟩ hgap
  have hlt : s L < endpoint s (2 * N + 2) := bound_lt_endpoint s (2 * N + 1)
  exact (not_lt_of_ge (hbound.trans (hN L hNL))) hlt

/-- The complementary enumeration escapes s at the beginnings of the even intervals. -/
theorem complement_code_not_eventually_le (s : ℕ → ℕ) :
    ¬supportEnum ⟨bitComplement (code s), complement_code_infiniteSupport s⟩ ≤ᶠ[atTop] s := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let L := endpoint s (2 * N)
  have hNL : N ≤ L := (show N ≤ 2 * N by omega).trans ((strictMono_endpoint s).id_le _)
  have hgap : ∀ k ∈ Ico L (endpoint s (2 * N + 1)), bitComplement (code s) k = false := by
    intro k hk
    have hk' := mem_evenIntervals s N hk
    simp [bitComplement, code, hk']
  have hbound := le_supportEnum_of_gap
    ⟨bitComplement (code s), complement_code_infiniteSupport s⟩ hgap
  have hlt : s L < endpoint s (2 * N + 1) := bound_lt_endpoint s (2 * N)
  exact (not_lt_of_ge (hbound.trans (hN L hNL))) hlt

end ComplementEscape

/-- Every bound is escaped by the increasing enumerations of a set and its infinite complement. -/
theorem exists_complement_escape (s : ℕ → ℕ) :
    ∃ x : ℕ → Bool, ∃ hx : x ∈ infiniteSupport, ∃ hcx : bitComplement x ∈ infiniteSupport,
      (¬supportEnum ⟨x, hx⟩ ≤ᶠ[atTop] s) ∧
        ¬supportEnum ⟨bitComplement x, hcx⟩ ≤ᶠ[atTop] s :=
  ⟨ComplementEscape.code s, ComplementEscape.code_infiniteSupport s,
    ComplementEscape.complement_code_infiniteSupport s, ComplementEscape.code_not_eventually_le s,
    ComplementEscape.complement_code_not_eventually_le s⟩

end TopologyByExample.ScaleSets
